import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart';

import '../dados/banco.dart';
import '../dados/metas.dart';
import 'formato_backup.dart';

/// Resumo mostrado antes de restaurar (doc 04, "Backup e restauração", item 3).
class ResumoBackup {
  ResumoBackup(this.conteudo)
      : geradoEm = DateTime.parse(conteudo['gerado_em'] as String),
        pesos = (conteudo['medidas'] as List)
            .where((m) => (m as Map)['tipo'] == 'peso' && m['excluidoEm'] == null)
            .length,
        alimentos = ((conteudo['alimentos'] as List?) ?? const []).length,
        registros = ((conteudo['registros_alimento'] as List?) ?? const []).length,
        treinos = ((conteudo['sessoes_treino'] as List?) ?? const []).length;
  final Map<String, Object?> conteudo;
  final DateTime geradoEm;
  final int pesos, alimentos, registros, treinos;
}

/// Exporta e restaura os dados do usuário. O arquivo é o JSON das tabelas,
/// cifrado por [FormatoBackup].
class Backup {
  Backup(this.db);
  final Banco db;

  /// Gravada pela tela só depois que o arquivo foi salvo fora do app: a
  /// cópia interna da restauração e o salvamento cancelado não contam.
  static const chaveUltimoBackup = 'ultimo_backup_em';

  /// Catálogos vêm no APK e não entram no backup (doc 04); dos alimentos de
  /// catálogo, só o favorito é do usuário. Porções do catálogo têm id
  /// `medida:...` ([Catalogo]).
  static const _catalogos = ['taco', 'pof'];
  static const _prefixoPorcaoCatalogo = 'medida:%';

  Future<Uint8List> exportar(String senha) async {
    // Nenhum fechamento aqui pode usar `db`: o contexto vai junto para o Isolate.run.
    final minhas = await (db.select(db.receitas)..where((r) => r.origem.equals('usuario'))).get();
    final idsMinhas = [for (final r in minhas) r.id];
    final conteudo = <String, Object?>{
      'formato': 1,
      'versao_esquema': db.schemaVersion,
      'gerado_em': DateTime.now().toUtc().toIso8601String(),
      'medidas': [for (final m in await db.select(db.medidas).get()) m.toJson()],
      'vinculos_hc': [
        for (final v in await db.select(db.vinculosHc).get()) v.toJson()
      ],
      'alimentos': [
        for (final a in await (db.select(db.alimentos)
                  ..where((a) => a.origem.isNotIn(_catalogos)))
                .get())
          a.toJson()
      ],
      'porcoes': [
        for (final p in await (db.select(db.porcoes)
                  ..where((p) => p.id.like(_prefixoPorcaoCatalogo).not()))
                .get())
          p.toJson()
      ],
      'favoritos_catalogo': [
        for (final a in await (db.select(db.alimentos)
                  ..where((a) => a.origem.isIn(_catalogos) & a.favorito))
                .get())
          a.id
      ],
      'metas': [for (final m in await db.select(db.metas).get()) m.toJson()],
      'perfil': await db.lerMeta(RepositorioMetas.chavePerfil),
      'refeicoes': [for (final r in await db.select(db.refeicoes).get()) r.toJson()],
      'registros_alimento': [
        for (final r in await db.select(db.registrosAlimento).get()) r.toJson()
      ],
      'exercicios': [
        for (final e in await (db.select(db.exercicios)..where((e) => e.origem.equals('usuario'))).get())
          e.toJson()
      ],
      // Do catálogo, só o que o usuário mudou: nome, oculto e descanso.
      'exercicios_catalogo_ajustes': [
        for (final e in await (db.select(db.exercicios)..where((e) => e.origem.equals('usuario').not())).get())
          if (e.nome != e.nomeOriginal || e.oculto || e.descansoS != null)
            {'id': e.id, 'nome': e.nome, 'oculto': e.oculto, 'descanso_s': e.descansoS},
      ],
      'modelos_treino': [for (final m in await db.select(db.modelosTreino).get()) m.toJson()],
      'itens_modelo': [for (final i in await db.select(db.itensModelo).get()) i.toJson()],
      'sessoes_treino': [for (final s in await db.select(db.sessoesTreino).get()) s.toJson()],
      'series': [for (final s in await db.select(db.series).get()) s.toJson()],
      'preferencias': [for (final p in await db.select(db.preferencias).get()) p.toJson()],
      'receitas': [for (final r in minhas) r.toJson()],
      'ingredientes_receita': [
        for (final i in await (db.select(db.ingredientesReceita)..where((i) => i.receitaId.isIn(idsMinhas))).get())
          i.toJson()
      ],
      'avaliacoes_receita': [for (final a in await db.select(db.avaliacoesReceita).get()) a.toJson()],
      // Do catálogo de receitas, só o "Nunca mostrar".
      'receitas_nunca_mostrar': [
        for (final r in await (db.select(db.receitas)
                  ..where((r) => r.origem.equals('usuario').not() & r.nuncaMostrar))
                .get())
          r.id
      ],
      'habitos': [for (final h in await db.select(db.habitos).get()) h.toJson()],
      'registros_habito': [for (final r in await db.select(db.registrosHabito).get()) r.toJson()],
    };
    // PBKDF2 leva segundos: fora da thread da interface.
    return Isolate.run(() => FormatoBackup.cifrar(conteudo, senha));
  }

  /// Decifra e valida sem tocar no banco.
  Future<ResumoBackup> abrir(Uint8List arquivo, String senha) async {
    final c = await Isolate.run(() => FormatoBackup.decifrar(arquivo, senha));
    final versao = c['versao_esquema'];
    if (c['formato'] != 1 || versao is! int) {
      throw const BackupInvalido('Conteúdo do backup inválido.');
    }
    if (versao > db.schemaVersion) {
      throw const BackupInvalido(
          'Backup feito por uma versão mais nova do app. Atualize o app antes de restaurar.');
    }
    try {
      // Valida tipos de todas as linhas antes de qualquer escrita.
      _linhas(c);
      return ResumoBackup(c);
    } catch (_) {
      throw const BackupInvalido('Conteúdo do backup inválido.');
    }
  }

  /// Substitui todos os dados pelos do backup, numa transação: qualquer
  /// falha mantém os dados atuais. Antes, salva uma cópia cifrada do estado
  /// atual em [pasta] (na tela: a pasta interna do app), com a mesma senha.
  Future<void> restaurar(ResumoBackup r, String senha, Directory pasta) async {
    final copia = await exportar(senha);
    await File('${pasta.path}/antes-da-restauracao.escalada')
        .writeAsBytes(copia, flush: true);

    final l = _linhas(r.conteudo);
    await db.transaction(() async {
      await db.delete(db.registrosHabito).go();
      await db.delete(db.habitos).go();
      await db.delete(db.avaliacoesReceita).go();
      await db.customStatement(
          "DELETE FROM ingredientes_receita WHERE receita_id IN (SELECT id FROM receitas WHERE origem = 'usuario')");
      await (db.delete(db.receitas)..where((r) => r.origem.equals('usuario'))).go();
      await db.delete(db.preferencias).go();
      await db.update(db.receitas).write(const ReceitasCompanion(nuncaMostrar: Value(false)));
      await (db.update(db.receitas)..where((r) => r.id.isIn(l.nuncaMostrar)))
          .write(const ReceitasCompanion(nuncaMostrar: Value(true)));
      // Avaliação de receita que saiu do catálogo não volta (chave estrangeira).
      final catalogo = {
        for (final x in await (db.selectOnly(db.receitas)..addColumns([db.receitas.id])).get()) x.read(db.receitas.id)!
      };
      final existentes = {...catalogo, for (final x in l.receitas) x.id};
      await db.delete(db.vinculosHc).go();
      await db.delete(db.medidas).go();
      await db.delete(db.registrosAlimento).go();
      await db.delete(db.series).go();
      await db.delete(db.sessoesTreino).go();
      await db.delete(db.itensModelo).go();
      await db.delete(db.modelosTreino).go();
      await (db.delete(db.exercicios)..where((e) => e.origem.equals('usuario'))).go();
      await db.customUpdate(
          "UPDATE exercicios SET nome = nome_original, oculto = 0, descanso_s = NULL "
          "WHERE origem <> 'usuario'",
          updates: {db.exercicios});
      for (final a in l.ajustesExercicios) {
        await (db.update(db.exercicios)..where((e) => e.id.equals(a['id'] as String))).write(
            ExerciciosCompanion(
              nome: Value(a['nome'] as String),
              oculto: Value(a['oculto'] as bool),
              descansoS: Value(a['descanso_s'] as int?),
            ));
      }
      await db.delete(db.refeicoes).go();
      await db.delete(db.metas).go();
      await (db.delete(db.appMeta)..where((m) => m.chave.equals(RepositorioMetas.chavePerfil))).go();
      await (db.delete(db.porcoes)..where((p) => p.id.like(_prefixoPorcaoCatalogo).not())).go();
      await (db.delete(db.alimentos)..where((a) => a.origem.isNotIn(_catalogos))).go();
      await (db.update(db.alimentos)..where((a) => a.origem.isIn(_catalogos)))
          .write(const AlimentosCompanion(favorito: Value(false)));
      await (db.update(db.alimentos)..where((a) => a.id.isIn(l.favoritos)))
          .write(const AlimentosCompanion(favorito: Value(true)));
      await db.batch((b) {
        b.insertAll(db.medidas, l.medidas);
        b.insertAll(db.alimentos, l.alimentos);
        b.insertAll(db.porcoes, l.porcoes);
        b.insertAll(db.metas, l.metas);
        b.insertAll(db.refeicoes, l.refeicoes);
        b.insertAll(db.registrosAlimento, l.registros);
        b.insertAll(db.exercicios, l.exercicios);
        b.insertAll(db.modelosTreino, l.modelos);
        b.insertAll(db.itensModelo, l.itensModelo);
        b.insertAll(db.sessoesTreino, l.sessoes);
        b.insertAll(db.series, l.series);
        b.insertAll(db.preferencias, l.preferencias);
        b.insertAll(db.receitas, l.receitas);
        b.insertAll(db.ingredientesReceita, l.ingredientes);
        b.insertAll(db.avaliacoesReceita, [for (final a in l.avaliacoes) if (existentes.contains(a.receitaId)) a]);
        b.insertAll(db.habitos, l.habitos);
        b.insertAll(db.registrosHabito, l.registrosHabito);
        final perfil = r.conteudo['perfil'];
        if (perfil is String) {
          b.insert(db.appMeta, AppMetaCompanion.insert(chave: RepositorioMetas.chavePerfil, valor: perfil),
              mode: InsertMode.insertOrReplace);
        }
        // Registros do app voltam como pendentes e são reenviados ao Health
        // Connect com o mesmo clientRecordId, sem duplicar (doc 04, item 5).
        b.insertAll(db.vinculosHc, [
          for (final v in l.vinculos)
            v.estado == 'importado' ? v : v.copyWith(estado: 'pendente'),
        ]);
      });
    });
  }

  // Backup do esquema 1 não tem alimentos nem porções; o do 2, nem diário;
  // o do 3, nem treino; o do 4, nem receitas e preferências; o do 5, nem hábitos.
  static ({
    List<Medida> medidas,
    List<VinculosHcData> vinculos,
    List<Alimento> alimentos,
    List<Porcao> porcoes,
    List<String> favoritos,
    List<MetaSalva> metas,
    List<Refeicao> refeicoes,
    List<RegistroAlimento> registros,
    List<Exercicio> exercicios,
    List<Map<String, Object?>> ajustesExercicios,
    List<ModeloTreino> modelos,
    List<ItemModelo> itensModelo,
    List<SessaoTreino> sessoes,
    List<Serie> series,
    List<Preferencia> preferencias,
    List<Receita> receitas,
    List<IngredienteReceita> ingredientes,
    List<AvaliacaoReceita> avaliacoes,
    List<String> nuncaMostrar,
    List<Habito> habitos,
    List<RegistroHabito> registrosHabito,
  }) _linhas(Map<String, Object?> c) {
    List<T> lista<T>(String chave, T Function(Map<String, dynamic>) ler) => [
          for (final x in (c[chave] as List?) ?? const []) ler(x as Map<String, dynamic>)
        ];
    return (
      medidas: [for (final m in c['medidas'] as List) Medida.fromJson(m as Map<String, dynamic>)],
      vinculos: [
        for (final v in c['vinculos_hc'] as List) VinculosHcData.fromJson(v as Map<String, dynamic>)
      ],
      alimentos: lista('alimentos', Alimento.fromJson),
      porcoes: lista('porcoes', Porcao.fromJson),
      favoritos: [for (final f in (c['favoritos_catalogo'] as List?) ?? const []) f as String],
      metas: lista('metas', MetaSalva.fromJson),
      refeicoes: lista('refeicoes', Refeicao.fromJson),
      registros: lista('registros_alimento', RegistroAlimento.fromJson),
      exercicios: lista('exercicios', Exercicio.fromJson),
      ajustesExercicios: [
        for (final a in (c['exercicios_catalogo_ajustes'] as List?) ?? const [])
          {
            'id': (a as Map)['id'] as String,
            'nome': a['nome'] as String,
            'oculto': a['oculto'] as bool,
            'descanso_s': a['descanso_s'] as int?,
          }
      ],
      modelos: lista('modelos_treino', ModeloTreino.fromJson),
      itensModelo: lista('itens_modelo', ItemModelo.fromJson),
      sessoes: lista('sessoes_treino', SessaoTreino.fromJson),
      series: lista('series', Serie.fromJson),
      preferencias: lista('preferencias', Preferencia.fromJson),
      receitas: lista('receitas', Receita.fromJson),
      ingredientes: lista('ingredientes_receita', IngredienteReceita.fromJson),
      avaliacoes: lista('avaliacoes_receita', AvaliacaoReceita.fromJson),
      nuncaMostrar: [for (final x in (c['receitas_nunca_mostrar'] as List?) ?? const []) x as String],
      habitos: lista('habitos', Habito.fromJson),
      registrosHabito: lista('registros_habito', RegistroHabito.fromJson),
    );
  }
}

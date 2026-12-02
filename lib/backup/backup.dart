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
        pesos = (conteudo['medidas'] as List).length,
        alimentos = ((conteudo['alimentos'] as List?) ?? const []).length,
        registros = ((conteudo['registros_alimento'] as List?) ?? const []).length;
  final Map<String, Object?> conteudo;
  final DateTime geradoEm;
  final int pesos, alimentos, registros;
}

/// Exporta e restaura os dados do usuário. O arquivo é o JSON das tabelas,
/// cifrado por [FormatoBackup].
class Backup {
  Backup(this.db);
  final Banco db;

  static const chaveUltimoBackup = 'ultimo_backup_em';

  /// Catálogos vêm no APK e não entram no backup (doc 04); dos alimentos de
  /// catálogo, só o favorito é do usuário. Porções do catálogo têm id
  /// `medida:...` ([Catalogo]).
  static const _catalogos = ['taco', 'pof'];
  static const _prefixoPorcaoCatalogo = 'medida:%';

  Future<Uint8List> exportar(String senha) async {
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
    };
    // PBKDF2 leva segundos: fora da thread da interface.
    final arquivo =
        await Isolate.run(() => FormatoBackup.cifrar(conteudo, senha));
    await db.gravarMeta(chaveUltimoBackup, conteudo['gerado_em'] as String);
    return arquivo;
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
      await db.delete(db.vinculosHc).go();
      await db.delete(db.medidas).go();
      await db.delete(db.registrosAlimento).go();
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

  // Backup do esquema 1 não tem alimentos nem porções; o do 2, nem diário.
  static ({
    List<Medida> medidas,
    List<VinculosHcData> vinculos,
    List<Alimento> alimentos,
    List<Porcao> porcoes,
    List<String> favoritos,
    List<MetaSalva> metas,
    List<Refeicao> refeicoes,
    List<RegistroAlimento> registros,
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
    );
  }
}

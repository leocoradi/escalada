import 'package:drift/drift.dart';

import '../dominio/habitos.dart';
import '../dominio/nutricao.dart';
import '../util/ids.dart';
import '../util/ids.dart' as ids show dataLocal;
import 'banco.dart';
import 'metas.dart';

/// Hábito com os dias já somados e as regras do doc 13 prontas para a tela.
class SituacaoHabito {
  SituacaoHabito(this.habito, this.dias, this.hoje)
      : dados = dadosDe(habito),
        automatico = habito.fonte == 'automatico';
  final Habito habito;
  final HabitoDados dados;
  final Map<String, DiaHabito> dias;
  final String hoje;
  final bool automatico;

  late final seq = sequencias(dados, dias, hoje);
  EstadoDia estado(String dia) => estadoDoDia(dados, dia, hoje, dias[dia]);
  double valor(String dia) => dias[dia]?.valor ?? 0;
  double? meta(String dia) => metaNoDia(dados, dia, hoje, dias[dia]);
}

HabitoDados dadosDe(Habito h) => HabitoDados(
      tipo: h.tipo,
      inicio: dataLocal(h.criadoEm),
      meta: h.meta,
      direcao: h.direcao,
      frequencia: h.frequencia,
      diasSemana: {for (final d in h.diasSemana.split(',')) ?int.tryParse(d)},
      vezesSemana: h.vezesSemana,
    );

/// Única porta de escrita dos hábitos (doc 13). Hábitos automáticos não
/// gravam registro: o dia é calculado dos dados de origem a cada leitura, e
/// por isso acompanha qualquer mudança neles (regra 6).
class RepositorioHabitos {
  RepositorioHabitos(this.db);
  final Banco db;

  /// Todos os hábitos não excluídos, arquivados inclusive, com os dias
  /// somados; emite de novo quando muda hábito, registro, diário, meta ou treino.
  Stream<List<SituacaoHabito>> observar(String hoje) => db
      .customSelect('SELECT 1', readsFrom: {
        db.habitos, db.registrosHabito, db.refeicoes, db.registrosAlimento, db.metas, db.sessoesTreino,
      })
      .watch()
      .asyncMap((_) => situacoes(hoje));

  // shortcut: lê todo o histórico a cada mudança; serve para anos de uso
  // pessoal. Limitar ao período da tela se ficar lento.
  Future<List<SituacaoHabito>> situacoes(String hoje) async {
    final habitos = await (db.select(db.habitos)
          ..where((h) => h.excluidoEm.isNull())
          ..orderBy([(h) => OrderingTerm.asc(h.criadoEm)]))
        .get();
    if (habitos.isEmpty) return const [];
    final registros = await (db.select(db.registrosHabito)
          ..where((r) => r.excluidoEm.isNull())
          ..orderBy([(r) => OrderingTerm.asc(r.instante)]))
        .get();
    // Por hábito e dia: soma do app, soma do Health Connect e a meta do
    // último registro (o mais recente).
    final somas = <String, Map<String, ({double usuario, double hc, double? meta})>>{};
    for (final r in registros) {
      final dias = somas.putIfAbsent(r.habitoId, () => {});
      final a = dias[r.dataLocal] ?? (usuario: 0.0, hc: 0.0, meta: null);
      final hc = r.origem == 'health_connect';
      dias[r.dataLocal] = (
        usuario: a.usuario + (hc ? 0 : r.valor),
        hc: a.hc + (hc ? r.valor : 0),
        meta: r.metaVigente ?? a.meta,
      );
    }
    final modelos = {for (final h in habitos) if (h.fonte == 'automatico') h.modelo};
    final auto = {for (final m in modelos) m: await _automatico(m)};
    return [
      for (final h in habitos)
        SituacaoHabito(
          h,
          h.fonte == 'automatico'
              ? auto[h.modelo] ?? const {}
              : {
                  for (final MapEntry(key: d, value: s) in (somas[h.id] ?? const {}).entries)
                    d: (valor: valorDoDia(h.modelo, s.usuario, s.hc), meta: s.meta)
                },
          hoje,
        )
    ];
  }

  /// Dias com valor 1 de um hábito automático (doc 13, modelos prontos).
  Future<Map<String, DiaHabito>> _automatico(String? modelo) async {
    if (modelo == 'treino') {
      final l = await db.customSelect(
          'SELECT DISTINCT data_local AS d FROM sessoes_treino WHERE fim IS NOT NULL AND excluido_em IS NULL').get();
      return {for (final x in l) x.read<String>('d'): (valor: 1, meta: null)};
    }
    // Mesma conta do diário: valor por 100 × gramas ÷ 100 (doc 07).
    final kcal = {
      for (final x in await db.customSelect(
              'SELECT f.data_local AS d, SUM(COALESCE(a.snap_kcal, 0) * a.gramas / 100.0) AS kcal '
              'FROM registros_alimento a JOIN refeicoes f ON f.id = a.refeicao_id '
              'WHERE a.excluido_em IS NULL AND f.excluido_em IS NULL GROUP BY f.data_local')
          .get())
        x.read<String>('d'): x.read<double>('kcal')
    };
    if (modelo == 'dieta_registrada') return {for (final d in kcal.keys) d: (valor: 1, meta: null)};
    if (modelo != 'dentro_meta') return const {};
    final metas = await RepositorioMetas(db).observar().first;
    return {
      for (final MapEntry(key: d, value: k) in kcal.entries)
        if (metaDoDia(metas, d)?.dentro(k) ?? false) d: (valor: 1, meta: null)
    };
  }

  /// Cria ou edita. O tipo não muda na edição: os registros antigos são
  /// do tipo original.
  Future<String> salvar({
    String? id,
    required String nome,
    String? icone,
    required String tipo,
    String? unidade,
    double? meta,
    String direcao = 'no_minimo',
    String frequencia = 'diaria',
    Set<int> diasSemana = const {},
    int? vezesSemana,
    String fonte = 'manual',
    String? modelo,
  }) async {
    final n = nome.trim();
    if (n.isEmpty) throw ArgumentError('Dê um nome ao hábito.');
    if (fonte == 'automatico' && tipo != 'sim_nao') throw ArgumentError('Hábito automático é sim/não.');
    final dados = HabitoDados(
      tipo: tipo,
      inicio: '',
      meta: tipo == 'sim_nao' ? null : meta,
      direcao: direcao,
      frequencia: frequencia,
      diasSemana: diasSemana,
      vezesSemana: vezesSemana,
    );
    final erro = dados.erro;
    if (erro != null) throw ArgumentError(erro);
    final agora = DateTime.now().toUtc();
    final v = HabitosCompanion(
      nome: Value(n),
      icone: Value(icone),
      unidade: Value(tipo == 'quantidade' ? unidade?.trim() : null),
      meta: Value(dados.meta),
      direcao: Value(tipo == 'sim_nao' ? 'no_minimo' : direcao),
      frequencia: Value(frequencia),
      diasSemana: Value(frequencia == 'dias_semana' ? ([...diasSemana]..sort()).join(',') : ''),
      vezesSemana: Value(dados.semanal ? vezesSemana : null),
      atualizadoEm: Value(agora),
    );
    if (id == null) {
      final novo = novoId();
      await db.into(db.habitos).insert(v.copyWith(
            id: Value(novo),
            criadoEm: Value(agora),
            tipo: Value(tipo),
            fonte: Value(fonte),
            modelo: Value(modelo),
          ));
      return novo;
    }
    await db.transaction(() async {
      await db.customUpdate('UPDATE habitos SET versao = versao + 1 WHERE id = ?',
          variables: [Variable(id)], updates: {db.habitos});
      await (db.update(db.habitos)..where((h) => h.id.equals(id))).write(v);
    });
    return id;
  }

  /// Arquivar mantém o histórico e tira o hábito do Início e da lista.
  Future<void> arquivar(String id, bool arquivado) => (db.update(db.habitos)..where((h) => h.id.equals(id)))
      .write(HabitosCompanion(
          arquivadoEm: Value(arquivado ? DateTime.now().toUtc() : null), atualizadoEm: Value(DateTime.now().toUtc())));

  /// Excluir apaga o hábito e os registros (a tela confirma antes).
  Future<void> excluir(String id) {
    final agora = Variable(DateTime.now().toUtc());
    return db.transaction(() async {
      await db.customUpdate(
          'UPDATE registros_habito SET excluido_em = ?, atualizado_em = ?, versao = versao + 1 '
          'WHERE habito_id = ? AND excluido_em IS NULL',
          variables: [agora, agora, Variable(id)],
          updates: {db.registrosHabito});
      await db.customUpdate(
          'UPDATE habitos SET excluido_em = ?, atualizado_em = ?, versao = versao + 1 WHERE id = ?',
          variables: [agora, agora, Variable(id)],
          updates: {db.habitos});
    });
  }

  /// Soma [valor] ao dia (minutos na duração; 1 no sim/não). Guarda a meta
  /// atual do hábito. Devolve o id, para "Desfazer".
  Future<String> registrar(Habito h, {required String dataLocal, required double valor}) async {
    if (h.fonte == 'automatico') throw ArgumentError('Hábito automático não aceita registro.');
    if (!valor.isFinite || valor < 0) throw ArgumentError('Valor inválido.');
    final agora = DateTime.now().toUtc(), id = novoId();
    // Dia passado: meio-dia local, como no diário, para o Health Connect
    // pôr a água no dia certo.
    final instante = dataLocal == ids.dataLocal(agora) ? agora : DateTime.parse('${dataLocal}T12:00:00').toUtc();
    await db.transaction(() async {
      await db.into(db.registrosHabito).insert(RegistrosHabitoCompanion.insert(
            id: id,
            criadoEm: agora,
            atualizadoEm: agora,
            habitoId: h.id,
            dataLocal: dataLocal,
            valor: valor,
            metaVigente: Value(h.meta),
            instante: instante,
            fuso: fusoAtual(),
          ));
      if (vaiParaHc(h)) await db.marcarPendenteHc('registro_habito', id);
    });
    return id;
  }

  /// Só a água em ml do app vai para o Health Connect (doc 13, regra 5).
  static bool vaiParaHc(Habito h) => h.modelo == 'agua' && h.unidade == 'ml';

  /// Marca ou desmarca um hábito sim/não no dia. Devolve os ids mudados,
  /// para "Desfazer" com [restaurar] ou [excluirRegistros].
  Future<List<String>> marcar(Habito h, String dataLocal, bool feito) async {
    final doDia = await registrosDoDia(h.id, dataLocal);
    if (feito) return doDia.isEmpty ? [await registrar(h, dataLocal: dataLocal, valor: 1)] : const [];
    final ids = [for (final r in doDia) r.id];
    await excluirRegistros(ids);
    return ids;
  }

  Future<List<RegistroHabito>> registrosDoDia(String habitoId, String dataLocal) => (db.select(db.registrosHabito)
        ..where((r) => r.habitoId.equals(habitoId) & r.dataLocal.equals(dataLocal) & r.excluidoEm.isNull())
        ..orderBy([(r) => OrderingTerm.asc(r.instante)]))
      .get();

  Stream<List<RegistroHabito>> observarDoDia(String habitoId, String dataLocal) => (db.select(db.registrosHabito)
        ..where((r) => r.habitoId.equals(habitoId) & r.dataLocal.equals(dataLocal) & r.excluidoEm.isNull())
        ..orderBy([(r) => OrderingTerm.asc(r.instante)]))
      .watch();

  Future<void> excluirRegistros(List<String> ids) => _marcar(ids, DateTime.now().toUtc());
  Future<void> restaurar(List<String> ids) => _marcar(ids, null);

  Future<void> _marcar(List<String> ids, DateTime? quando) => db.transaction(() async {
        await (db.update(db.registrosHabito)..where((r) => r.id.isIn(ids))).write(RegistrosHabitoCompanion(
            excluidoEm: Value(quando), atualizadoEm: Value(DateTime.now().toUtc())));
        final q = db.select(db.registrosHabito).join(
            [innerJoin(db.habitos, db.habitos.id.equalsExp(db.registrosHabito.habitoId))])
          ..where(db.registrosHabito.id.isIn(ids) & db.registrosHabito.origem.equals('usuario'));
        for (final l in await q.get()) {
          if (vaiParaHc(l.readTable(db.habitos))) {
            await db.marcarPendenteHc('registro_habito', l.readTable(db.registrosHabito).id);
          }
        }
      });
}

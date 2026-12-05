import 'package:drift/drift.dart';

import '../dominio/nutricao.dart' show normalizar;
import '../dominio/treino.dart';
import '../util/ids.dart';
import 'banco.dart';

/// Exercício de uma sessão com as séries, na ordem em que entrou.
class ExercicioNaSessao {
  ExercicioNaSessao(this.exercicio, this.series);
  final Exercicio exercicio;
  final List<Serie> series;
}

/// Sessão encerrada, para o histórico.
class SessaoResumo {
  SessaoResumo(this.sessao, this.series);
  final SessaoTreino sessao;
  final List<Serie> series;
  double get volume => volumeKg(series.map(dadosDaSerie));
  int get seriesFeitas => series.map(dadosDaSerie).where((s) => s.conta || s.contaCardio).length;
  /// Sessão com alguma série de força feita (as outras são só por tempo).
  bool get temForca => series.map(dadosDaSerie).any((s) => s.conta);
  String get cardio => resumoCardio(series.map(dadosDaSerie));
}

SerieDados dadosDaSerie(Serie s) => SerieDados(
    cargaKg: s.cargaKg,
    repeticoes: s.repeticoes,
    tipo: s.tipo,
    concluida: s.concluida,
    duracaoS: s.duracaoS,
    distanciaM: s.distanciaM);

/// Única porta de escrita do treino (doc 02, requisito 2; regras em 09).
class Treinos {
  Treinos(this.db);
  final Banco db;

  static const descansoPadraoS = 90;

  // ---------- Exercícios ----------

  /// Busca por nome (o dado pelo usuário e o original), músculo e equipamento;
  /// filtros opcionais por músculo primário, equipamento e tipo. Ocultos ficam fora.
  Future<List<Exercicio>> buscar(String texto,
      {String? musculo, String? equipamento, String? tipo, int limite = 60}) {
    final q = db.select(db.exercicios)..where((e) => e.excluidoEm.isNull() & e.oculto.not());
    if (tipo != null) q.where((e) => e.tipo.equals(tipo));
    final palavras = [
      for (final p in normalizar(texto).split(RegExp(r'\s+')).where((p) => p.isNotEmpty))
        p.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_'),
    ];
    for (final p in palavras) {
      q.where((e) => e.termosBusca.like('%$p%', escapeChar: r'\'));
    }
    if (musculo != null) {
      q.where((e) => e.musculosPrimarios.like('%$musculo%'));
    }
    if (equipamento != null) q.where((e) => e.equipamento.equals(equipamento));
    q
      ..orderBy([
        // Próprios primeiro, depois nomes curtos (o básico antes das variações);
        // a lista curta de atividades vai em ordem alfabética.
        (e) => OrderingTerm.desc(e.origem.equals('usuario')),
        // termosBusca começa pelo nome: "puxada" põe "Puxada…" antes de "Face pull".
        if (palavras.isNotEmpty) (e) => OrderingTerm.desc(e.termosBusca.like('${palavras.first}%', escapeChar: r'\')),
        if (tipo != 'atividade') (e) => OrderingTerm.asc(e.nome.length),
        (e) => OrderingTerm.asc(e.nome),
      ])
      ..limit(limite);
    return q.get();
  }

  Future<Exercicio?> exercicio(String id) =>
      (db.select(db.exercicios)..where((e) => e.id.equals(id))).getSingleOrNull();

  Future<Exercicio> criarExercicio({
    required String nome,
    required String tipo,
    List<String> musculos = const [],
    String? equipamento,
  }) async {
    nome = nome.trim();
    if (nome.isEmpty) throw ArgumentError('Informe o nome.');
    if (!const ['forca', 'cardio', 'mobilidade', 'atividade'].contains(tipo)) throw ArgumentError('Tipo inválido.');
    final agora = DateTime.now().toUtc();
    final id = novoId();
    await db.into(db.exercicios).insert(ExerciciosCompanion.insert(
          id: id,
          criadoEm: agora,
          atualizadoEm: agora,
          origem: 'usuario',
          nome: nome,
          tipo: tipo,
          equipamento: Value(equipamento),
          musculosPrimarios: Value(musculos.join(',')),
          termosBusca: Value(normalizar('$nome ${musculos.join(' ')} ${equipamento ?? ''}')),
        ));
    return (await exercicio(id))!;
  }

  /// Renomear e ocultar valem também para o catálogo (doc 09, regra 3).
  /// Ocultar não apaga o histórico.
  Future<void> ajustarExercicio(Exercicio e, {String? nome, bool? oculto, int? descansoS}) {
    final n = nome?.trim();
    if (n != null && n.isEmpty) throw ArgumentError('Informe o nome.');
    if (descansoS != null && (descansoS < 0 || descansoS > 3600)) {
      throw ArgumentError('Descanso de 0 a 60 minutos.');
    }
    return (db.update(db.exercicios)..where((t) => t.id.equals(e.id))).write(ExerciciosCompanion(
      nome: n == null ? const Value.absent() : Value(n),
      termosBusca: n == null
          ? const Value.absent()
          : Value(normalizar('$n ${e.nomeOriginal ?? ''} ${e.musculosPrimarios.replaceAll(',', ' ')} '
              '${e.equipamento ?? ''}')),
      oculto: oculto == null ? const Value.absent() : Value(oculto),
      descansoS: descansoS == null ? const Value.absent() : Value(descansoS),
      atualizadoEm: Value(DateTime.now().toUtc()),
      versao: Value(e.versao + 1),
    ));
  }

  // ---------- Modelos ----------

  Stream<List<ModeloTreino>> observarModelos() => (db.select(db.modelosTreino)
        ..where((m) => m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.asc(m.nome)]))
      .watch();

  Future<List<(ItemModelo, Exercicio)>> itensDo(String modeloId) async {
    final q = db.select(db.itensModelo).join([
      innerJoin(db.exercicios, db.exercicios.id.equalsExp(db.itensModelo.exercicioId)),
    ])
      ..where(db.itensModelo.modeloId.equals(modeloId) & db.itensModelo.excluidoEm.isNull())
      ..orderBy([OrderingTerm.asc(db.itensModelo.ordem)]);
    return [for (final l in await q.get()) (l.readTable(db.itensModelo), l.readTable(db.exercicios))];
  }

  /// Cria ou substitui o modelo com os itens na ordem dada.
  Future<String> salvarModelo({
    String? id,
    required String nome,
    required List<({String exercicioId, int series, int? reps, double? carga})> itens,
  }) {
    nome = nome.trim();
    if (nome.isEmpty) throw ArgumentError('Informe o nome do modelo.');
    if (itens.isEmpty) throw ArgumentError('Adicione pelo menos um exercício.');
    for (final i in itens) {
      if (i.series < 1 || i.series > 20) throw ArgumentError('Séries de 1 a 20.');
      final erro = erroSerie(i.carga, i.reps);
      if (erro != null) throw ArgumentError(erro);
    }
    return db.transaction(() async {
      final agora = DateTime.now().toUtc();
      final modeloId = id ?? novoId();
      if (id == null) {
        await db.into(db.modelosTreino).insert(ModelosTreinoCompanion.insert(
            id: modeloId, criadoEm: agora, atualizadoEm: agora, nome: nome));
      } else {
        await (db.update(db.modelosTreino)..where((m) => m.id.equals(id)))
            .write(ModelosTreinoCompanion(nome: Value(nome), atualizadoEm: Value(agora)));
        await (db.update(db.itensModelo)..where((i) => i.modeloId.equals(id) & i.excluidoEm.isNull()))
            .write(ItensModeloCompanion(excluidoEm: Value(agora), atualizadoEm: Value(agora)));
      }
      for (final (ordem, i) in itens.indexed) {
        await db.into(db.itensModelo).insert(ItensModeloCompanion.insert(
              id: novoId(),
              criadoEm: agora,
              atualizadoEm: agora,
              modeloId: modeloId,
              exercicioId: i.exercicioId,
              ordem: ordem,
              seriesPlanejadas: Value(i.series),
              repsAlvo: Value(i.reps),
              cargaAlvo: Value(i.carga),
            ));
      }
      return modeloId;
    });
  }

  Future<void> excluirModelo(String id) =>
      (db.update(db.modelosTreino)..where((m) => m.id.equals(id))).write(ModelosTreinoCompanion(
        excluidoEm: Value(DateTime.now().toUtc()),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  // ---------- Sessões ----------

  /// Sessão começada e não finalizada (só pode haver uma).
  Stream<SessaoTreino?> observarAberta() => (db.select(db.sessoesTreino)
        ..where((s) => s.fim.isNull() & s.excluidoEm.isNull())
        ..orderBy([(s) => OrderingTerm.desc(s.inicio)])
        ..limit(1))
      .watchSingleOrNull();

  /// Inicia vazia ou pelo modelo: cria as séries planejadas, com a carga do
  /// modelo ou a da última execução do exercício.
  Future<String> iniciar({ModeloTreino? modelo, DateTime? agora}) => db.transaction(() async {
        final aberta = await observarAberta().first;
        if (aberta != null) throw StateError('Já existe um treino em andamento.');
        final t = (agora ?? DateTime.now()).toUtc();
        final id = novoId();
        await db.into(db.sessoesTreino).insert(SessoesTreinoCompanion.insert(
              id: id,
              criadoEm: t,
              atualizadoEm: t,
              modeloId: Value(modelo?.id),
              nome: modelo?.nome ?? 'Treino livre',
              inicio: t,
              dataLocal: dataLocal(t),
              fuso: fusoAtual(),
            ));
        if (modelo != null) {
          var ordem = 0;
          for (final (item, ex) in await itensDo(modelo.id)) {
            final ultima = await ultimaExecucao(ex.id);
            final ref = ultima.where((s) => dadosDaSerie(s).conta || dadosDaSerie(s).contaCardio).firstOrNull;
            for (var n = 0; n < item.seriesPlanejadas; n++) {
              await _inserirSerie(id, ex.id, ordem++, t,
                  carga: item.cargaAlvo ?? ref?.cargaKg,
                  reps: item.repsAlvo ?? ref?.repeticoes,
                  duracaoS: ref?.duracaoS,
                  distanciaM: ref?.distanciaM);
            }
          }
        }
        return id;
      });

  /// Exercícios da sessão com as séries, na ordem em que entraram.
  Stream<List<ExercicioNaSessao>> observarSessao(String sessaoId) {
    final q = db.select(db.series).join([
      innerJoin(db.exercicios, db.exercicios.id.equalsExp(db.series.exercicioId)),
    ])
      ..where(db.series.sessaoId.equals(sessaoId) & db.series.excluidoEm.isNull())
      ..orderBy([OrderingTerm.asc(db.series.ordem)]);
    return q.watch().map((linhas) {
      final porEx = <String, ExercicioNaSessao>{};
      for (final l in linhas) {
        final e = l.readTable(db.exercicios);
        porEx.putIfAbsent(e.id, () => ExercicioNaSessao(e, [])).series.add(l.readTable(db.series));
      }
      return porEx.values.toList();
    });
  }

  /// Séries da última sessão finalizada com o exercício (doc 06).
  Future<List<Serie>> ultimaExecucao(String exercicioId, {String? exceto}) async {
    final q = db.select(db.series).join([
      innerJoin(db.sessoesTreino, db.sessoesTreino.id.equalsExp(db.series.sessaoId)),
    ])
      ..where(db.series.exercicioId.equals(exercicioId) &
          db.series.excluidoEm.isNull() &
          db.sessoesTreino.excluidoEm.isNull() &
          db.sessoesTreino.fim.isNotNull())
      ..orderBy([OrderingTerm.desc(db.sessoesTreino.inicio), OrderingTerm.asc(db.series.ordem)]);
    if (exceto != null) q.where(db.sessoesTreino.id.equals(exceto).not());
    String? sessao;
    final r = <Serie>[];
    for (final l in await q.get()) {
      final s = l.readTable(db.series);
      sessao ??= s.sessaoId;
      if (s.sessaoId != sessao) break;
      r.add(s);
    }
    return r;
  }

  /// Nova série: copia carga e repetições (ou duração e distância, no
  /// cardio) da anterior do mesmo exercício na sessão (doc 09, regra 4); se
  /// for a primeira, da última execução.
  Future<void> adicionarSerie(String sessaoId, String exercicioId) => db.transaction(() async {
        final daSessao = await (db.select(db.series)
              ..where((s) => s.sessaoId.equals(sessaoId) & s.excluidoEm.isNull()))
            .get();
        final anterior = daSessao.where((s) => s.exercicioId == exercicioId).lastOrNull ??
            (await ultimaExecucao(exercicioId))
                .where((s) => dadosDaSerie(s).conta || dadosDaSerie(s).contaCardio)
                .firstOrNull;
        // A série entra logo depois da última do exercício, para o grupo ficar junto.
        final ultimaDoEx = daSessao.where((s) => s.exercicioId == exercicioId).lastOrNull;
        final ordem = ultimaDoEx == null
            ? (daSessao.isEmpty ? 0 : daSessao.map((s) => s.ordem).reduce((a, b) => a > b ? a : b) + 1)
            : ultimaDoEx.ordem + 1;
        if (ultimaDoEx != null) {
          await db.customUpdate(
            'UPDATE series SET ordem = ordem + 1 WHERE sessao_id = ? AND ordem >= ?',
            variables: [Variable(sessaoId), Variable(ordem)],
            updates: {db.series},
          );
        }
        await _inserirSerie(sessaoId, exercicioId, ordem, DateTime.now().toUtc(),
            carga: anterior?.cargaKg,
            reps: anterior?.repeticoes,
            duracaoS: anterior?.duracaoS,
            distanciaM: anterior?.distanciaM);
      });

  /// [duracaoS] e [distanciaM] iguais a 0 apagam o valor.
  Future<void> atualizarSerie(Serie s,
      {double? carga,
      int? reps,
      String? tipo,
      bool? concluida,
      bool limparCarga = false,
      int? duracaoS,
      double? distanciaM}) {
    final novaCarga = limparCarga ? null : (carga ?? s.cargaKg);
    final novasReps = reps ?? s.repeticoes;
    final erro = erroSerie(novaCarga, novasReps) ?? erroCardio(duracaoS, distanciaM);
    if (erro != null) throw ArgumentError(erro);
    if (tipo != null && !tiposSerie.contains(tipo)) throw ArgumentError('Tipo de série inválido.');
    return (db.update(db.series)..where((t) => t.id.equals(s.id))).write(SeriesCompanion(
      cargaKg: Value(novaCarga),
      repeticoes: Value(novasReps),
      tipo: tipo == null ? const Value.absent() : Value(tipo),
      concluida: concluida == null ? const Value.absent() : Value(concluida),
      duracaoS: duracaoS == null ? const Value.absent() : Value(duracaoS == 0 ? null : duracaoS),
      distanciaM: distanciaM == null ? const Value.absent() : Value(distanciaM == 0 ? null : distanciaM),
      atualizadoEm: Value(DateTime.now().toUtc()),
      versao: Value(s.versao + 1),
    ));
  }

  Future<void> excluirSeries(List<String> ids) =>
      (db.update(db.series)..where((t) => t.id.isIn(ids))).write(SeriesCompanion(
        excluidoEm: Value(DateTime.now().toUtc()),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  Future<void> restaurarSeries(List<String> ids) =>
      (db.update(db.series)..where((t) => t.id.isIn(ids))).write(SeriesCompanion(
        excluidoEm: const Value(null),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  /// Encerra a sessão; devolve volume, cardio e recordes para o resumo (doc 09).
  Future<({double volume, int repsSemCarga, String cardio, Map<String, List<String>> recordes})> finalizar(
      String sessaoId) async {
    final agora = DateTime.now().toUtc();
    await db.transaction(() async {
      await (db.update(db.sessoesTreino)..where((s) => s.id.equals(sessaoId)))
          .write(SessoesTreinoCompanion(fim: Value(agora), atualizadoEm: Value(agora)));
      await db.marcarPendenteHc('sessao_treino', sessaoId);
    });
    final exercicios = await observarSessao(sessaoId).first;
    final rec = <String, List<String>>{};
    final todas = <SerieDados>[];
    for (final e in exercicios) {
      final dados = e.series.map(dadosDaSerie).toList();
      todas.addAll(dados);
      final r = recordes((await _historico(e.exercicio.id, sessaoId)).map(dadosDaSerie), dados);
      if (r.isNotEmpty) rec[e.exercicio.nome] = r;
    }
    return (
      volume: volumeKg(todas),
      repsSemCarga: repeticoesSemCarga(todas),
      cardio: resumoCardio(todas),
      recordes: rec,
    );
  }

  /// Esporte ou atividade já feita (ex.: 1 h de judô): sessão finalizada com
  /// uma série concluída de [duracaoS] e, se houver, [distanciaM] (doc 09, regra 12).
  Future<String> registrarAtividade({
    required Exercicio atividade,
    required DateTime inicio,
    required int duracaoS,
    double? distanciaM,
    DateTime? agora,
  }) {
    if (duracaoS <= 0) throw ArgumentError('Informe a duração.');
    final erro = erroCardio(duracaoS, distanciaM);
    if (erro != null) throw ArgumentError(erro);
    final ini = inicio.toUtc(), fim = ini.add(Duration(seconds: duracaoS));
    // Um minuto de folga para o relógio do campo de hora, que não tem segundos.
    if (fim.isAfter((agora ?? DateTime.now()).toUtc().add(const Duration(minutes: 1)))) {
      throw ArgumentError('A atividade termina no futuro. Confira o dia, o início e a duração.');
    }
    return db.transaction(() async {
      final t = (agora ?? DateTime.now()).toUtc();
      final id = novoId();
      await db.into(db.sessoesTreino).insert(SessoesTreinoCompanion.insert(
            id: id,
            criadoEm: t,
            atualizadoEm: t,
            nome: atividade.nome,
            inicio: ini,
            fim: Value(fim),
            dataLocal: dataLocal(ini),
            fuso: fusoAtual(),
          ));
      await db.into(db.series).insert(SeriesCompanion.insert(
            id: novoId(),
            criadoEm: t,
            atualizadoEm: t,
            sessaoId: id,
            exercicioId: atividade.id,
            ordem: 0,
            concluida: const Value(true),
            duracaoS: Value(duracaoS),
            distanciaM: Value(distanciaM == null || distanciaM == 0 ? null : distanciaM),
          ));
      await db.marcarPendenteHc('sessao_treino', id);
      return id;
    });
  }

  /// Exclui ou restaura uma sessão do histórico; o Health Connect acompanha.
  Future<void> excluirSessao(SessaoTreino s, {bool restaurar = false}) => db.transaction(() async {
        final agora = DateTime.now().toUtc();
        await (db.update(db.sessoesTreino)..where((t) => t.id.equals(s.id))).write(SessoesTreinoCompanion(
          excluidoEm: Value(restaurar ? null : agora),
          atualizadoEm: Value(agora),
          versao: Value(s.versao + (restaurar ? 2 : 1)),
        ));
        await db.marcarPendenteHc('sessao_treino', s.id);
      });

  /// Descarta a sessão em andamento (exclusão lógica).
  Future<void> descartar(String sessaoId) =>
      (db.update(db.sessoesTreino)..where((s) => s.id.equals(sessaoId))).write(SessoesTreinoCompanion(
        excluidoEm: Value(DateTime.now().toUtc()),
        atualizadoEm: Value(DateTime.now().toUtc()),
      ));

  /// Sessões finalizadas, da mais recente para a mais antiga.
  Stream<List<SessaoResumo>> observarHistorico({int limite = 30}) {
    final sessoes = (db.select(db.sessoesTreino)
          ..where((s) => s.fim.isNotNull() & s.excluidoEm.isNull())
          ..orderBy([(s) => OrderingTerm.desc(s.inicio)])
          ..limit(limite))
        .watch();
    return sessoes.asyncMap((l) async {
      if (l.isEmpty) return <SessaoResumo>[];
      final series = await (db.select(db.series)
            ..where((s) => s.sessaoId.isIn(l.map((x) => x.id)) & s.excluidoEm.isNull()))
          .get();
      return [for (final s in l) SessaoResumo(s, series.where((x) => x.sessaoId == s.id).toList())];
    });
  }

  Future<List<Serie>> _historico(String exercicioId, String excetoSessao) async {
    final q = db.select(db.series).join([
      innerJoin(db.sessoesTreino, db.sessoesTreino.id.equalsExp(db.series.sessaoId)),
    ])
      ..where(db.series.exercicioId.equals(exercicioId) &
          db.series.excluidoEm.isNull() &
          db.sessoesTreino.excluidoEm.isNull() &
          db.sessoesTreino.fim.isNotNull() &
          db.sessoesTreino.id.equals(excetoSessao).not());
    return [for (final l in await q.get()) l.readTable(db.series)];
  }

  Future<void> _inserirSerie(String sessaoId, String exercicioId, int ordem, DateTime agora,
          {double? carga, int? reps, int? duracaoS, double? distanciaM}) =>
      db.into(db.series).insert(SeriesCompanion.insert(
            id: novoId(),
            criadoEm: agora,
            atualizadoEm: agora,
            sessaoId: sessaoId,
            exercicioId: exercicioId,
            ordem: ordem,
            cargaKg: Value(carga),
            repeticoes: Value(reps),
            duracaoS: Value(duracaoS),
            distanciaM: Value(distanciaM),
          ));
}

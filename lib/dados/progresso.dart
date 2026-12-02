import 'package:drift/drift.dart';

import '../dominio/progresso.dart';
import 'banco.dart';
import 'treinos.dart' show dadosDaSerie;

/// Leituras da aba Progresso (doc 09). Só lê; as regras ficam em
/// lib/dominio/progresso.dart.
class RepositorioProgresso {
  RepositorioProgresso(this.db);
  final Banco db;

  /// Emite de novo quando muda peso, diário, meta ou treino.
  Stream<void> mudancas() => db.customSelect('SELECT 1', readsFrom: {
        db.medidas, db.refeicoes, db.registrosAlimento, db.metas, db.sessoesTreino, db.series,
      }).watch();

  Future<List<RegistroPeso>> pesos() async => [
        for (final m in await (db.select(db.medidas)..where((m) => m.tipo.equals('peso') & m.excluidoEm.isNull())).get())
          (instante: m.instante, dia: m.dataLocal, kg: m.valor, importado: m.origem == 'health_connect'),
      ];

  /// Medidas além do peso, em ordem de instante.
  Future<List<Medida>> medidas() => (db.select(db.medidas)
        ..where((m) => m.tipo.equals('peso').not() & m.excluidoEm.isNull())
        ..orderBy([(m) => OrderingTerm.asc(m.instante)]))
      .get();

  /// Séries de cada exercício nas sessões finalizadas, com os músculos
  /// primários e o nome do exercício.
  Future<({List<SeriesNaSessao> series, Map<String, String> nomes})> treinos() async {
    final q = db.select(db.series).join([
      innerJoin(db.sessoesTreino, db.sessoesTreino.id.equalsExp(db.series.sessaoId)),
      innerJoin(db.exercicios, db.exercicios.id.equalsExp(db.series.exercicioId)),
    ])
      ..where(db.series.excluidoEm.isNull() & db.sessoesTreino.excluidoEm.isNull() & db.sessoesTreino.fim.isNotNull())
      ..orderBy([OrderingTerm.asc(db.sessoesTreino.inicio), OrderingTerm.asc(db.series.ordem)]);
    final grupos = <(String, String), SeriesNaSessao>{};
    final nomes = <String, String>{};
    for (final l in await q.get()) {
      final s = l.readTable(db.sessoesTreino), e = l.readTable(db.exercicios);
      nomes[e.id] = e.nome;
      grupos.putIfAbsent(
        (s.id, e.id),
        () => (
          sessaoId: s.id,
          dia: s.dataLocal,
          exercicioId: e.id,
          musculos: [for (final m in e.musculosPrimarios.split(',')) if (m.trim().isNotEmpty) m.trim()],
          series: [],
        ),
      ).series.add(dadosDaSerie(l.readTable(db.series)));
    }
    return (series: grupos.values.toList(), nomes: nomes);
  }
}

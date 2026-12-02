/// Métricas da aba Progresso (doc 09, "Métricas corporais e de dieta" e
/// "Métricas de treino"; aderência pelo doc 07). Dart puro; datas AAAA-MM-DD.
library;

import 'habitos.dart' show segundaDe, somarDias;
import 'nutricao.dart';
import 'treino.dart';

enum Periodo {
  semanas4('28 dias', 28),
  meses3('3 meses', 91),
  ano('1 ano', 365),
  tudo('Tudo', null);

  const Periodo(this.rotulo, this.dias);
  final String rotulo;
  final int? dias;

  /// Primeiro dia do período que termina em [ate]; null em "Tudo".
  String? inicio(String ate) => dias == null ? null : somarDias(ate, 1 - dias!);
}

bool noPeriodo(String dia, String? de, String ate) => (de == null || dia.compareTo(de) >= 0) && dia.compareTo(ate) <= 0;

// Peso -------------------------------------------------------------------

typedef RegistroPeso = ({DateTime instante, String dia, double kg, bool importado});
typedef PontoPeso = ({String dia, double kg, bool importado});

/// Um ponto por dia: o primeiro registro do dia (doc 09), em ordem de dia.
List<PontoPeso> pesosDiarios(Iterable<RegistroPeso> registros) {
  final ordenados = [...registros]..sort((a, b) => a.instante.compareTo(b.instante));
  final porDia = <String, PontoPeso>{};
  for (final r in ordenados) {
    porDia.putIfAbsent(r.dia, () => (dia: r.dia, kg: r.kg, importado: r.importado));
  }
  return porDia.values.toList()..sort((a, b) => a.dia.compareTo(b.dia));
}

/// Média móvel dos últimos 7 dias com registro, a partir do 3º registro.
List<double?> tendencia(List<double> kgs) => [
      for (var i = 0; i < kgs.length; i++)
        if (i < 2) null else kgs.sublist(i < 6 ? 0 : i - 6, i + 1).reduce((a, b) => a + b) / (i < 6 ? i + 1 : 7)
    ];

/// Tendência atual − tendência de [dias] dias atrás (último ponto até
/// aquele dia). Null sem tendência nas duas pontas.
double? variacao(List<PontoPeso> pontos, List<double?> tend, String hoje, int dias) {
  final atual = tend.isEmpty ? null : tend.last;
  final limite = somarDias(hoje, -dias);
  double? antes;
  for (var i = 0; i < pontos.length; i++) {
    if (pontos[i].dia.compareTo(limite) <= 0) antes = tend[i];
  }
  return atual == null || antes == null ? null : atual - antes;
}

// Medidas ----------------------------------------------------------------

/// Último valor no período e variação desde o primeiro registro do período
/// (doc 09, "Medidas"). [registros] em ordem de instante; null sem registro.
({double ultimo, String dia, double variacao})? resumoMedida(
    List<({String dia, double valor})> registros, String? de, String ate) {
  final l = registros.where((r) => noPeriodo(r.dia, de, ate)).toList();
  if (l.isEmpty) return null;
  return (ultimo: l.last.valor, dia: l.last.dia, variacao: l.last.valor - l.first.valor);
}

// Aderência à dieta (doc 07) ---------------------------------------------

enum EstadoDieta { dentro, fora, semRegistro }

/// Estado de cada dia de [de] a [ate]. Dias antes da primeira meta não
/// entram: sem meta não há "dentro" (doc 07, Aderência).
Map<String, EstadoDieta> estadosDieta({
  required Map<String, double> kcalPorDia,
  required List<Meta> metas,
  required String de,
  required String ate,
}) {
  final r = <String, EstadoDieta>{};
  if (de.compareTo(ate) > 0) return r;
  for (var d = de; d.compareTo(ate) <= 0; d = somarDias(d, 1)) {
    final meta = metaDoDia(metas, d);
    if (meta == null) continue;
    final kcal = kcalPorDia[d];
    r[d] = kcal == null ? EstadoDieta.semRegistro : (meta.dentro(kcal) ? EstadoDieta.dentro : EstadoDieta.fora);
  }
  return r;
}

/// Aderência = dentro ÷ dias; também registrados ÷ dias (doc 07, regras 3 e 4).
({int dentro, int registrados, int dias}) resumoDieta(Map<String, EstadoDieta> estados) => (
      dentro: estados.values.where((e) => e == EstadoDieta.dentro).length,
      registrados: estados.values.where((e) => e != EstadoDieta.semRegistro).length,
      dias: estados.length,
    );

/// Fração de dias dentro da meta em cada semana (segunda a domingo).
Map<String, double> dietaPorSemana(Map<String, EstadoDieta> estados) {
  final semanas = <String, (int, int)>{};
  for (final MapEntry(key: d, value: e) in estados.entries) {
    final (dentro, dias) = semanas[segundaDe(d)] ?? (0, 0);
    semanas[segundaDe(d)] = (dentro + (e == EstadoDieta.dentro ? 1 : 0), dias + 1);
  }
  return {for (final MapEntry(key: s, value: (dentro, dias)) in semanas.entries) s: dentro / dias};
}

// Treino (doc 09) --------------------------------------------------------

/// Séries de um exercício numa sessão finalizada.
typedef SeriesNaSessao = ({String sessaoId, String dia, String exercicioId, List<String> musculos, List<SerieDados> series});

/// Soma semanal de [medida] (por exemplo [volumeKg]) de todas as séries.
Map<String, double> somaSemanal(Iterable<SeriesNaSessao> l, double Function(List<SerieDados>) medida) {
  final r = <String, double>{};
  for (final x in l) {
    final v = medida(x.series);
    r.update(segundaDe(x.dia), (a) => a + v, ifAbsent: () => v);
  }
  return r;
}

/// Sessões por semana.
Map<String, int> frequenciaSemanal(Iterable<SeriesNaSessao> l) {
  final sessoes = <String, Set<String>>{};
  for (final x in l) {
    sessoes.putIfAbsent(segundaDe(x.dia), () => {}).add(x.sessaoId);
  }
  return {for (final MapEntry(key: s, value: ids) in sessoes.entries) s: ids.length};
}

/// Séries de trabalho concluídas por músculo primário, da maior para a menor.
List<(String, int)> seriesPorMusculo(Iterable<SeriesNaSessao> l) {
  final r = <String, int>{};
  for (final x in l) {
    final n = x.series.where((s) => s.conta).length;
    if (n == 0) continue;
    for (final m in x.musculos) {
      r.update(m, (v) => v + n, ifAbsent: () => n);
    }
  }
  return [for (final e in r.entries) (e.key, e.value)]..sort((a, b) => b.$2.compareTo(a.$2));
}

/// Melhor 1RM estimado de cada sessão do exercício, em ordem de dia.
List<({String dia, double umRm})> umRmPorSessao(Iterable<SeriesNaSessao> l, String exercicioId) {
  final porSessao = <String, (String, List<SerieDados>)>{};
  for (final x in l.where((x) => x.exercicioId == exercicioId)) {
    porSessao.putIfAbsent(x.sessaoId, () => (x.dia, [])).$2.addAll(x.series);
  }
  return [
    for (final (dia, series) in porSessao.values)
      if (melhorUmRm(series) case final v?) (dia: dia, umRm: v)
  ]..sort((a, b) => a.dia.compareTo(b.dia));
}

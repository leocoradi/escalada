/// Métricas de treino do doc 09. Dart puro.
library;

/// O que as métricas precisam de uma série.
class SerieDados {
  const SerieDados({this.cargaKg, this.repeticoes, this.tipo = 'trabalho', this.concluida = true, this.duracaoS, this.distanciaM});
  final double? cargaKg;
  final int? repeticoes;
  final String tipo;
  final bool concluida;
  final int? duracaoS;
  final double? distanciaM;

  /// Só séries de trabalho concluídas entram nas métricas (doc 09).
  bool get conta => tipo == 'trabalho' && concluida && (repeticoes ?? 0) > 0;
  bool get comCarga => (cargaKg ?? 0) > 0;

  /// Série de cardio feita: de trabalho, concluída e com duração ou distância.
  bool get contaCardio => tipo == 'trabalho' && concluida && ((duracaoS ?? 0) > 0 || (distanciaM ?? 0) > 0);
}

/// Esportes e atividades registrados por tempo (fase 2), semeados no catálogo
/// com id `atividade:<chave>`. `tipoHc` é o nome em HealthWorkoutActivityType
/// do plugin health; atividade criada pelo usuário vai como OTHER.
const atividadesPadrao = <String, ({String nome, String tipoHc})>{
  'academia': (nome: 'Academia', tipoHc: 'STRENGTH_TRAINING'),
  'judo': (nome: 'Judô', tipoHc: 'MARTIAL_ARTS'),
  'jiu_jitsu': (nome: 'Jiu-jítsu', tipoHc: 'MARTIAL_ARTS'),
  'muay_thai': (nome: 'Muay thai', tipoHc: 'MARTIAL_ARTS'),
  'boxe': (nome: 'Boxe', tipoHc: 'BOXING'),
  'natacao': (nome: 'Natação', tipoHc: 'SWIMMING_POOL'),
  'tenis': (nome: 'Tênis', tipoHc: 'TENNIS'),
  'futebol': (nome: 'Futebol', tipoHc: 'SOCCER'),
  'volei': (nome: 'Vôlei', tipoHc: 'VOLLEYBALL'),
  'basquete': (nome: 'Basquete', tipoHc: 'BASKETBALL'),
  'corrida': (nome: 'Corrida', tipoHc: 'RUNNING'),
  'caminhada': (nome: 'Caminhada', tipoHc: 'WALKING'),
  'ciclismo': (nome: 'Ciclismo', tipoHc: 'BIKING'),
  'trilha': (nome: 'Trilha', tipoHc: 'HIKING'),
  'escalada': (nome: 'Escalada', tipoHc: 'ROCK_CLIMBING'),
  'funcional': (nome: 'Funcional', tipoHc: 'HIGH_INTENSITY_INTERVAL_TRAINING'),
  'yoga': (nome: 'Yoga', tipoHc: 'YOGA'),
  'pilates': (nome: 'Pilates', tipoHc: 'PILATES'),
  'danca': (nome: 'Dança', tipoHc: 'DANCING'),
  'surfe': (nome: 'Surfe', tipoHc: 'SURFING'),
};

/// Exercício registrado por duração e distância, sem carga nem repetições.
bool porTempo(String tipoExercicio) => tipoExercicio == 'cardio' || tipoExercicio == 'atividade';

/// Tipo de treino no Health Connect: com série de força, treino de força;
/// só por tempo e de uma atividade do app, o tipo dela; senão, OTHER.
/// [series]: id do exercício e dados de cada série da sessão.
String tipoTreinoHc(Iterable<(String exercicioId, SerieDados serie)> series) {
  if (series.any((x) => x.$2.conta)) return 'STRENGTH_TRAINING';
  final ids = {for (final (id, s) in series) if (s.contaCardio) id};
  if (ids.length != 1 || !ids.single.startsWith('atividade:')) return 'OTHER';
  return atividadesPadrao[ids.single.substring('atividade:'.length)]?.tipoHc ?? 'OTHER';
}

/// Cardio: até 24 h por série e até 1.000 km (acima disso é erro de digitação).
const limitesCardio = (duracaoMaxS: 24 * 3600, distanciaMaxM: 1000000.0);

/// Mensagem de erro de uma série de cardio, ou null.
String? erroCardio(int? duracaoS, double? distanciaM) {
  if (duracaoS != null && (duracaoS < 0 || duracaoS > limitesCardio.duracaoMaxS)) {
    return 'Duração entre 0 e 24 h.';
  }
  if (distanciaM != null && (distanciaM < 0 || distanciaM > limitesCardio.distanciaMaxM)) {
    return 'Distância entre 0 e 1.000 km.';
  }
  return null;
}

/// Soma de duração e distância das séries de cardio feitas.
({int duracaoS, double distanciaM}) totalCardio(Iterable<SerieDados> series) => series
    .where((s) => s.contaCardio)
    .fold((duracaoS: 0, distanciaM: 0.0),
        (t, s) => (duracaoS: t.duracaoS + (s.duracaoS ?? 0), distanciaM: t.distanciaM + (s.distanciaM ?? 0)));

/// 1.900 s → "32 min"; 4.500 s → "1 h 15"; segundos arredondados ao minuto.
String formatarTempo(int segundos) {
  final m = (segundos / 60).round();
  if (m < 60) return '$m min';
  return m % 60 == 0 ? '${m ~/ 60} h' : '${m ~/ 60} h ${(m % 60).toString().padLeft(2, '0')}';
}

/// 5.230 m → "5,23 km"; 800 m → "800 m".
String formatarDistancia(double metros) {
  if (metros < 1000) return '${metros.round()} m';
  final km = (metros / 10).round() / 100;
  final t = km.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  return '${t.replaceAll('.', ',')} km';
}

/// "32 min · 5,2 km" do total de cardio; vazio sem cardio feito.
String resumoCardio(Iterable<SerieDados> series) {
  final t = totalCardio(series);
  return [
    if (t.duracaoS > 0) formatarTempo(t.duracaoS),
    if (t.distanciaM > 0) formatarDistancia(t.distanciaM),
  ].join(' · ');
}

const tiposSerie = ['aquecimento', 'trabalho', 'falha'];
const faixasRecorde = [1, 3, 5, 8, 10];
/// Repetições de 0 a 100; carga acima de 500 kg pede confirmação (doc 09);
/// acima de 1.000 kg é recusada como erro de digitação.
const limites = (repsMax: 100, cargaConfirmar: 500.0, cargaMax: 1000.0);

/// Volume em kg: `carga × repetições` das séries que contam e têm carga.
double volumeKg(Iterable<SerieDados> series) => series
    .where((s) => s.conta && s.comCarga)
    .fold(0.0, (t, s) => t + s.cargaKg! * s.repeticoes!);

/// Repetições de peso corporal (sem carga), exibidas à parte do volume em kg.
int repeticoesSemCarga(Iterable<SerieDados> series) => series
    .where((s) => s.conta && !s.comCarga)
    .fold(0, (t, s) => t + s.repeticoes!);

/// 1RM estimado por Epley, só de 1 a 10 repetições; com 1, a própria carga.
double? umRm(double carga, int reps) {
  if (carga <= 0 || reps < 1 || reps > 10) return null;
  return reps == 1 ? carga : carga * (1 + reps / 30);
}

double? melhorUmRm(Iterable<SerieDados> series) {
  double? m;
  for (final s in series.where((s) => s.conta && s.comCarga)) {
    final v = umRm(s.cargaKg!, s.repeticoes!);
    if (v != null && (m == null || v > m)) m = v;
  }
  return m;
}

/// Maior carga com pelo menos [n] repetições.
double? melhorCarga(Iterable<SerieDados> series, int n) {
  double? m;
  for (final s in series.where((s) => s.conta && s.comCarga && s.repeticoes! >= n)) {
    if (m == null || s.cargaKg! > m) m = s.cargaKg;
  }
  return m;
}

/// Recordes da sessão contra todo o histórico anterior do exercício. Sem
/// histórico, não há recorde: a primeira vez não compete com nada.
List<String> recordes(Iterable<SerieDados> anteriores, Iterable<SerieDados> sessao) {
  if (!anteriores.any((s) => s.conta && s.comCarga)) return const [];
  final r = <String>[];
  final antes = melhorUmRm(anteriores), agora = melhorUmRm(sessao);
  if (agora != null && (antes == null || agora > antes)) r.add('1RM estimado');
  for (final n in faixasRecorde) {
    final a = melhorCarga(anteriores, n), b = melhorCarga(sessao, n);
    if (b != null && (a == null || b > a)) r.add('carga com $n+ repetições');
  }
  return r;
}

/// "3×8 @ 60 kg" quando as séries são iguais; senão "60 kg×8, 62,5 kg×6".
String resumoSeries(Iterable<SerieDados> series) {
  final l = series.where((s) => s.conta).toList();
  if (l.isEmpty) return resumoCardio(series);
  String kg(double? c) => c == null || c == 0
      ? 'peso corporal'
      : '${c == c.roundToDouble() ? c.toInt() : c.toString().replaceAll('.', ',')} kg';
  final iguais = l.every((s) => s.cargaKg == l.first.cargaKg && s.repeticoes == l.first.repeticoes);
  if (iguais) return '${l.length}×${l.first.repeticoes} @ ${kg(l.first.cargaKg)}';
  return l.map((s) => '${kg(s.cargaKg)}×${s.repeticoes}').join(', ');
}

/// Carga ajustada pelos botões − e +: passo de 2,5 kg, mínimo 0, precisão 0,5.
double ajustarCarga(double? atual, double passo) {
  final v = (atual ?? 0) + passo;
  return v <= 0 ? 0 : (v * 2).roundToDouble() / 2;
}

/// Mensagem de erro de uma série, ou null (doc 09, regra 3).
String? erroSerie(double? carga, int? reps) {
  if (reps != null && (reps < 0 || reps > limites.repsMax)) return 'Repetições de 0 a 100.';
  if (carga != null && (carga.isNaN || carga < 0 || carga > limites.cargaMax)) {
    return 'Carga de 0 a 1.000 kg.';
  }
  return null;
}

bool cargaPedeConfirmacao(double? carga) => (carga ?? 0) > limites.cargaConfirmar;

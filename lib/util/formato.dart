const _dias = ['seg', 'ter', 'qua', 'qui', 'sex', 'sáb', 'dom'];
const _meses = [
  'jan', 'fev', 'mar', 'abr', 'mai', 'jun',
  'jul', 'ago', 'set', 'out', 'nov', 'dez'
];

/// "ter, 2 dez 2026 · 07:30", no fuso do aparelho.
String dataHora(DateTime instante) {
  final l = instante.toLocal();
  final hh = l.hour.toString().padLeft(2, '0');
  final mm = l.minute.toString().padLeft(2, '0');
  return '${_dias[l.weekday - 1]}, ${l.day} ${_meses[l.month - 1]} ${l.year} · $hh:$mm';
}

/// "ter, 2 dez"
String diaCurto(DateTime d) => '${_dias[d.weekday - 1]}, ${d.day} ${_meses[d.month - 1]}';

/// 82.4 → "82,4"
String decimal(double v, {int casas = 1}) =>
    v.toStringAsFixed(casas).replaceAll('.', ',');

/// −0,4 / +1,2, com o sinal de menos tipográfico.
String sinalDecimal(double v) => '${v < 0 ? '−' : '+'}${decimal(v.abs())}';

/// Lê número digitado com vírgula ou ponto decimal ("82,4", "82.4", " 82 ").
/// Ponto seguido de grupos de 3 dígitos é separador de milhar, como o app
/// mostra: "2.800" → 2800 e "1.250,5" → 1250,5; "2.5" continua 2,5.
/// Devolve null se não for um número.
double? lerDecimal(String texto) {
  var t = texto.trim();
  if (RegExp(r'^-?\d{1,3}(\.\d{3})+(,\d+)?$').hasMatch(t)) t = t.replaceAll('.', '');
  return double.tryParse(t.replaceAll(',', '.'));
}

/// Duração digitada, em minutos: "7:30", "7h30", "7h", "7,5" (horas) ou
/// "45 min". Devolve null se não entender ou se for negativa.
double? lerDuracao(String texto) {
  final t = texto.trim().toLowerCase().replaceAll(' ', '');
  final min = RegExp(r'^(\d+)min$').firstMatch(t);
  if (min != null) return double.parse(min[1]!);
  final hm = RegExp(r'^(\d+)(?::|h)(\d{0,2})$').firstMatch(t);
  if (hm != null) {
    final m = hm[2]!.isEmpty ? 0 : int.parse(hm[2]!);
    return m < 60 ? int.parse(hm[1]!) * 60.0 + m : null;
  }
  final h = lerDecimal(t);
  return h == null || h < 0 ? null : (h * 60).roundToDouble();
}

/// 450 → "7 h 30"; 420 → "7 h"; 45 → "45 min".
String formatarDuracao(double minutos) {
  final m = minutos.round();
  if (m < 60) return '$m min';
  return m % 60 == 0 ? '${m ~/ 60} h' : '${m ~/ 60} h ${(m % 60).toString().padLeft(2, '0')}';
}

/// "4 unidades", "1,5 xícara", "2 colheres de sopa": a primeira palavra da
/// medida vai para o plural a partir de 2.
// shortcut: plural só por terminação (vogal, -ão, -r/-z/-s) e só da primeira
// palavra; medida própria como "pastel" ou "porção pequena" sai no singular
// ou sem concordância. Trocar por plural gravado com a porção se incomodar.
String quantidadeEmMedida(double n, String medida) {
  final casas = n == n.roundToDouble() ? 0 : 1;
  if (n < 2) return '${decimal(n, casas: casas)} $medida';
  final [p, ...resto] = medida.split(' ');
  final plural = switch (p) {
    _ when p.endsWith('ão') => '${p.substring(0, p.length - 2)}ões',
    _ when RegExp(r'[rzs]$').hasMatch(p) => '${p}es',
    _ when RegExp(r'[aeiouáéíóúâêô]$').hasMatch(p) => '${p}s',
    _ => p,
  };
  return '${decimal(n, casas: casas)} ${[plural, ...resto].join(' ')}';
}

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

/// Lê número digitado com vírgula ou ponto decimal ("82,4", "82.4", " 82 ").
/// Devolve null se não for um número.
double? lerDecimal(String texto) =>
    double.tryParse(texto.trim().replaceAll(',', '.'));

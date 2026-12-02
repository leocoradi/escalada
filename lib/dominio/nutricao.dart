/// Regras de cálculo de calorias e macros do doc 07. Dart puro: sem banco,
/// rede nem Health Connect (doc 02).
library;

/// kcal e macros em gramas. Null = valor desconhecido.
class Macros {
  const Macros({this.kcal, this.proteinaG, this.carboidratoG, this.gorduraG});
  final double? kcal, proteinaG, carboidratoG, gorduraG;

  static const zero = Macros(kcal: 0, proteinaG: 0, carboidratoG: 0, gorduraG: 0);

  /// Valor de [gramas] (ou ml) de um alimento cujos valores são por 100.
  /// Fórmula do doc 07: `valor_n = snapshot_n_por_100 × quantidade_base / 100`.
  Macros paraQuantidade(double gramas) {
    double? f(double? v) => v == null ? null : v * gramas / 100;
    return Macros(
        kcal: f(kcal), proteinaG: f(proteinaG), carboidratoG: f(carboidratoG), gorduraG: f(gorduraG));
  }

  /// Soma em que valor ausente conta 0 (doc 07, Energia, regra 3).
  Macros operator +(Macros o) => Macros(
        kcal: (kcal ?? 0) + (o.kcal ?? 0),
        proteinaG: (proteinaG ?? 0) + (o.proteinaG ?? 0),
        carboidratoG: (carboidratoG ?? 0) + (o.carboidratoG ?? 0),
        gorduraG: (gorduraG ?? 0) + (o.gorduraG ?? 0),
      );

  bool get completo =>
      kcal != null && proteinaG != null && carboidratoG != null && gorduraG != null;
}

/// Snapshot por 100 g gravado no registro (doc 04): kcal da fonte; sem kcal e
/// com os três macros, kcal estimada por 4/4/9 (doc 07, Energia).
({Macros por100, bool energiaEstimada}) snapshotPor100(Macros fonte) {
  if (fonte.kcal != null ||
      fonte.proteinaG == null ||
      fonte.carboidratoG == null ||
      fonte.gorduraG == null) {
    return (por100: fonte, energiaEstimada: false);
  }
  return (
    por100: Macros(
      kcal: 4 * fonte.proteinaG! + 4 * fonte.carboidratoG! + 9 * fonte.gorduraG!,
      proteinaG: fonte.proteinaG,
      carboidratoG: fonte.carboidratoG,
      gorduraG: fonte.gorduraG,
    ),
    energiaEstimada: true,
  );
}

/// Meta diária (doc 07, Metas).
class Meta {
  const Meta({
    required this.vigenteDesde,
    required this.kcal,
    required this.proteinaG,
    required this.carboidratoG,
    required this.gorduraG,
    this.toleranciaPct = 10,
  });
  final String vigenteDesde; // AAAA-MM-DD
  final double kcal, proteinaG, carboidratoG, gorduraG, toleranciaPct;

  /// Mensagem de erro, ou null se a meta pode ser salva (regra 4).
  String? get erro {
    if (kcal <= 0) return 'As calorias precisam ser maiores que zero.';
    if (proteinaG < 0 || carboidratoG < 0 || gorduraG < 0) {
      return 'Os macros não podem ser negativos.';
    }
    if (toleranciaPct < 0 || toleranciaPct > 100) return 'Tolerância entre 0 e 100%.';
    return null;
  }

  /// kcal pelos macros (4/4/9) diverge mais de 5% da kcal informada (regra 3).
  bool get inconsistente => (kcalPelosMacros - kcal).abs() / kcal > 0.05;
  double get kcalPelosMacros => 4 * proteinaG + 4 * carboidratoG + 9 * gorduraG;

  /// Dia com registro está dentro da meta (doc 07, Aderência, regra 2).
  bool dentro(double kcalConsumida) =>
      (kcalConsumida - kcal).abs() <= kcal * toleranciaPct / 100;
}

/// Meta de maior `vigenteDesde` ≤ [dataLocal] (regra 2). Datas AAAA-MM-DD
/// comparam certo como texto.
Meta? metaDoDia(Iterable<Meta> metas, String dataLocal) {
  Meta? escolhida;
  for (final m in metas) {
    if (m.vigenteDesde.compareTo(dataLocal) <= 0 &&
        (escolhida == null || m.vigenteDesde.compareTo(escolhida.vigenteDesde) > 0)) {
      escolhida = m;
    }
  }
  return escolhida;
}

/// Refeição sugerida pela hora (doc 03, fluxo 1).
// shortcut: faixas fixas (café até 10h, almoço até 15h, lanche até 18h, jantar
// até 22h, ceia depois); tornar editável em Ajustes se não bater com a rotina.
String refeicaoPelaHora(DateTime agora) => switch (agora.hour) {
      < 4 => 'ceia',
      < 10 => 'cafe',
      < 15 => 'almoco',
      < 18 => 'lanche',
      < 22 => 'jantar',
      _ => 'ceia',
    };

const tiposRefeicao = ['cafe', 'almoco', 'lanche', 'jantar', 'ceia'];

String nomeRefeicao(String tipo) => switch (tipo) {
      'cafe' => 'Café da manhã',
      'almoco' => 'Almoço',
      'lanche' => 'Lanche',
      'jantar' => 'Jantar',
      'ceia' => 'Ceia',
      _ => 'Outra',
    };

/// kcal: inteiro, meio para cima (doc 07, Arredondamento).
String formatarKcal(double kcal) => _milhar((kcal + 0.5).floor());

/// Inteiro com separador de milhar: 1250 → "1.250".
String formatarInteiro(double v) => _milhar((v + 0.5).floor());

/// Macro: inteiro; entre 0 e 0,5 g vira "< 1"; zero exato "0".
String formatarGramas(double g) {
  if (g > 0 && g < 0.5) return '< 1';
  return _milhar((g + 0.5).floor());
}

/// Percentual inteiro, sem limite em 100%.
String formatarPct(double parte, double total) =>
    total <= 0 ? '—' : '${(parte / total * 100 + 0.5).floor()}%';

String _milhar(int n) {
  final s = n.abs().toString();
  final b = StringBuffer(n < 0 ? '-' : '');
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}

/// Texto para busca: minúsculas e sem acento (doc 06, "Buscar alimento").
String normalizar(String s) {
  const de = 'áàâãäéèêëíìîïóòôõöúùûüçñ';
  const para = 'aaaaaeeeeiiiiooooouuuucn';
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    final c = String.fromCharCode(r);
    final i = de.indexOf(c);
    b.write(i < 0 ? c : para[i]);
  }
  return b.toString();
}

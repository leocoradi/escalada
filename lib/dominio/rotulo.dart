import 'nutricao.dart' show normalizar;

/// Um trecho de texto lido na foto, com a posição na imagem (pixels).
typedef TrechoFoto = ({double x, double topo, double base, String texto});

/// Remonta as linhas da tabela a partir dos trechos que o reconhecimento de
/// texto devolve. O leitor costuma separar a tabela em colunas (rótulos de um
/// lado, números do outro); aqui cada trecho entra na linha cuja altura média
/// fica a menos de meia altura de texto dele, e a linha sai da esquerda para a
/// direita.
// shortcut: foto inclinada mais que meia linha de ponta a ponta mistura linhas
// vizinhas; se isso aparecer no uso, endireitar pelo ângulo das caixas antes.
List<String> linhasDaFoto(List<TrechoFoto> trechos) {
  final ordenados = [...trechos.where((t) => t.texto.trim().isNotEmpty)]
    ..sort((a, b) => (a.topo + a.base).compareTo(b.topo + b.base));
  final linhas = <List<TrechoFoto>>[];
  for (final t in ordenados) {
    final centro = (t.topo + t.base) / 2;
    final atual = linhas.isEmpty ? null : linhas.last;
    final media = atual == null ? 0.0 : atual.map((e) => (e.topo + e.base) / 2).reduce((a, b) => a + b) / atual.length;
    if (atual != null && (centro - media).abs() <= (t.base - t.topo) / 2) {
      atual.add(t);
    } else {
      linhas.add([t]);
    }
  }
  return [
    for (final l in linhas) (l..sort((a, b) => a.x.compareTo(b.x))).map((t) => t.texto.trim()).join(' '),
  ];
}

/// O que deu para ler da tabela nutricional. Com [por100], os valores são
/// por 100 g ou 100 ml (tabela no formato de 2022, que tem a coluna "100 g");
/// sem, são por porção (formato antigo). Campo null = não encontrado.
class RotuloLido {
  const RotuloLido({this.porcao, this.unidade = 'g', this.por100 = false, this.kcal, this.proteinaG, this.carboidratoG, this.gorduraG});
  final double? porcao;
  final String unidade; // 'g' ou 'ml'
  final bool por100;
  final double? kcal, proteinaG, carboidratoG, gorduraG;

  int get encontrados => [kcal, proteinaG, carboidratoG, gorduraG].whereType<double>().length;
}

final _numero = RegExp(r'(?<![\w,.])(\d+(?:[.,]\d+)?)(?![\d])');
final _quantidade = RegExp(r'(\d+(?:[.,]\d+)?)\s*(g|ml)\b');

double _decimal(String s) => double.parse(s.replaceAll(',', '.'));

/// Lê porção, kcal, proteína, carboidrato e gorduras totais das linhas da
/// tabela nutricional brasileira (RDC 429/2020 e o formato anterior).
/// Devolve null quando não acha nenhum dos quatro valores.
RotuloLido? lerRotulo(List<String> linhas) {
  // A nota de rodapé ("dieta de 2.000 kcal", "necessidades energéticas") fica de fora.
  final l = [
    for (final t in linhas)
      if (normalizar(t).replaceAll(RegExp(r'\s+'), ' ').trim() case final n
          when !RegExp(r'dieta|diarios|necessidade').hasMatch(n))
        n,
  ];

  // Primeiro número depois do nome do nutriente, sem contar unidades entre
  // parênteses: "proteinas (g) 8,0 2,4 5" → 8,0; "proteinas 3,0 g 4%" → 3,0.
  // Na linha de energia vale antes o número colado em "kcal" (formato antigo:
  // "504 kj = 120 kcal").
  double? valor(bool Function(String) eh) {
    for (final t in l.where(eh)) {
      final m = RegExp(r'(\d+(?:[.,]\d+)?)\s*kcal').firstMatch(t) ??
          _numero.firstMatch(t.replaceAll(RegExp(r'\([^)]*\)'), ' '));
      if (m != null) return _decimal(m[1]!);
    }
    return null;
  }

  final cabecalho = l.firstWhere((t) => RegExp(r'\b100\s*(g|ml)\b').hasMatch(t) && !t.contains('porcao'),
      orElse: () => '');
  final linhaPorcao = l.firstWhere((t) => t.contains('porcao') && !t.contains('embalage') && _quantidade.hasMatch(t),
      orElse: () => '');
  // Porção: a linha "Porção: 30 g"; senão, a segunda coluna do cabeçalho "100 g | 30 g".
  final qPorcao = _quantidade.firstMatch(linhaPorcao) ?? _quantidade.allMatches(cabecalho).skip(1).firstOrNull;

  final lido = RotuloLido(
    porcao: qPorcao == null ? null : _decimal(qPorcao[1]!),
    unidade: (qPorcao ?? _quantidade.firstMatch(cabecalho))?[2] ?? 'g',
    por100: cabecalho.isNotEmpty,
    kcal: valor((t) => t.contains('energ')),
    proteinaG: valor((t) => t.contains('protei')),
    carboidratoG: valor((t) => t.contains('carboidrat') && !t.contains('acucar')),
    gorduraG: valor((t) => RegExp(r'gorduras? tota').hasMatch(t)) ??
        valor((t) => (t.contains('gordura') || t.contains('lipidio')) &&
            !RegExp(r'satur|trans|mono|poli|insat').hasMatch(t)),
  );
  return lido.encontrados == 0 ? null : lido;
}

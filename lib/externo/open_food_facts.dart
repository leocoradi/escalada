import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Produto do Open Food Facts já validado, com valores por 100 g (ou 100 ml).
class ProdutoOff {
  const ProdutoOff({
    required this.codigo,
    required this.nome,
    this.marca,
    required this.base,
    this.kcal,
    this.proteinaG,
    this.carboidratoG,
    this.gorduraG,
    this.fibraG,
    this.sodioMg,
    this.porcaoNome,
    this.porcaoG,
  });
  final String codigo, nome, base;
  final String? marca, porcaoNome;
  final double? kcal, proteinaG, carboidratoG, gorduraG, fibraG, sodioMg, porcaoG;

  /// kcal e os três macros presentes: dá para registrar sem completar o rótulo.
  bool get completo =>
      kcal != null && proteinaG != null && carboidratoG != null && gorduraG != null;

  List<String> get faltando => [
        if (kcal == null) 'kcal',
        if (proteinaG == null) 'proteína',
        if (carboidratoG == null) 'carboidrato',
        if (gorduraG == null) 'gordura',
      ];
}

/// Código de barras EAN-8, UPC-A, EAN-13 ou GTIN-14: só dígitos.
bool codigoValido(String c) => RegExp(r'^\d{8,14}$').hasMatch(c);

/// Lê a resposta da API v2 (`/api/v2/product/{código}`). Devolve null se o
/// produto não existe. Valores fora da faixa física viram null (doc 05:
/// dado externo é validado antes de gravar).
ProdutoOff? lerProduto(String codigo, Map<String, Object?> json) {
  final p = json['product'];
  if (json['status'] != 1 || p is! Map<String, Object?>) return null;
  final n = p['nutriments'] is Map<String, Object?>
      ? p['nutriments'] as Map<String, Object?>
      : const <String, Object?>{};
  final porcaoG = _num(p['serving_quantity']);
  final porcaoValida = porcaoG != null && porcaoG > 0 && porcaoG <= 5000;

  // Por 100 g; se só houver por porção, converte (doc 07, regra 6).
  double? por100(String chave) {
    final v = _num(n['${chave}_100g']);
    if (v != null) return v;
    final s = _num(n['${chave}_serving']);
    return s != null && porcaoValida ? s / porcaoG * 100 : null;
  }

  double? faixa(double? v, double max) => v != null && v >= 0 && v <= max ? v : null;

  final kj = por100('energy-kj');
  final kcal = faixa(por100('energy-kcal') ?? (kj == null ? null : kj / 4.184), 900);
  var proteina = faixa(por100('proteins'), 100);
  var carbo = faixa(por100('carbohydrates'), 100);
  var gordura = faixa(por100('fat'), 100);
  // Macros que somam mais que 100 g em 100 g são erro de digitação na base.
  if ((proteina ?? 0) + (carbo ?? 0) + (gordura ?? 0) > 101) {
    proteina = carbo = gordura = null;
  }
  final sodioG = faixa(por100('sodium'), 100);

  final nome = _texto(p['product_name_pt']) ?? _texto(p['product_name']);
  return ProdutoOff(
    codigo: codigo,
    nome: nome ?? 'Produto $codigo',
    marca: _texto(p['brands']),
    // shortcut: decide 100 ml só pela unidade da embalagem; revisar se aparecer
    // bebida com valores por 100 g (ou o contrário) no teste dos 20 produtos.
    base: p['product_quantity_unit'] == 'ml' ? '100ml' : '100g',
    kcal: kcal,
    proteinaG: proteina,
    carboidratoG: carbo,
    gorduraG: gordura,
    fibraG: faixa(por100('fiber'), 100),
    sodioMg: sodioG == null ? null : sodioG * 1000,
    porcaoNome: porcaoValida ? (_texto(p['serving_size']) ?? 'porção') : null,
    porcaoG: porcaoValida ? porcaoG : null,
  );
}

double? _num(Object? v) => switch (v) {
      num n when n.isFinite => n.toDouble(),
      String s => double.tryParse(s.replaceAll(',', '.')),
      _ => null,
    };

String? _texto(Object? v) {
  if (v is! String) return null;
  final t = v.trim();
  if (t.isEmpty) return null;
  return t.length > 200 ? t.substring(0, 200) : t;
}

/// Cliente da API do Open Food Facts. Envia só o código de barras (doc 05).
/// Tempo limite de 10 s e até 2 novas tentativas com espera crescente (doc 02).
class OpenFoodFacts {
  static const _campos = 'code,product_name,product_name_pt,brands,nutriments,'
      'serving_size,serving_quantity,product_quantity_unit';
  // A API pede User-Agent próprio; sem dado pessoal (doc 05).
  static const _agente = 'Escalada/0.1 (app pessoal Android)';

  Future<ProdutoOff?> buscar(String codigo) async {
    if (!codigoValido(codigo)) throw ArgumentError('Código de barras inválido.');
    final url = Uri.https('world.openfoodfacts.org',
        '/api/v2/product/$codigo.json', {'fields': _campos});
    for (var tentativa = 0;; tentativa++) {
      try {
        final (status, corpo) = await _get(url);
        if (status == 404) return null;
        if (status == 200) {
          final json = jsonDecode(corpo);
          return json is Map<String, Object?> ? lerProduto(codigo, json) : null;
        }
        if (status != 429 && status < 500) {
          throw HttpException('Open Food Facts respondeu $status.');
        }
        if (tentativa >= 2) throw HttpException('Open Food Facts indisponível ($status).');
      } on SocketException {
        if (tentativa >= 2) rethrow;
      } on TimeoutException {
        if (tentativa >= 2) rethrow;
      }
      await Future<void>.delayed(Duration(seconds: 1 << tentativa)); // 1 s, 2 s
    }
  }

  Future<(int, String)> _get(Uri url) async {
    final cliente = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10)
      ..userAgent = _agente;
    try {
      final req = await cliente.getUrl(url).timeout(const Duration(seconds: 10));
      final res = await req.close().timeout(const Duration(seconds: 10));
      // Limite de 1 MB: a resposta com só os campos pedidos tem poucos KB.
      final corpo = await res
          .timeout(const Duration(seconds: 10))
          .fold<List<int>>([], (a, b) {
        if (a.length + b.length > 1 << 20) throw const HttpException('Resposta grande demais.');
        return a..addAll(b);
      });
      return (res.statusCode, utf8.decode(corpo, allowMalformed: true));
    } finally {
      cliente.close(force: true);
    }
  }
}

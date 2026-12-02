import 'package:escalada/externo/open_food_facts.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, Object?> resposta(Map<String, Object?> produto) =>
      {'status': 1, 'product': produto};

  test('lê valores por 100 g e converte sódio para mg', () {
    final p = lerProduto('7891000100103', resposta({
      'product_name': 'Achocolatado',
      'brands': 'Marca',
      'nutriments': {
        'energy-kcal_100g': 380,
        'proteins_100g': '4,5',
        'carbohydrates_100g': 85,
        'fat_100g': 2,
        'sodium_100g': 0.1,
      },
    }))!;
    expect(p.kcal, 380);
    expect(p.proteinaG, 4.5);
    expect(p.sodioMg, 100);
    expect(p.completo, isTrue);
    expect(p.base, '100g');
  });

  test('converte valores só por porção usando o peso da porção', () {
    final p = lerProduto('12345678', resposta({
      'product_name': 'Biscoito',
      'serving_quantity': 30,
      'serving_size': '30 g (6 biscoitos)',
      'nutriments': {'energy-kcal_serving': 150, 'proteins_serving': 3},
    }))!;
    expect(p.kcal, closeTo(500, 1e-9));
    expect(p.proteinaG, closeTo(10, 1e-9));
    expect(p.porcaoG, 30);
    expect(p.faltando, ['carboidrato', 'gordura']);
  });

  test('sem peso da porção, valor por porção fica faltando', () {
    final p = lerProduto('12345678',
        resposta({'nutriments': {'energy-kcal_serving': 150}}))!;
    expect(p.kcal, isNull);
    expect(p.nome, 'Produto 12345678');
  });

  test('usa kJ quando falta kcal e descarta valores impossíveis', () {
    final p = lerProduto('12345678', resposta({
      'nutriments': {
        'energy-kj_100g': 418.4,
        'proteins_100g': 60,
        'carbohydrates_100g': 60,
        'fat_100g': 10,
        'fiber_100g': -1,
      },
    }))!;
    expect(p.kcal, closeTo(100, 1e-9));
    expect(p.proteinaG, isNull); // 60 + 60 + 10 > 100 g
    expect(p.fibraG, isNull);
  });

  test('produto inexistente e código inválido', () {
    expect(lerProduto('12345678', {'status': 0}), isNull);
    expect(codigoValido('7891000100103'), isTrue);
    expect(codigoValido('123'), isFalse);
    expect(codigoValido('78910001001a3'), isFalse);
  });
}

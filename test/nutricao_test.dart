import 'package:escalada/dominio/nutricao.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('valor do registro pela fórmula por 100 g', () {
    const arroz = Macros(kcal: 128, proteinaG: 2.5, carboidratoG: 28.1, gorduraG: 0.2);
    final m = arroz.paraQuantidade(150);
    expect(m.kcal, closeTo(192, 1e-9));
    expect(m.proteinaG, closeTo(3.75, 1e-9));
  });

  test('soma conta ausente como 0 e marca incompleto', () {
    final t = const Macros(kcal: 100, proteinaG: 5) + const Macros(kcal: 50);
    expect(t.kcal, 150);
    expect(t.proteinaG, 5);
    expect(const Macros(kcal: 1).completo, isFalse);
  });

  test('kcal estimada por 4/4/9 só sem kcal e com os três macros', () {
    final s = snapshotPor100(const Macros(proteinaG: 10, carboidratoG: 20, gorduraG: 5));
    expect(s.por100.kcal, 165);
    expect(s.energiaEstimada, isTrue);
    final s2 = snapshotPor100(const Macros(kcal: 100, proteinaG: 10, carboidratoG: 20, gorduraG: 5));
    expect(s2.por100.kcal, 100);
    expect(s2.energiaEstimada, isFalse);
    final s3 = snapshotPor100(const Macros(proteinaG: 10));
    expect(s3.por100.kcal, isNull);
  });

  test('meta do dia: maior vigente_desde até a data', () {
    const a = Meta(vigenteDesde: '2026-11-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 67);
    const b = Meta(vigenteDesde: '2026-12-02', kcal: 2200, proteinaG: 160, carboidratoG: 230, gorduraG: 70);
    expect(metaDoDia([b, a], '2026-11-30'), a);
    expect(metaDoDia([a, b], '2026-12-02'), b);
    expect(metaDoDia([a, b], '2026-10-31'), isNull);
  });

  test('validação, consistência e dia dentro da meta', () {
    const m = Meta(vigenteDesde: '2026-12-02', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 67);
    expect(m.erro, isNull);
    expect(m.kcalPelosMacros, 2003);
    expect(m.inconsistente, isFalse);
    expect(const Meta(vigenteDesde: 'x', kcal: 2000, proteinaG: 100, carboidratoG: 100, gorduraG: 10)
        .inconsistente, isTrue);
    expect(const Meta(vigenteDesde: 'x', kcal: 0, proteinaG: 1, carboidratoG: 1, gorduraG: 1).erro,
        isNotNull);
    expect(m.dentro(2200), isTrue); // 10% de 2000 = 200
    expect(m.dentro(2201), isFalse);
  });

  test('arredondamento de exibição', () {
    expect(formatarKcal(1419.5), '1.420');
    expect(formatarKcal(0.4), '0');
    expect(formatarGramas(0.3), '< 1');
    expect(formatarGramas(0), '0');
    expect(formatarGramas(97.5), '98');
    expect(formatarPct(1430, 2200), '65%');
    expect(formatarPct(2500, 2000), '125%');
    expect(formatarPct(10, 0), '—');
  });

  test('refeição pela hora e busca sem acento', () {
    expect(refeicaoPelaHora(DateTime(2026, 1, 1, 7)), 'cafe');
    expect(refeicaoPelaHora(DateTime(2026, 1, 1, 12, 59)), 'almoco');
    expect(refeicaoPelaHora(DateTime(2026, 1, 1, 23)), 'ceia');
    expect(refeicaoPelaHora(DateTime(2026, 1, 1, 2)), 'ceia');
    expect(normalizar('Feijão, CARIOCA, cozido'), 'feijao, carioca, cozido');
  });
}

import 'package:escalada/util/formato.dart';
import 'package:escalada/util/ids.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('lerDecimal aceita vírgula e ponto e recusa texto', () {
    expect(lerDecimal('82,4'), 82.4);
    expect(lerDecimal(' 82.4 '), 82.4);
    expect(lerDecimal('80'), 80);
    expect(lerDecimal(''), isNull);
    expect(lerDecimal('8,2,4'), isNull);
    expect(lerDecimal('abc'), isNull);
    // Milhar como o app mostra (meta de 2.800 kcal).
    expect(lerDecimal('2.800'), 2800);
    expect(lerDecimal('1.250,5'), 1250.5);
    expect(lerDecimal('12.345.678'), 12345678);
    expect(lerDecimal('2.5'), 2.5);
    expect(lerDecimal('2.50'), 2.5);
    expect(lerDecimal('1.2345'), 1.2345);
  });

  test('decimal usa vírgula e arredonda', () {
    expect(decimal(82.44), '82,4');
    expect(decimal(82.46), '82,5');
  });

  test('novoId gera UUID v4 válido e único', () {
    final re = RegExp(
        r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$');
    final ids = List.generate(1000, (_) => novoId());
    expect(ids.every(re.hasMatch), isTrue);
    expect(ids.toSet(), hasLength(1000));
  });

  test('dataLocal usa o dia local', () {
    expect(dataLocal(DateTime(2026, 1, 5, 23, 59)), '2026-01-05');
  });

  test('lerDuracao e formatarDuracao', () {
    expect(lerDuracao('7:30'), 450);
    expect(lerDuracao('7h30'), 450);
    expect(lerDuracao('7h'), 420);
    expect(lerDuracao('7,5'), 450);
    expect(lerDuracao('45 min'), 45);
    expect(lerDuracao('7:75'), isNull);
    expect(lerDuracao('-1'), isNull);
    expect(lerDuracao('abc'), isNull);
    expect(formatarDuracao(450), '7 h 30');
    expect(formatarDuracao(425), '7 h 05');
    expect(formatarDuracao(420), '7 h');
    expect(formatarDuracao(45), '45 min');
  });

  test('quantidadeEmMedida põe a primeira palavra no plural a partir de 2', () {
    expect(quantidadeEmMedida(4, 'unidade'), '4 unidades');
    expect(quantidadeEmMedida(1, 'unidade'), '1 unidade');
    expect(quantidadeEmMedida(1.5, 'xícara'), '1,5 xícara');
    expect(quantidadeEmMedida(2, 'colher de sopa'), '2 colheres de sopa');
    expect(quantidadeEmMedida(2.5, 'porção'), '2,5 porções');
    expect(quantidadeEmMedida(3, 'filé'), '3 filés');
    expect(quantidadeEmMedida(2, 'maço'), '2 maços');
    expect(quantidadeEmMedida(2, 'ml'), '2 ml');
  });
}

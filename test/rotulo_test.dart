import 'package:escalada/dominio/rotulo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('tabela de 2022: valores da coluna 100 g e porção da linha "Porção"', () {
    final r = lerRotulo([
      'INFORMAÇÃO NUTRICIONAL',
      'Porções por embalagem: 10',
      'Porção: 30 g (2 colheres de sopa)',
      '100 g 30 g %VD*',
      'Valor energético (kcal) 380 114 6',
      'Carboidratos totais (g) 70 21 7',
      'Açúcares totais (g) 12 3,6',
      'Proteínas (g) 8,0 2,4 5',
      'Gorduras totais (g) 7,5 2,3 3',
      'Gorduras saturadas (g) 1,2 0,4 2',
      '*Percentual de valores diários fornecidos pela porção. Dieta de 2.000 kcal',
    ])!;
    expect((r.por100, r.porcao, r.unidade), (true, 30, 'g'));
    expect([r.kcal, r.proteinaG, r.carboidratoG, r.gorduraG], [380, 8.0, 70, 7.5]);
  });

  test('formato antigo: valores por porção, kcal antes do kJ ou depois', () {
    final r = lerRotulo([
      'Porção de 200 ml (1 copo)',
      'Quantidade por porção %VD(*)',
      'Valor energético 504 kJ = 120 kcal 6%',
      'Carboidratos 20 g 7%',
      'Proteínas 3,0 g 4%',
      'Gorduras totais 3,0 g 5%',
      'Gorduras trans 0 g **',
    ])!;
    expect((r.por100, r.porcao, r.unidade), (false, 200, 'ml'));
    expect([r.kcal, r.proteinaG, r.carboidratoG, r.gorduraG], [120, 3.0, 20, 3.0]);
    expect(lerRotulo(['Valor energético 120 kcal = 504 kJ'])!.kcal, 120);
  });

  test('sem porção na linha própria, usa a segunda coluna do cabeçalho; lipídios', () {
    final r = lerRotulo(['100 ml 200 ml %VD', 'Valor energético (kcal) 45 90 5', 'Lipídios (g) 1,5 3,0 2'])!;
    expect((r.por100, r.porcao, r.unidade, r.kcal, r.gorduraG), (true, 200, 'ml', 45, 1.5));
    expect((r.proteinaG, r.carboidratoG), (null, null));
  });

  test('nota de rodapé e texto sem tabela não viram valor', () {
    expect(lerRotulo(['Dieta de 2.000 kcal ou 8.400 kJ. Necessidades energéticas']), isNull);
    expect(lerRotulo(['Biscoito recheado', 'Peso líquido 140 g']), isNull);
  });

  test('foto lida em colunas volta a ser uma linha por nutriente', () {
    TrechoFoto t(double x, double y, String s) => (x: x, topo: y, base: y + 20, texto: s);
    // Como o leitor costuma devolver: a coluna dos rótulos, depois cada coluna de números.
    final linhas = linhasDaFoto([
      t(10, 100, 'Valor energético (kcal)'),
      t(12, 131, 'Proteínas (g)'),
      t(11, 160, 'Gorduras totais (g)'),
      t(300, 103, '380'),
      t(301, 129, '8,0'),
      t(299, 162, '7,5'),
      t(400, 102, '114'),
      t(400, 158, '2,3'),
      t(5, 300, ' '),
    ]);
    expect(linhas, ['Valor energético (kcal) 380 114', 'Proteínas (g) 8,0', 'Gorduras totais (g) 7,5 2,3']);
    expect(lerRotulo(linhas)!.gorduraG, 7.5);
  });
}

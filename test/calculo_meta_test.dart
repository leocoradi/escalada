import 'package:escalada/dominio/calculo_meta.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final hoje = DateTime(2026, 12, 2);
  Perfil perfil({
    Sexo sexo = Sexo.masculino,
    String nascimento = '1990-06-15',
    Objetivo objetivo = Objetivo.manter,
    double? gordura,
    double ritmo = 0.5,
    Atividade atividade = Atividade.ativa,
  }) =>
      Perfil(
        sexo: sexo,
        nascimento: nascimento,
        alturaCm: 178,
        atividade: atividade,
        objetivo: objetivo,
        gorduraPct: gordura,
        ritmoPctSemana: ritmo,
      );

  test('idade em anos completos, contando o aniversário', () {
    expect(perfil().idade(hoje), 36);
    expect(perfil(nascimento: '1996-12-02').idade(hoje), 30);
    expect(perfil(nascimento: '1996-12-03').idade(hoje), 29);
    expect(perfil(nascimento: 'ontem').idade(hoje), isNull);
  });

  test('manter: Mifflin-St Jeor × PAL, proteína 1,6 g/kg, gordura 25% da kcal', () {
    final c = calcularMeta(perfil(), 82, hoje);
    // 10×82 + 6,25×178 − 5×36 + 5
    expect(c.basal, 1757.5);
    expect(c.formulaBasal, 'Mifflin-St Jeor');
    expect(c.gastoTotal, closeTo(3251.375, 1e-9));
    expect(c.meta.kcal, 3250);
    expect(c.meta.proteinaG, 131);
    expect(c.meta.gorduraG, 90);
    expect(c.meta.carboidratoG, 478);
    expect(c.meta.vigenteDesde, '2026-12-02');
    expect(c.meta.inconsistente, isFalse);
    expect(c.avisos, isEmpty);
  });

  test('mulher: constante −161', () {
    final c = calcularMeta(perfil(sexo: Sexo.feminino), 82, hoje);
    expect(c.basal, 1757.5 - 166);
  });

  test('perder 0,5%/semana: déficit de 7.700 kcal/kg e proteína 2,0 g/kg', () {
    final c = calcularMeta(perfil(objetivo: Objetivo.perder), 82, hoje);
    expect(c.ajuste, closeTo(-451, 1e-9)); // 0,005 × 82 × 7700 / 7
    expect(c.meta.kcal, 2800);
    expect(c.meta.proteinaG, 164);
    expect(c.meta.gorduraG, 78);
    expect(c.meta.carboidratoG, 361);
  });

  test('com % de gordura: Cunningham e proteína pela massa magra ao perder', () {
    final c = calcularMeta(perfil(objetivo: Objetivo.perder, gordura: 20), 82, hoje);
    expect(c.formulaBasal, startsWith('Cunningham'));
    expect(c.basal, closeTo(500 + 22 * 65.6, 1e-9));
    expect(c.meta.proteinaG, 151); // 2,3 × 65,6
  });

  test('ganhar: superávit de 10% do gasto total', () {
    final c = calcularMeta(perfil(objetivo: Objetivo.ganhar, ritmo: 5), 82, hoje);
    expect(c.ajuste, closeTo(325.1375, 1e-9)); // ritmo não vale ao ganhar
    expect(c.meta.kcal, 3580);
  });

  test('avisos: abaixo do basal, IMC alto sem % de gordura', () {
    final c = calcularMeta(
        perfil(objetivo: Objetivo.perder, ritmo: 1, atividade: Atividade.sedentaria), 120, hoje);
    expect(c.avisos.any((a) => a.contains('gasto basal')), isTrue);
    expect(c.avisos.any((a) => a.contains('IMC')), isTrue);
  });

  test('recusa menor de idade, ritmo fora da faixa e peso absurdo', () {
    expect(() => calcularMeta(perfil(nascimento: '2010-01-01'), 60, hoje), throwsArgumentError);
    expect(() => calcularMeta(perfil(objetivo: Objetivo.perder, ritmo: 2), 82, hoje),
        throwsArgumentError);
    expect(() => calcularMeta(perfil(), 10, hoje), throwsArgumentError);
    expect(() => calcularMeta(perfil(gordura: 80), 82, hoje), throwsArgumentError);
  });

  test('perfil vai e volta pelo JSON', () {
    final p = perfil(objetivo: Objetivo.perder, gordura: 18.5);
    final q = Perfil.fromJson(p.toJson());
    expect(q.toJson(), p.toJson());
    expect(q.ritmoPctSemana, 0.5);
  });
}

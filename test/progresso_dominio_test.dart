import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/dominio/progresso.dart';
import 'package:escalada/dominio/treino.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('período: início contando o próprio dia', () {
    expect(Periodo.semanas4.inicio('2026-12-28'), '2026-12-01');
    expect(Periodo.tudo.inicio('2026-12-28'), isNull);
    expect(noPeriodo('2026-11-30', '2026-12-01', '2026-12-28'), isFalse);
    expect(noPeriodo('2026-01-01', null, '2026-12-28'), isTrue);
  });

  test('peso: primeiro do dia, tendência a partir do 3º registro e variação', () {
    final pontos = pesosDiarios([
      (instante: DateTime(2026, 12, 1, 20), dia: '2026-12-01', kg: 81, importado: false),
      (instante: DateTime(2026, 12, 1, 7), dia: '2026-12-01', kg: 80, importado: true), // primeiro do dia
      (instante: DateTime(2026, 12, 2, 7), dia: '2026-12-02', kg: 82, importado: false),
    ]);
    expect(pontos.map((p) => (p.dia, p.kg, p.importado)), [('2026-12-01', 80.0, true), ('2026-12-02', 82.0, false)]);

    final kgs = <double>[80, 81, 82, 83, 84, 85, 86, 87];
    final t = tendencia(kgs);
    expect(t.take(2), [null, null]);
    expect(t[2], 81); // média de 3
    expect(t[6], 83); // média de 7
    expect(t[7], 84); // janela anda: 81..87

    final serie = [
      for (var i = 0; i < kgs.length; i++) (dia: '2026-12-${(i + 1).toString().padLeft(2, '0')}', kg: kgs[i], importado: false)
    ];
    // Hoje 08/12: 7 dias atrás é 01/12, sem tendência ainda.
    expect(variacao(serie, t, '2026-12-08', 7), isNull);
    expect(variacao(serie, t, '2026-12-10', 7), 84 - 81); // referência: 03/12
  });

  test('medida: último do período e variação desde o primeiro do período', () {
    final r = [(dia: '2026-10-01', valor: 90.0), (dia: '2026-12-01', valor: 86.0), (dia: '2026-12-20', valor: 84.5)];
    expect(resumoMedida(r, '2026-12-01', '2026-12-28'), (ultimo: 84.5, dia: '2026-12-20', variacao: -1.5));
    expect(resumoMedida(r, null, '2026-12-28')!.variacao, -5.5);
    expect(resumoMedida(r, '2026-12-21', '2026-12-28'), isNull);
    expect(resumoMedida(r.take(1).toList(), null, '2026-12-28')!.variacao, 0);
  });

  test('aderência: dentro, fora e sem registro; dias antes da meta não contam', () {
    const metas = [Meta(vigenteDesde: '2026-12-02', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60)];
    final e = estadosDieta(
      kcalPorDia: {'2026-12-01': 2000, '2026-12-02': 2100, '2026-12-03': 2500},
      metas: metas,
      de: '2026-12-01',
      ate: '2026-12-08',
    );
    expect(e.containsKey('2026-12-01'), isFalse);
    expect(e['2026-12-02'], EstadoDieta.dentro); // 5% < 10% de tolerância
    expect(e['2026-12-03'], EstadoDieta.fora);
    expect(e['2026-12-04'], EstadoDieta.semRegistro);
    expect(resumoDieta(e), (dentro: 1, registrados: 2, dias: 7));
    // Semana de 30/11: 02 a 06/12 (5 dias, 1 dentro); semana de 07/12: 2 dias.
    expect(dietaPorSemana(e), {'2026-11-30': 1 / 5, '2026-12-07': 0.0});
  });

  test('treino: soma semanal frequência por semana, séries por músculo e 1RM por sessão', () {
    const s = SerieDados(cargaKg: 100, repeticoes: 5);
    const aquec = SerieDados(cargaKg: 40, repeticoes: 10, tipo: 'aquecimento');
    final l = <SeriesNaSessao>[
      (sessaoId: 'a', dia: '2026-12-01', exercicioId: 'supino', musculos: ['peito'], series: [aquec, s, s]),
      (sessaoId: 'a', dia: '2026-12-01', exercicioId: 'remada', musculos: ['costas', 'bíceps'], series: [s]),
      (sessaoId: 'b', dia: '2026-12-03', exercicioId: 'supino', musculos: ['peito'], series: [const SerieDados(cargaKg: 110, repeticoes: 3)]),
      (sessaoId: 'c', dia: '2026-12-08', exercicioId: 'supino', musculos: ['peito'], series: [s]),
    ];
    expect(somaSemanal(l, volumeKg), {'2026-11-30': 1500 + 330, '2026-12-07': 500});
    final barra = <SeriesNaSessao>[
      (sessaoId: 'd', dia: '2026-12-09', exercicioId: 'barra', musculos: ['costas'], series: [const SerieDados(repeticoes: 8), aquec]),
    ];
    expect(somaSemanal(barra, (s) => repeticoesSemCarga(s).toDouble()), {'2026-12-07': 8});
    expect(frequenciaSemanal(l), {'2026-11-30': 2, '2026-12-07': 1});
    expect(seriesPorMusculo(l), [('peito', 4), ('costas', 1), ('bíceps', 1)]);
    final rm = umRmPorSessao(l, 'supino');
    expect(rm.map((x) => x.dia), ['2026-12-01', '2026-12-03', '2026-12-08']);
    expect(rm.first.umRm, closeTo(100 * (1 + 5 / 30), 1e-9));
    expect(rm[1].umRm, closeTo(110 * 1.1, 1e-9));
  });
}

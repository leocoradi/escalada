import 'package:escalada/dominio/treino.dart';
import 'package:flutter_test/flutter_test.dart';

SerieDados s(double? c, int r, {String tipo = 'trabalho', bool feita = true}) =>
    SerieDados(cargaKg: c, repeticoes: r, tipo: tipo, concluida: feita);

void main() {
  test('volume conta só trabalho concluído com carga; peso corporal à parte', () {
    final l = [s(60, 8), s(60, 8), s(40, 10, tipo: 'aquecimento'), s(60, 8, feita: false), s(null, 12)];
    expect(volumeKg(l), 960);
    expect(repeticoesSemCarga(l), 12);
  });

  test('Epley de 1 a 10 repetições; 1 repetição é a própria carga', () {
    expect(umRm(100, 1), 100);
    expect(umRm(60, 8), closeTo(76, 1e-9));
    expect(umRm(60, 12), isNull);
    expect(melhorUmRm([s(60, 8), s(70, 3), s(50, 15)]), closeTo(77, 1e-9));
  });

  test('recordes contra o histórico; sem histórico, nenhum', () {
    final antes = [s(60, 8), s(80, 3)];
    // 1RM de 62,5×8 (79,2) não passa o de 80×3 (88); as faixas de 5 e 8 passam.
    expect(recordes(antes, [s(62.5, 8)]), ['carga com 5+ repetições', 'carga com 8+ repetições']);
    expect(recordes(antes, [s(85, 3)]).first, '1RM estimado');
    expect(recordes(antes, [s(60, 8)]), isEmpty);
    expect(recordes(const [], [s(100, 1)]), isEmpty);
  });

  test('resumo da última vez', () {
    expect(resumoSeries([s(60, 8), s(60, 8), s(60, 8)]), '3×8 @ 60 kg');
    expect(resumoSeries([s(60, 8), s(62.5, 6)]), '60 kg×8, 62,5 kg×6');
    expect(resumoSeries([s(null, 12), s(null, 12)]), '2×12 @ peso corporal');
    expect(resumoSeries([s(60, 8, tipo: 'aquecimento')]), '');
  });

  test('ajuste de carga e validação', () {
    expect(ajustarCarga(60, 2.5), 62.5);
    expect(ajustarCarga(1, -2.5), 0);
    expect(ajustarCarga(null, 2.5), 2.5);
    expect(erroSerie(60, 101), isNotNull);
    expect(erroSerie(-1, 5), isNotNull);
    expect(erroSerie(600, 5), isNull);
    expect(cargaPedeConfirmacao(600), isTrue);
    expect(cargaPedeConfirmacao(500), isFalse);
  });

  test('cardio: formatos, total só das séries feitas e limites', () {
    expect([formatarTempo(1900), formatarTempo(3600), formatarTempo(4500), formatarTempo(20)],
        ['32 min', '1 h', '1 h 15', '0 min']);
    expect([formatarDistancia(800), formatarDistancia(5000), formatarDistancia(5230), formatarDistancia(10500)],
        ['800 m', '5 km', '5,23 km', '10,5 km']);
    const series = [
      SerieDados(duracaoS: 1200, distanciaM: 3000),
      SerieDados(duracaoS: 600),
      SerieDados(duracaoS: 900, concluida: false),
      SerieDados(duracaoS: 300, tipo: 'aquecimento'),
      SerieDados(cargaKg: 60, repeticoes: 8),
    ];
    expect(totalCardio(series), (duracaoS: 1800, distanciaM: 3000.0));
    expect(resumoCardio(series), '30 min · 3 km');
    // Com força, o resumo da última vez continua sendo o da força.
    expect(resumoSeries(series), '1×8 @ 60 kg');
    expect(resumoSeries(series.take(2)), '30 min · 3 km');
    expect(erroCardio(24 * 3600, 1000000), isNull);
    expect(erroCardio(24 * 3600 + 1, null), isNotNull);
    expect(erroCardio(null, -1), isNotNull);
  });

  test('tipo do treino no Health Connect: força, atividade do app ou outro', () {
    const forca = SerieDados(cargaKg: 60, repeticoes: 8);
    const hora = SerieDados(duracaoS: 3600);
    expect(tipoTreinoHc([('fed:Squat', forca), ('atividade:judo', hora)]), 'STRENGTH_TRAINING');
    expect(tipoTreinoHc([('atividade:judo', hora)]), 'MARTIAL_ARTS');
    expect(tipoTreinoHc([('atividade:natacao', hora), ('atividade:natacao', hora)]), 'SWIMMING_POOL');
    expect(tipoTreinoHc([('atividade:academia', hora)]), 'STRENGTH_TRAINING');
    // Duas atividades, atividade própria, chave que saiu da lista e série não feita.
    expect(tipoTreinoHc([('atividade:judo', hora), ('atividade:tenis', hora)]), 'OTHER');
    expect(tipoTreinoHc([('3f2a-uuid', hora)]), 'OTHER');
    expect(tipoTreinoHc([('atividade:sumiu', hora)]), 'OTHER');
    expect(tipoTreinoHc([('atividade:judo', const SerieDados(duracaoS: 3600, concluida: false))]), 'OTHER');
    expect([porTempo('cardio'), porTempo('atividade'), porTempo('forca'), porTempo('mobilidade')],
        [true, true, false, false]);
  });
}

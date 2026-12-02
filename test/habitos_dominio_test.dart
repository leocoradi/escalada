import 'package:escalada/dominio/habitos.dart';
import 'package:flutter_test/flutter_test.dart';

/// Hoje é quarta, 2026-12-02; 2026-11-23 e 2026-11-30 são segundas.
const hoje = '2026-12-02';

Map<String, DiaHabito> dias(Map<String, double> valores, {double? meta}) =>
    {for (final e in valores.entries) e.key: (valor: e.value, meta: meta)};

void main() {
  test('datas: segunda da semana, soma de dias e dia da semana', () {
    expect(segundaDe(hoje), '2026-11-30');
    expect(segundaDe('2026-11-30'), '2026-11-30');
    expect(segundaDe('2026-12-06'), '2026-11-30');
    expect(somarDias('2026-12-31', 1), '2027-01-01');
    expect(diaDaSemana('2026-11-29'), 7);
  });

  test('diário: falha quebra; hoje só soma quando cumpre', () {
    const h = HabitoDados(tipo: 'quantidade', meta: 2000, inicio: '2026-11-25');
    final v = dias({
      '2026-11-25': 2000, '2026-11-26': 2500, '2026-11-27': 2000, '2026-11-28': 1500, //
      '2026-11-29': 2000, '2026-11-30': 2000, '2026-12-01': 2250, '2026-12-02': 500,
    }, meta: 2000);
    expect(sequencias(h, v, hoje), (atual: 3, melhor: 3));
    expect(estadoDoDia(h, hoje, hoje, v[hoje]), EstadoDia.aberto);
    expect(estadoDoDia(h, '2026-11-24', hoje, null), EstadoDia.fora);

    v[hoje] = (valor: 2000, meta: 2000);
    expect(sequencias(h, v, hoje), (atual: 4, melhor: 4));
    expect(taxa(h, v, hoje, '2026-11-01', '2026-11-30'), (cumpridos: 5, programados: 6));
  });

  test('meta da época vale no passado; hoje vale a meta atual', () {
    const h = HabitoDados(tipo: 'quantidade', meta: 1000, inicio: '2026-12-01');
    final v = {'2026-12-01': (valor: 1500.0, meta: 2000.0), hoje: (valor: 1000.0, meta: 2000.0)};
    expect(estadoDoDia(h, '2026-12-01', hoje, v['2026-12-01']), EstadoDia.naoCumprido);
    expect(estadoDoDia(h, hoje, hoje, v[hoje]), EstadoDia.cumprido);
    expect(sequencias(h, v, hoje), (atual: 1, melhor: 1));
  });

  test('dias escolhidos: fim de semana não conta nem quebra', () {
    const h = HabitoDados(
        tipo: 'sim_nao', frequencia: 'dias_semana', diasSemana: {1, 2, 3, 4, 5}, inicio: '2026-11-23');
    final v = dias({
      for (final d in ['2026-11-23', '2026-11-24', '2026-11-25', '2026-11-26', '2026-11-27', '2026-11-30', '2026-12-01'])
        d: 1
    });
    expect(estadoDoDia(h, '2026-11-28', hoje, null), EstadoDia.naoProgramado);
    expect(sequencias(h, v, hoje), (atual: 7, melhor: 7));
  });

  test('"no máximo": dia sem registro cumpre; hoje só fecha no fim do dia', () {
    const h = HabitoDados(tipo: 'quantidade', meta: 1, direcao: 'no_maximo', inicio: '2026-11-29');
    final v = dias({'2026-11-30': 1, hoje: 1}, meta: 1);
    expect(estadoDoDia(h, hoje, hoje, v[hoje]), EstadoDia.aberto);
    expect(sequencias(h, v, hoje), (atual: 3, melhor: 3));
    v[hoje] = (valor: 2, meta: 1);
    expect(estadoDoDia(h, hoje, hoje, v[hoje]), EstadoDia.naoCumprido);
    expect(sequencias(h, v, hoje).atual, 0);
  });

  test('N vezes por semana conta semanas; semana da criação só conta se cumprir', () {
    const h = HabitoDados(tipo: 'sim_nao', frequencia: 'vezes_semana', vezesSemana: 3, inicio: '2026-11-11');
    final v = dias({
      '2026-11-11': 1, '2026-11-12': 1, '2026-11-13': 1, // semana da criação: cumprida
      '2026-11-17': 1, '2026-11-19': 1, // 2 de 3: quebra
      '2026-11-23': 1, '2026-11-25': 1, '2026-11-29': 1, // cumprida
      '2026-12-01': 1, // semana atual em aberto
    });
    expect([for (final (_, e) in estadosSemanas(h, v, hoje)) e],
        [EstadoDia.cumprido, EstadoDia.naoCumprido, EstadoDia.cumprido, EstadoDia.aberto]);
    expect(sequencias(h, v, hoje), (atual: 1, melhor: 1));
    expect(estadoDoDia(h, '2026-11-18', hoje, null), EstadoDia.naoProgramado);

    const nova = HabitoDados(tipo: 'sim_nao', frequencia: 'vezes_semana', vezesSemana: 3, inicio: '2026-11-27');
    expect([for (final (_, e) in estadosSemanas(nova, const {}, hoje)) e],
        [EstadoDia.naoProgramado, EstadoDia.aberto]);
    expect(taxa(h, v, hoje, '2026-11-01', '2026-11-30'), (cumpridos: 2, programados: 3));
  });

  test('hábito criado hoje começa em zero', () {
    const h = HabitoDados(tipo: 'sim_nao', inicio: hoje);
    expect(sequencias(h, const {}, hoje), (atual: 0, melhor: 0));
    expect(sequencias(h, dias({'2026-12-01': 1, hoje: 1}), hoje), (atual: 1, melhor: 1));
  });

  test('validação do hábito', () {
    expect(const HabitoDados(tipo: 'quantidade', inicio: hoje).erro, isNotNull);
    expect(const HabitoDados(tipo: 'duracao', meta: 420, inicio: hoje).erro, isNull);
    expect(const HabitoDados(tipo: 'sim_nao', frequencia: 'dias_semana', inicio: hoje).erro, isNotNull);
    expect(const HabitoDados(tipo: 'sim_nao', frequencia: 'vezes_semana', vezesSemana: 8, inicio: hoje).erro,
        isNotNull);
    expect(
        const HabitoDados(
                tipo: 'quantidade', meta: 1, direcao: 'no_maximo', frequencia: 'vezes_semana', vezesSemana: 2, inicio: hoje)
            .erro,
        isNotNull);
  });

  test('app e Health Connect: água soma; passos e sono valem o maior', () {
    expect(valorDoDia('agua', 500, 250), 750);
    expect(valorDoDia('passos', 3000, 8000), 8000);
    expect(valorDoDia('sono', 420, 0), 420);
    expect(valorDoDia(null, 1, 0), 1);
  });
}

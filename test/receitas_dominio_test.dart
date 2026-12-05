import 'package:escalada/dominio/nutricao.dart';
import 'package:escalada/dominio/receitas.dart';
import 'package:flutter_test/flutter_test.dart';

ReceitaDados receita(String id,
        {double kcal = 500, double p = 30, double c = 50, double g = 15, List<String> ingredientes = const [], bool porGramas = false}) =>
    ReceitaDados(
      id: id,
      nome: id,
      total: Macros(kcal: kcal, proteinaG: p, carboidratoG: c, gorduraG: g),
      pesoG: 400,
      porGramas: porGramas,
      itens: [for (final i in ingredientes) Casavel(alimentoId: 'taco:$i', texto: normalizar(i))],
    );

const alvo = Macros(kcal: 600, proteinaG: 40, carboidratoG: 60, gorduraG: 20);

void main() {
  test('preferência casa por alimento, grupo e termo sem acento', () {
    const ing = Casavel(alimentoId: 'taco:489', grupo: 'Ovos e derivados', texto: 'ovos de galinha');
    expect(casa(const Pref('alimento', 'taco:489', 'excluir'), ing), isTrue);
    expect(casa(const Pref('grupo', 'ovos e derivados', 'excluir'), ing), isTrue);
    expect(casa(const Pref('termo', 'Ovo', 'alergia'), ing), isTrue);
    expect(casa(const Pref('termo', ' ', 'alergia'), ing), isFalse);
    expect(preferenciaQueCasa(const [Pref('termo', 'ovo', 'gosto'), Pref('termo', 'galinha', 'alergia')], [ing]),
        'alergia');
  });

  test('alergia tira a receita mesmo sendo a mais aceita; contagens do filtro', () {
    final r = montarCartas(
      receitas: [receita('a', ingredientes: ['amendoim']), receita('b', ingredientes: ['leite']), receita('c')],
      prefs: const [Pref('termo', 'amendoim', 'alergia'), Pref('termo', 'leite', 'excluir')],
      historico: const {'a': HistoricoReceita(aceites: ['2026-12-01', '2026-11-20', '2026-11-10'])},
      alvo: alvo,
      hoje: '2026-12-02',
    );
    expect(r.cartas.map((c) => c.receita.id), ['c']);
    expect((r.porAlergia, r.porExclusao), (1, 1));
  });

  test('"Agora não" some por 14 dias e volta no 15º; nunca mostrar conta como recusa', () {
    List<String> ids(String hoje) => montarCartas(
          receitas: [receita('a'), receita('b')],
          prefs: const [],
          historico: const {'a': HistoricoReceita(recusas: ['2026-12-01'])},
          alvo: alvo,
          hoje: hoje,
        ).cartas.map((c) => c.receita.id).toList();
    expect(ids('2026-12-01'), ['b']);
    expect(ids('2026-12-14'), ['b']);
    expect(ids('2026-12-15'), containsAll(['a', 'b']));
    final nunca = montarCartas(
        receitas: [ReceitaDados(id: 'x', nome: 'x', total: Macros.zero, pesoG: 1, nuncaMostrar: true)],
        prefs: const [], historico: const {}, alvo: alvo, hoje: '2026-12-02');
    expect(nunca.cartas, isEmpty);
    expect(nunca.porRecusa, 1);
  });

  test('porção nunca passa o alvo de kcal, exceto "acima do alvo", que vai para o fim', () {
    // 500 kcal por porção, alvo 600: 1 porção (1,2 arredonda para baixo).
    expect(porcaoSugerida(receita('a'), 600), (quantidade: 1.0, acima: false));
    expect(porcaoSugerida(receita('a'), 750), (quantidade: 1.5, acima: false));
    expect(porcaoSugerida(receita('a'), 9000), (quantidade: 3.0, acima: false));
    expect(porcaoSugerida(receita('a'), 200), (quantidade: 0.5, acima: true));
    // Em gramas: 500 kcal em 400 g = 1,25 kcal/g; alvo 300 → 240 g.
    expect(porcaoSugerida(receita('g', porGramas: true), 300), (quantidade: 240.0, acima: false));
    expect(porcaoSugerida(receita('g', porGramas: true), 40), (quantidade: 50.0, acima: true));

    for (final alvoKcal in [150.0, 333.0, 600.0, 1234.0]) {
      final r = montarCartas(
        receitas: [receita('a'), receita('g', porGramas: true), receita('k', kcal: 2000)],
        prefs: const [],
        historico: const {},
        alvo: Macros(kcal: alvoKcal, proteinaG: 30, carboidratoG: 60, gorduraG: 20),
        hoje: '2026-12-02',
      );
      for (final c in r.cartas.where((c) => !c.acima)) {
        expect(c.valores.kcal!, lessThanOrEqualTo(alvoKcal + 1e-9), reason: '${c.receita.id} $alvoKcal');
      }
      expect(r.cartas.skipWhile((c) => !c.acima).every((c) => c.acima), isTrue);
    }
  });

  test('pontuação: aderência, gosto, aceites e variedade', () {
    expect(aderencia(alvo, alvo), 1);
    expect(aderencia(const Macros(proteinaG: 20, carboidratoG: 60, gorduraG: 20), alvo), closeTo(1 - 0.5 / 3, 1e-9));
    expect(aderencia(Macros.zero, const Macros(proteinaG: 0, carboidratoG: 0, gorduraG: 0)), 0);

    final r = montarCartas(
      receitas: [receita('a'), receita('b', ingredientes: ['banana']), receita('c')],
      prefs: const [Pref('termo', 'banana', 'gosto')],
      historico: const {'c': HistoricoReceita(aceites: ['2026-12-01'])}, // aceita ontem: −0,2 + 0,05
      alvo: alvo,
      hoje: '2026-12-02',
    );
    expect(r.cartas.map((c) => c.receita.id), ['b', 'a', 'c']);
    expect(r.cartas.first.pontos - r.cartas[1].pontos, closeTo(0.1, 1e-9));
    expect(r.cartas[1].pontos - r.cartas.last.pontos, closeTo(0.15, 1e-9));
  });

  test('alvo: restante dividido pelas refeições sem registro, contando a escolhida', () {
    const meta = Meta(vigenteDesde: '2026-01-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60);
    final resta = restanteDoDia(meta, const Macros(kcal: 2100, proteinaG: 50, carboidratoG: 100, gorduraG: 30));
    expect((resta.kcal, resta.proteinaG), (0, 100));
    expect(refeicoesRestantes({'cafe', 'almoco'}, 'jantar'), 3);
    expect(refeicoesRestantes({'cafe', 'almoco'}, 'almoco'), 4);
    expect(refeicoesRestantes(tiposRefeicao.toSet(), 'ceia'), 1);
    expect(alvoDaRefeicao(resta, 4).proteinaG, 25);
  });

  test('sugestões para fechar o dia: macro prioritário, filtros e quantidade', () {
    const meta = Meta(vigenteDesde: '2026-01-01', kcal: 2000, proteinaG: 150, carboidratoG: 200, gorduraG: 60);
    const consumido = Macros(kcal: 1500, proteinaG: 90, carboidratoG: 180, gorduraG: 50); // falta proteína
    const frango = AlimentoDados(id: 'f', nome: 'Frango grelhado', por100: Macros(kcal: 160, proteinaG: 32, carboidratoG: 0, gorduraG: 3));
    const ovo = AlimentoDados(id: 'o', nome: 'Ovo cozido', por100: Macros(kcal: 146, proteinaG: 13, carboidratoG: 1, gorduraG: 10), diasComRegistro: 20,
        porcoes: [(id: 'u', nome: 'unidade', gramas: 45), (id: 'x', nome: 'xícara', gramas: 136)]);
    const arroz = AlimentoDados(id: 'a', nome: 'Arroz', por100: Macros(kcal: 128, proteinaG: 2.5, carboidratoG: 28, gorduraG: 0.2));
    const agua = AlimentoDados(id: 'w', nome: 'Água', por100: Macros(kcal: 0, proteinaG: 0));
    final s = sugerirAlimentos(
      meta: meta,
      consumido: consumido,
      candidatos: [frango, ovo, arroz, agua],
      prefs: const [Pref('termo', 'arroz', 'excluir')],
    );
    // Frango: densidade 1,0; ovo: 0,45 + 0,5 (limite) pelos dias com registro.
    expect(s.map((x) => x.alimento.id), ['f', 'o']);
    // Frango: 60 g de proteína pedem 187,5 g; 500 kcal permitem 312 g → 180 g.
    expect(s.first.gramas, 180);
    expect(s.first.motivo, 'Completa a proteína que falta');
    expect(s.first.porcao, isNull); // sem medida caseira, fica em gramas
    // Ovo: 340 g pelas kcal, teto de 200 g; na medida caseira, 4 unidades (180 g)
    // chegam mais perto que 1,5 xícara (204 g passa do teto) ou 1 xícara.
    expect((s.last.quantidade, s.last.porcao?.nome, s.last.gramas), (4, 'unidade', 180));
    expect(s.last.valores.kcal, closeTo(146 * 1.8, 1e-9));
    expect(s.last.motivo, 'Ajuda na proteína que falta · você comeu em 20 dias dos últimos 30');
    const ovoUmDia = AlimentoDados(id: 'o', nome: 'Ovo', por100: Macros(kcal: 146, proteinaG: 13), diasComRegistro: 1);
    expect(sugerirAlimentos(meta: meta, consumido: consumido, candidatos: [ovoUmDia], prefs: const []).single.motivo,
        endsWith(' · você comeu em 1 dia dos últimos 30'));
    for (final x in s) {
      expect(x.valores.kcal!, lessThanOrEqualTo(500));
    }
    expect(sugerirAlimentos(meta: meta, consumido: const Macros(kcal: 1950), candidatos: [frango], prefs: const []),
        isEmpty);
    // Falta carboidrato: o artigo acompanha o macro.
    const semCarbo = Macros(kcal: 1500, proteinaG: 150, carboidratoG: 100, gorduraG: 60);
    expect(sugerirAlimentos(meta: meta, consumido: semCarbo, candidatos: [arroz], prefs: const []).single.motivo,
        'Ajuda no carboidrato que falta');
  });

  test('fechar o dia com muito restante: nenhuma sugestão passa do teto; "1 dia" no singular', () {
    // Caso da captura do Início: 1.097 de 2.800 kcal.
    const meta = Meta(vigenteDesde: '2026-01-01', kcal: 2800, proteinaG: 180, carboidratoG: 330, gorduraG: 85);
    const consumido = Macros(kcal: 1097, proteinaG: 50, carboidratoG: 120, gorduraG: 40);
    const brocolis = AlimentoDados(
        id: 'b', nome: 'Brócolis, cozido', por100: Macros(kcal: 25, proteinaG: 2.1, carboidratoG: 4.4, gorduraG: 0.5),
        diasComRegistro: 1);
    const ovo = AlimentoDados(id: 'o', nome: 'Ovo', por100: Macros(kcal: 146, proteinaG: 13, carboidratoG: 1, gorduraG: 10));
    const aveia = AlimentoDados(
        id: 'a', nome: 'Aveia', por100: Macros(kcal: 394, proteinaG: 14, carboidratoG: 67, gorduraG: 8.5),
        diasComRegistro: 1);
    final s = sugerirAlimentos(meta: meta, consumido: consumido, candidatos: [brocolis, ovo, aveia], prefs: const []);
    // Brócolis: 200 g trazem 4 g dos 130 g de proteína que faltam (< 10%), sai.
    expect(s.map((x) => x.alimento.id), unorderedEquals(['o', 'a']));
    for (final x in s) {
      expect(x.gramas, lessThanOrEqualTo(gramasMaximasSugestao));
      expect(x.valores.kcal!, lessThanOrEqualTo(kcalMaximaSugestao));
      expect(x.motivo, startsWith('Ajuda n'));
    }
    expect(s.firstWhere((x) => x.alimento.id == 'a').gramas, 120); // 500 kcal
    expect(s.firstWhere((x) => x.alimento.id == 'a').motivo, endsWith('você comeu em 1 dia dos últimos 30'));
  });

  test('medida caseira: de 1 a 6 em meios, a mais perto sem passar, empate com menos unidades', () {
    const fatia = (id: 'f', nome: 'fatia', gramas: 25.0), colher = (id: 'c', nome: 'colher de sopa', gramas: 12.0);
    const xicara = (id: 'x', nome: 'xícara', gramas: 192.0), metade = (id: 'm', nome: 'meia', gramas: 50.0);
    expect(medidaCaseira(100, [fatia, colher]), (fatia, 4.0)); // 8 colheres passa de 6
    expect(medidaCaseira(200, [colher, xicara]), (xicara, 1.0));
    expect(medidaCaseira(180, [xicara]), isNull); // menos de 1
    expect(medidaCaseira(100, [metade, fatia]), (metade, 2.0)); // 100 g dos dois: menos unidades
    expect(medidaCaseira(90, [metade]), (metade, 1.5));
    expect(medidaCaseira(100, const []), isNull);
  });
}

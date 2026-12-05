/// Regras do doc 08: preferências, cartas de receita por refeição e
/// sugestões de alimentos para fechar o dia. Dart puro.
library;

import 'dart:math';

import 'nutricao.dart';

/// Gosto, exclusão ou alergia. [alvo] é o id do alimento, o grupo ou o termo.
class Pref {
  const Pref(this.alvoTipo, this.alvo, this.tipo);
  final String alvoTipo; // 'alimento' | 'grupo' | 'termo'
  final String alvo;
  final String tipo; // 'gosto' | 'excluir' | 'alergia'
}

const tiposPreferencia = ['gosto', 'excluir', 'alergia'];

/// O que se compara com uma preferência: alimento, ingrediente, nome da
/// receita ou lista de alérgenos. [texto] já vem normalizado.
class Casavel {
  const Casavel({this.alimentoId, this.grupo, this.texto = ''});
  final String? alimentoId, grupo;
  final String texto;
}

/// Comparação sem acento e sem caixa (doc 08, Preferências, regra 4). Termo
/// casa por trecho: "ovo" pega "ovos"; na dúvida o item sai (filtro conservador).
bool casa(Pref p, Casavel c) {
  final alvo = normalizar(p.alvo).trim();
  if (alvo.isEmpty) return false;
  return switch (p.alvoTipo) {
    'alimento' => c.alimentoId == p.alvo,
    'grupo' => c.grupo != null && normalizar(c.grupo!) == alvo,
    _ => c.texto.contains(alvo),
  };
}

/// A preferência mais forte que casa com algum dos [itens]: alergia, depois
/// excluir, depois gosto; null se nenhuma casa.
String? preferenciaQueCasa(Iterable<Pref> prefs, Iterable<Casavel> itens) {
  String? r;
  for (final p in prefs) {
    if (!itens.any((i) => casa(p, i))) continue;
    if (p.tipo == 'alergia') return 'alergia';
    if (p.tipo == 'excluir' || r == null) r = p.tipo;
  }
  return r;
}

/// Receita como as regras precisam. [total] é a receita inteira.
class ReceitaDados {
  const ReceitaDados({
    required this.id,
    required this.nome,
    required this.total,
    required this.pesoG,
    this.porcoes = 1,
    this.porGramas = false,
    this.itens = const [],
    this.nuncaMostrar = false,
  });
  final String id, nome;
  final Macros total;
  final double pesoG, porcoes;

  /// Receita do afrodite: sem porção definida, a sugestão sai em gramas pelo
  /// peso dos ingredientes (doc 08, fonte 4).
  final bool porGramas;

  /// Ingredientes, nome e alérgenos, para as preferências.
  final List<Casavel> itens;
  final bool nuncaMostrar;

  /// kcal e macros de [quantidade] porções (ou gramas, se [porGramas]).
  Macros valores(double quantidade) {
    final f = porGramas ? quantidade / pesoG : quantidade / porcoes;
    double? m(double? v) => v == null ? null : v * f;
    return Macros(
        kcal: m(total.kcal), proteinaG: m(total.proteinaG), carboidratoG: m(total.carboidratoG), gorduraG: m(total.gorduraG));
  }
}

/// `max(meta − consumido, 0)` para kcal, P, C e G (doc 08, Alvo, regra 1).
Macros restanteDoDia(Meta meta, Macros consumido) => Macros(
      kcal: max(meta.kcal - (consumido.kcal ?? 0), 0),
      proteinaG: max(meta.proteinaG - (consumido.proteinaG ?? 0), 0),
      carboidratoG: max(meta.carboidratoG - (consumido.carboidratoG ?? 0), 0),
      gorduraG: max(meta.gorduraG - (consumido.gorduraG ?? 0), 0),
    );

/// Tipos de refeição de hoje ainda sem registro, contando o escolhido
/// (doc 08, Alvo, regra 2). Nunca menos que 1.
int refeicoesRestantes(Set<String> comRegistro, String escolhido) =>
    tiposRefeicao.where((t) => t == escolhido || !comRegistro.contains(t)).length;

Macros alvoDaRefeicao(Macros restante, int refeicoes) {
  final n = max(refeicoes, 1);
  return Macros(
    kcal: restante.kcal! / n,
    proteinaG: restante.proteinaG! / n,
    carboidratoG: restante.carboidratoG! / n,
    gorduraG: restante.gorduraG! / n,
  );
}

/// Abaixo disso a meta do dia conta como atingida (Alvo, regra 3).
const kcalMinimaRestante = 100.0;

/// Porção sugerida (doc 08): porções em passos de 0,5 (de 0,5 a 3) ou gramas
/// em múltiplos de 10 (de 50 a 600), arredondando para baixo. Se nem o
/// mínimo cabe no alvo, devolve o mínimo com [acima].
({double quantidade, bool acima}) porcaoSugerida(ReceitaDados r, double alvoKcal) {
  final (passo, minimo, maximo, kcalUnidade) = r.porGramas
      ? (10.0, 50.0, 600.0, (r.total.kcal ?? 0) / r.pesoG)
      : (0.5, 0.5, 3.0, (r.total.kcal ?? 0) / r.porcoes);
  if (kcalUnidade <= 0) return (quantidade: maximo, acima: false);
  // O epsilon evita que 1,5 vire 1,0 por erro de ponto flutuante.
  final q = ((alvoKcal / kcalUnidade) / passo + 1e-9).floor() * passo;
  if (q < minimo) return (quantidade: minimo, acima: true);
  return (quantidade: min(q, maximo), acima: false);
}

/// `1 − média(|valor − alvo| ÷ alvo)` em P, C e G, de 0 a 1; macro com alvo
/// 0 fica fora da média (doc 08, Pontuação).
double aderencia(Macros valor, Macros alvo) {
  final d = <double>[
    for (final (v, a) in [
      (valor.proteinaG, alvo.proteinaG),
      (valor.carboidratoG, alvo.carboidratoG),
      (valor.gorduraG, alvo.gorduraG),
    ])
      if (a != null && a > 0) ((v ?? 0) - a).abs() / a,
  ];
  if (d.isEmpty) return 0;
  return (1 - d.reduce((x, y) => x + y) / d.length).clamp(0, 1).toDouble();
}

/// Datas AAAA-MM-DD; dias de [de] até [ate].
int diasEntre(String de, String ate) =>
    DateTime.parse('${ate}T00:00:00Z').difference(DateTime.parse('${de}T00:00:00Z')).inDays;

/// "Agora não" esconde por 14 dias: some no dia da recusa e volta no 15º.
const diasRecusa = 14;

/// Ações passadas de uma receita, para filtro e pontuação.
class HistoricoReceita {
  const HistoricoReceita({this.recusas = const [], this.aceites = const [], this.ultimaAcao});

  /// Datas de "Agora não" para o tipo de refeição da tela.
  final List<String> recusas;

  /// Datas de "Quero", em qualquer tipo de refeição.
  final List<String> aceites;
  final DateTime? ultimaAcao;
}

class Carta {
  const Carta({
    required this.receita,
    required this.quantidade,
    required this.acima,
    required this.valores,
    required this.pontos,
    required this.motivo,
  });
  final ReceitaDados receita;
  final double quantidade;
  final bool acima;
  final Macros valores;
  final double pontos;
  final String motivo;
}

class ResultadoCartas {
  const ResultadoCartas(this.cartas, {this.porExclusao = 0, this.porAlergia = 0, this.porRecusa = 0});
  final List<Carta> cartas;
  final int porExclusao, porAlergia, porRecusa;
}

/// Cartas de um tipo de refeição na ordem do doc 08. [receitas] já vem
/// filtrada pelo tipo. [gostosImplicitos]: alimentos de receitas aceitas nos
/// últimos 60 dias (Preferências, regra 6), que pontuam como gosto.
ResultadoCartas montarCartas({
  required List<ReceitaDados> receitas,
  required List<Pref> prefs,
  required Map<String, HistoricoReceita> historico,
  required Macros alvo,
  required String hoje,
  Set<String> gostosImplicitos = const {},
}) {
  var exclusao = 0, alergia = 0, recusa = 0;
  final bloqueios = prefs.where((p) => p.tipo != 'gosto').toList();
  final gostos = prefs.where((p) => p.tipo == 'gosto').toList();
  final cartas = <Carta>[];
  for (final r in receitas) {
    final h = historico[r.id] ?? const HistoricoReceita();
    switch (preferenciaQueCasa(bloqueios, r.itens)) {
      case 'alergia':
        alergia++;
        continue;
      case 'excluir':
        exclusao++;
        continue;
    }
    if (r.nuncaMostrar || h.recusas.any((d) => diasEntre(d, hoje) < diasRecusa)) {
      recusa++;
      continue;
    }
    // Ingrediente sem kcal: dado incompleto, fica fora das cartas (Candidatas, regra 5).
    if (r.total.kcal == null) continue;

    final p = porcaoSugerida(r, alvo.kcal ?? 0);
    final valores = r.valores(p.quantidade);
    final nGostos = r.itens
        .where((i) => gostos.any((g) => casa(g, i)) || (i.alimentoId != null && gostosImplicitos.contains(i.alimentoId)))
        .length;
    final aceites60 = h.aceites.where((d) => diasEntre(d, hoje) < 60).length;
    final recente = h.aceites.any((d) => diasEntre(d, hoje) < 3);
    final ad = aderencia(valores, alvo);
    final pontos = ad + min(0.1 * nGostos, 0.3) + min(0.05 * aceites60, 0.25) - (recente ? 0.2 : 0);
    cartas.add(Carta(
      receita: r,
      quantidade: p.quantidade,
      acima: p.acima,
      valores: valores,
      pontos: pontos,
      motivo: [
        if (p.acima) 'a menor porção passa do alvo da refeição'
        else if (ad >= 0.8) 'perto do alvo de macros da refeição'
        else 'encaixe com o que falta hoje',
        if (nGostos > 0) 'tem ingrediente de que você gosta',
        if (aceites60 > 0) 'escolhida $aceites60× nos últimos 60 dias',
      ].join('; '),
    ));
  }
  cartas.sort((a, b) {
    if (a.acima != b.acima) return a.acima ? 1 : -1;
    final c = b.pontos.compareTo(a.pontos);
    if (c != 0) return c;
    // Empate: a que teve ação há mais tempo (ou nunca) primeiro.
    final ua = historico[a.receita.id]?.ultimaAcao, ub = historico[b.receita.id]?.ultimaAcao;
    if (ua != ub) {
      if (ua == null) return -1;
      if (ub == null) return 1;
      return ua.compareTo(ub);
    }
    return a.receita.nome.compareTo(b.receita.nome);
  });
  return ResultadoCartas(cartas, porExclusao: exclusao, porAlergia: alergia, porRecusa: recusa);
}

/// Alimento candidato a fechar o dia.
class AlimentoDados {
  const AlimentoDados({
    required this.id,
    required this.nome,
    required this.por100,
    this.nomeCurto,
    this.grupo,
    this.favorito = false,
    this.diasComRegistro = 0,
    this.porcoes = const [],
  });
  /// [nome] é o da TACO, que as preferências comparam; a tela mostra [exibicao].
  final String id, nome;
  final String? nomeCurto, grupo;
  String get exibicao => nomeCurto ?? nome;
  final Macros por100;
  final bool favorito;

  /// Dias com registro nos últimos 30.
  final int diasComRegistro;

  /// Medidas caseiras do alimento, para a sugestão sair em "4 unidades".
  final List<PorcaoDados> porcoes;

  Casavel get casavel => Casavel(alimentoId: id, grupo: grupo, texto: normalizar('$nome ${grupo ?? ''}'));
}

typedef PorcaoDados = ({String id, String nome, double gramas});

class SugestaoAlimento {
  const SugestaoAlimento(this.alimento, this.gramas, this.valores, this.motivo, this.pontos,
      {this.porcao, this.quantidade});
  final AlimentoDados alimento;
  final double gramas;

  /// Com medida caseira: [quantidade] de [porcao] dão [gramas].
  final PorcaoDados? porcao;
  final double? quantidade;
  final Macros valores;
  final String motivo;
  final double pontos;
}

/// Teto de uma sugestão para fechar o dia (doc 08, regra 5). Sem ele, quando
/// falta muito da meta, um único alimento "fecharia" tudo (ex.: 6,8 kg de
/// brócolis ou 300 g de aveia com 1.182 kcal).
// shortcut: 200 g e 500 kcal para qualquer alimento, sem fonte; trocar pela
// porção cadastrada ou por porção típica do grupo se não servir no uso.
const gramasMaximasSugestao = 200.0, kcalMaximaSugestao = 500.0;

/// Medida caseira que expressa até [gramas]: de 1 a 6, em meios, a que chega
/// mais perto sem passar (empate: menos unidades). Null se nenhuma serve; aí a
/// sugestão fica em gramas.
(PorcaoDados, double)? medidaCaseira(double gramas, List<PorcaoDados> porcoes) {
  (PorcaoDados, double)? melhor;
  for (final p in porcoes) {
    if (p.gramas <= 0) continue;
    final n = (gramas / p.gramas * 2 + 1e-9).floor() / 2;
    if (n < 1 || n > 6) continue;
    final (mp, mn) = melhor ?? (p, 0.0);
    final g = n * p.gramas, mg = mn * mp.gramas;
    if (melhor == null || g > mg + 1e-9 || ((g - mg).abs() <= 1e-9 && n < mn)) melhor = (p, n);
  }
  return melhor;
}

/// Até 5 alimentos para fechar o dia (doc 08, "Sugestões de alimentos"), na
/// medida caseira quando houver uma que sirva.
List<SugestaoAlimento> sugerirAlimentos({
  required Meta meta,
  required Macros consumido,
  required List<AlimentoDados> candidatos,
  required List<Pref> prefs,
}) {
  final resta = restanteDoDia(meta, consumido);
  if (resta.kcal! <= kcalMinimaRestante) return const [];
  final macros = [
    ('a proteína', resta.proteinaG! / max(meta.proteinaG, 1e-9), (Macros m) => m.proteinaG),
    ('o carboidrato', resta.carboidratoG! / max(meta.carboidratoG, 1e-9), (Macros m) => m.carboidratoG),
    ('a gordura', resta.gorduraG! / max(meta.gorduraG, 1e-9), (Macros m) => m.gorduraG),
  ]..sort((a, b) => b.$2.compareTo(a.$2));
  final (nomeMacro, _, macro) = macros.first;
  final restaMacro = macro(resta)!;
  if (restaMacro <= 0) return const [];

  final bloqueios = prefs.where((p) => p.tipo != 'gosto').toList();
  final gostos = prefs.where((p) => p.tipo == 'gosto').toList();
  final parciais = <(AlimentoDados, double, double, bool, double paraOMacro)>[];
  for (final a in candidatos) {
    final kcal = a.por100.kcal, m = macro(a.por100);
    if (kcal == null || kcal <= 0 || m == null || m <= 0) continue;
    if (preferenciaQueCasa(bloqueios, [a.casavel]) != null) continue;
    final paraOMacro = restaMacro / m * 100;
    final teto = min(min(resta.kcal!, kcalMaximaSugestao) / kcal * 100, gramasMaximasSugestao);
    final g = (min(paraOMacro, teto) / 10 + 1e-9).floor() * 10.0;
    // Abaixo de 20 g, ou que traz menos de 10% do macro que falta, não ajuda.
    if (g < 20 || g * m / 100 < 0.1 * restaMacro) continue;
    parciais.add((a, g, m / kcal, gostos.any((p) => casa(p, a.casavel)), paraOMacro));
  }
  if (parciais.isEmpty) return const [];
  final maiorDensidade = parciais.map((p) => p.$3).reduce(max);
  final r = <SugestaoAlimento>[];
  for (final (a, g, densidade, gosto, paraOMacro) in parciais) {
    final medida = medidaCaseira(g, a.porcoes);
    final gramas = medida == null ? g : medida.$2 * medida.$1.gramas;
    r.add(SugestaoAlimento(
      a,
      gramas,
      a.por100.paraQuantidade(gramas),
      [
        // Arredondar para 10 g ou para a medida pode deixar até 5% de fora.
        // "a proteína" vira "na proteína"; "o carboidrato", "no carboidrato".
        gramas >= 0.95 * paraOMacro ? 'Completa $nomeMacro que falta' : 'Ajuda n$nomeMacro que falta',
        if (a.favorito) 'seu favorito',
        if (gosto) 'você gosta',
        if (a.diasComRegistro > 0)
          'você comeu em ${a.diasComRegistro} ${a.diasComRegistro == 1 ? 'dia' : 'dias'} dos últimos 30',
      ].join(' · '),
      densidade / maiorDensidade + (gosto ? 0.1 : 0) + min(0.05 * a.diasComRegistro, 0.5),
      porcao: medida?.$1,
      quantidade: medida?.$2,
    ));
  }
  r.sort((a, b) => b.pontos.compareTo(a.pontos));
  return r.take(5).toList();
}

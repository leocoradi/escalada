/// Cálculo da meta diária a partir dos dados do corpo (doc 07, "Cálculo da
/// meta"). Dart puro. Cada número tem a fonte no doc 07; o resultado é uma
/// sugestão que o usuário pode editar antes de salvar.
library;

import 'nutricao.dart';

enum Sexo { masculino, feminino }

/// Estilo de vida da tabela 5.3 da FAO/WHO/UNU (2004). O fator é o meio de
/// cada faixa de PAL.
enum Atividade {
  sedentaria(1.55, 'Sedentária ou leve', 'Trabalho sentado, pouco deslocamento a pé (PAL 1,40 a 1,69)'),
  ativa(1.85, 'Ativa', 'Treino ou trabalho em pé na maior parte dos dias (PAL 1,70 a 1,99)'),
  vigorosa(2.20, 'Vigorosa', 'Trabalho braçal ou treino intenso diário (PAL 2,00 a 2,40)');

  const Atividade(this.pal, this.nome, this.descricao);
  final double pal;
  final String nome, descricao;
}

enum Objetivo {
  perder('Perder gordura'),
  manter('Manter o peso'),
  ganhar('Ganhar massa');

  const Objetivo(this.nome);
  final String nome;
}

/// Dados pedidos ao usuário, além do peso (que vem das medidas).
class Perfil {
  const Perfil({
    required this.sexo,
    required this.nascimento,
    required this.alturaCm,
    required this.atividade,
    required this.objetivo,
    this.gorduraPct,
    this.ritmoPctSemana = 0.5,
  });

  final Sexo sexo;
  final String nascimento; // AAAA-MM-DD
  final double alturaCm;
  final Atividade atividade;
  final Objetivo objetivo;
  final double? gorduraPct;

  /// Só ao perder: % do peso por semana, de 0,5 a 1 (Helms 2014).
  final double ritmoPctSemana;

  static const faixaRitmo = (min: 0.5, max: 1.0);

  /// Mensagem de erro, ou null se o perfil pode ser usado.
  String? erro(DateTime hoje) {
    final i = idade(hoje);
    if (i == null) return 'Data de nascimento inválida.';
    if (i < 18) return 'As fórmulas usadas valem para adultos (18 anos ou mais).';
    if (i > 100) return 'Confira a data de nascimento.';
    if (alturaCm.isNaN || alturaCm < 120 || alturaCm > 230) return 'Altura entre 120 e 230 cm.';
    final g = gorduraPct;
    if (g != null && (g.isNaN || g < 3 || g > 60)) return '% de gordura entre 3 e 60.';
    if (objetivo == Objetivo.perder &&
        (ritmoPctSemana < faixaRitmo.min || ritmoPctSemana > faixaRitmo.max)) {
      return 'Ritmo entre 0,5 e 1% do peso por semana.';
    }
    return null;
  }

  /// Anos completos em [hoje]; null se a data não for AAAA-MM-DD válida.
  int? idade(DateTime hoje) {
    final n = DateTime.tryParse(nascimento);
    if (n == null || n.isAfter(hoje)) return null;
    var anos = hoje.year - n.year;
    if (hoje.month < n.month || (hoje.month == n.month && hoje.day < n.day)) anos--;
    return anos;
  }

  Map<String, Object?> toJson() => {
        'sexo': sexo.name,
        'nascimento': nascimento,
        'altura_cm': alturaCm,
        'atividade': atividade.name,
        'objetivo': objetivo.name,
        'gordura_pct': gorduraPct,
        'ritmo_pct_semana': ritmoPctSemana,
      };

  static Perfil fromJson(Map<String, Object?> j) => Perfil(
        sexo: Sexo.values.byName(j['sexo'] as String),
        nascimento: j['nascimento'] as String,
        alturaCm: (j['altura_cm'] as num).toDouble(),
        atividade: Atividade.values.byName(j['atividade'] as String),
        objetivo: Objetivo.values.byName(j['objetivo'] as String),
        gorduraPct: (j['gordura_pct'] as num?)?.toDouble(),
        ritmoPctSemana: (j['ritmo_pct_semana'] as num?)?.toDouble() ?? 0.5,
      );
}

/// Resultado com cada etapa, para a tela mostrar de onde veio o número.
class CalculoMeta {
  const CalculoMeta({
    required this.formulaBasal,
    required this.basal,
    required this.gastoTotal,
    required this.ajuste,
    required this.meta,
    required this.avisos,
  });
  final String formulaBasal;
  final double basal, gastoTotal, ajuste;
  final Meta meta;
  final List<String> avisos;
}

/// kcal por kg de peso perdido (3.500 kcal por libra). Hall (2008) mostra que
/// a regra serve para quem tem mais gordura e superestima o déficit para quem
/// tem pouca; a meta é ponto de partida, ajustado pelo peso real.
const kcalPorKg = 7700.0;

/// Superávit ao ganhar massa: piso da faixa de 10 a 20% (Iraki et al. 2019),
/// que mira ganhar 0,25 a 0,5% do peso por semana.
const superavitGanho = 0.10;

/// Fração da kcal que vai para gordura: dentro da AMDR (20 a 35%) e da faixa
/// de Helms 2014 (15 a 30%).
const fracaoGordura = 0.25;

CalculoMeta calcularMeta(Perfil p, double pesoKg, DateTime hoje) {
  final erro = p.erro(hoje) ??
      (pesoKg.isNaN || pesoKg < 30 || pesoKg > 300 ? 'Peso entre 30 e 300 kg.' : null);
  if (erro != null) throw ArgumentError(erro);
  final idade = p.idade(hoje)!;
  final avisos = <String>[];

  // Gasto basal: com % de gordura, Cunningham (1980) pela massa magra; sem,
  // Mifflin-St Jeor (1990).
  final g = p.gorduraPct;
  final massaMagra = g == null ? null : pesoKg * (1 - g / 100);
  final double basal;
  final String formula;
  if (massaMagra != null) {
    basal = 500 + 22 * massaMagra;
    formula = 'Cunningham (massa magra)';
  } else {
    basal = 10 * pesoKg + 6.25 * p.alturaCm - 5 * idade + (p.sexo == Sexo.masculino ? 5 : -161);
    formula = 'Mifflin-St Jeor';
    if (idade > 78) avisos.add('A fórmula foi feita com adultos de 19 a 78 anos.');
  }

  final gastoTotal = basal * p.atividade.pal;
  final ajuste = switch (p.objetivo) {
    Objetivo.perder => -p.ritmoPctSemana / 100 * pesoKg * kcalPorKg / 7,
    Objetivo.manter => 0.0,
    Objetivo.ganhar => superavitGanho * gastoTotal,
  };
  final kcal = _arredondar(gastoTotal + ajuste, 10);
  if (kcal < basal) {
    avisos.add('A meta fica abaixo do gasto basal estimado. Considere um ritmo menor.');
  }

  // Proteína: 1,6 g/kg ao manter ou ganhar (Morton 2018: sem ganho de massa
  // magra acima de 1,62 g/kg/dia); 2,0 g/kg ao perder,
  // topo da faixa de 1,4 a 2,0 da ISSN (2017); com % de gordura, 2,3 g/kg de
  // massa magra, piso da faixa de Helms (2014) em déficit.
  final proteina = switch (p.objetivo) {
    Objetivo.perder => massaMagra != null ? 2.3 * massaMagra : 2.0 * pesoKg,
    _ => 1.6 * pesoKg,
  };
  final imc = pesoKg / ((p.alturaCm / 100) * (p.alturaCm / 100));
  if (massaMagra == null && imc >= 30) {
    avisos.add('Com IMC de ${imc.toStringAsFixed(0)}, a proteína por kg de peso total fica alta. '
        'Informe o % de gordura para calcular pela massa magra.');
  }
  final gordura = kcal * fracaoGordura / 9;
  var carboidrato = (kcal - 4 * proteina - 9 * gordura) / 4;
  if (carboidrato < 0) {
    carboidrato = 0;
    avisos.add('Proteína e gordura já somam a meta de calorias; o carboidrato ficou em zero.');
  }

  return CalculoMeta(
    formulaBasal: formula,
    basal: basal,
    gastoTotal: gastoTotal,
    ajuste: ajuste,
    meta: Meta(
      vigenteDesde: _data(hoje),
      kcal: kcal,
      proteinaG: _arredondar(proteina, 1),
      carboidratoG: _arredondar(carboidrato, 1),
      gorduraG: _arredondar(gordura, 1),
    ),
    avisos: avisos,
  );
}

double _arredondar(double v, int passo) => ((v / passo) + 0.5).floorToDouble() * passo;

String _data(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Regras dos hábitos (doc 13): cumprimento do dia, sequência e taxa.
/// Datas no formato AAAA-MM-DD; contas de dias em UTC, sem horário de verão.
library;

const tiposHabito = ['quantidade', 'duracao', 'sim_nao'];

/// O que a regra precisa de um hábito, sem depender do banco.
class HabitoDados {
  const HabitoDados({
    required this.tipo,
    required this.inicio,
    this.meta,
    this.direcao = 'no_minimo',
    this.frequencia = 'diaria',
    this.diasSemana = const {},
    this.vezesSemana,
  });

  final String tipo, direcao, frequencia;

  /// Dia da criação: dias anteriores não contam.
  final String inicio;
  final double? meta;

  /// 1 = segunda ... 7 = domingo.
  final Set<int> diasSemana;
  final int? vezesSemana;

  bool get semanal => frequencia == 'vezes_semana';
  bool get noMaximo => tipo != 'sim_nao' && direcao == 'no_maximo';

  /// Mensagem de erro, ou null se o hábito pode ser salvo.
  String? get erro {
    if (!tiposHabito.contains(tipo)) return 'Tipo de hábito inválido.';
    if (tipo != 'sim_nao' && (meta == null || meta! <= 0)) return 'Informe uma meta maior que zero.';
    if (frequencia == 'dias_semana' && (diasSemana.isEmpty || diasSemana.any((d) => d < 1 || d > 7))) {
      return 'Escolha ao menos um dia da semana.';
    }
    if (semanal) {
      if (vezesSemana == null || vezesSemana! < 1 || vezesSemana! > 7) return 'Vezes por semana: de 1 a 7.';
      if (noMaximo) return '"No máximo" só vale com frequência por dia.';
    }
    if (!['diaria', 'dias_semana', 'vezes_semana'].contains(frequencia)) return 'Frequência inválida.';
    return null;
  }

  bool programado(String dia) => frequencia != 'dias_semana' || diasSemana.contains(_data(dia).weekday);
}

/// Soma dos registros de um dia e a meta guardada no último deles.
typedef DiaHabito = ({double valor, double? meta});

/// Valor do dia com registros do app e do Health Connect (doc 13, regras 3
/// e 4). Água de outro app é outra bebida e soma; passos e sono do Health
/// Connect medem o mesmo dia que o valor digitado, então vale o maior.
double valorDoDia(String? modelo, double usuario, double healthConnect) =>
    modelo == 'agua' ? usuario + healthConnect : (usuario > healthConnect ? usuario : healthConnect);

/// Cumprimento do dia (doc 13, "Cumprimento do dia", regra 2). Sim/não:
/// valor 1 marca o dia.
bool cumpriuDia(HabitoDados h, double valor, double? meta) {
  if (h.tipo == 'sim_nao' || meta == null) return valor >= 1;
  return h.noMaximo ? valor <= meta + 1e-9 : valor >= meta - 1e-9;
}

enum EstadoDia {
  cumprido,
  naoCumprido,

  /// Não conta e não quebra: dia fora dos dias escolhidos, ou dia sem
  /// registro de hábito "N vezes por semana".
  naoProgramado,

  /// Hoje, ainda sem resultado final.
  aberto,

  /// Antes da criação ou depois de hoje.
  fora,
}

/// Meta que vale no dia: hoje, a atual (editar vale a partir do dia da
/// edição); antes, a guardada no registro do dia.
double? metaNoDia(HabitoDados h, String dia, String hoje, DiaHabito? d) =>
    dia == hoje ? h.meta : (d?.meta ?? h.meta);

EstadoDia estadoDoDia(HabitoDados h, String dia, String hoje, DiaHabito? d) {
  if (dia.compareTo(h.inicio) < 0 || dia.compareTo(hoje) > 0) return EstadoDia.fora;
  if (!h.programado(dia)) return EstadoDia.naoProgramado;
  final cumpriu = cumpriuDia(h, d?.valor ?? 0, metaNoDia(h, dia, hoje, d));
  if (dia == hoje) {
    // "No máximo" só fecha quando o dia termina; passar do limite já não cumpre.
    if (h.noMaximo) return cumpriu ? EstadoDia.aberto : EstadoDia.naoCumprido;
    return cumpriu ? EstadoDia.cumprido : EstadoDia.aberto;
  }
  if (cumpriu) return EstadoDia.cumprido;
  return h.semanal ? EstadoDia.naoProgramado : EstadoDia.naoCumprido;
}

/// Estado de cada semana (segunda a domingo) de um hábito "N vezes por
/// semana", da semana da criação até a de hoje. A semana corrente fica
/// aberta enquanto não cumpre; a da criação, se não cumprir, não conta.
List<(String segunda, EstadoDia)> estadosSemanas(HabitoDados h, Map<String, DiaHabito> dias, String hoje) {
  final r = <(String, EstadoDia)>[];
  final primeira = segundaDe(h.inicio), atual = segundaDe(hoje);
  for (var s = primeira; s.compareTo(atual) <= 0; s = somarDias(s, 7)) {
    var feitos = 0;
    for (var i = 0; i < 7; i++) {
      final dia = somarDias(s, i);
      if (estadoDoDia(h, dia, hoje, dias[dia]) == EstadoDia.cumprido) feitos++;
    }
    final estado = feitos >= (h.vezesSemana ?? 1)
        ? EstadoDia.cumprido
        : s == atual
            ? EstadoDia.aberto
            : s == primeira
                ? EstadoDia.naoProgramado
                : EstadoDia.naoCumprido;
    r.add((s, estado));
  }
  return r;
}

/// Sequência atual e melhor (doc 13, "Sequência"), em dias ou, no hábito
/// "N vezes por semana", em semanas.
({int atual, int melhor}) sequencias(HabitoDados h, Map<String, DiaHabito> dias, String hoje) {
  final estados = h.semanal
      ? [for (final (_, e) in estadosSemanas(h, dias, hoje)) e]
      : [
          if (h.inicio.compareTo(hoje) <= 0)
            for (var d = h.inicio; d.compareTo(hoje) <= 0; d = somarDias(d, 1)) estadoDoDia(h, d, hoje, dias[d])
        ];
  var atual = 0, melhor = 0;
  for (final e in estados) {
    if (e == EstadoDia.cumprido) {
      atual++;
      if (atual > melhor) melhor = atual;
    } else if (e == EstadoDia.naoCumprido) {
      atual = 0;
    }
  }
  return (atual: atual, melhor: melhor);
}

/// Taxa de cumprimento de [de] a [ate]: dias (ou semanas) cumpridos ÷
/// programados. Dia ou semana em aberto fica fora da conta.
({int cumpridos, int programados}) taxa(
    HabitoDados h, Map<String, DiaHabito> dias, String hoje, String de, String ate) {
  final estados = h.semanal
      ? [
          for (final (s, e) in estadosSemanas(h, dias, hoje))
            if (s.compareTo(segundaDe(de)) >= 0 && s.compareTo(ate) <= 0) e
        ]
      : [for (var d = de; d.compareTo(ate) <= 0; d = somarDias(d, 1)) estadoDoDia(h, d, hoje, dias[d])];
  final cumpridos = estados.where((e) => e == EstadoDia.cumprido).length;
  return (cumpridos: cumpridos, programados: cumpridos + estados.where((e) => e == EstadoDia.naoCumprido).length);
}

DateTime _data(String dia) => DateTime.parse('${dia}T00:00:00Z');

String _texto(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String somarDias(String dia, int n) => _texto(_data(dia).add(Duration(days: n)));

String segundaDe(String dia) => somarDias(dia, 1 - _data(dia).weekday);

/// 1 = segunda ... 7 = domingo.
int diaDaSemana(String dia) => _data(dia).weekday;

/// Modelos prontos (doc 13): só preenchem tipo, unidade, fonte e ícone; a
/// meta fica em branco para o usuário informar.
const modelosHabito = <({String modelo, String nome, String tipo, String? unidade, String fonte, String frequencia})>[
  (modelo: 'agua', nome: 'Água', tipo: 'quantidade', unidade: 'ml', fonte: 'manual', frequencia: 'diaria'),
  (modelo: 'sono', nome: 'Sono', tipo: 'duracao', unidade: null, fonte: 'health_connect', frequencia: 'diaria'),
  (modelo: 'passos', nome: 'Passos', tipo: 'quantidade', unidade: 'passos', fonte: 'health_connect', frequencia: 'diaria'),
  (modelo: 'dieta_registrada', nome: 'Dieta registrada', tipo: 'sim_nao', unidade: null, fonte: 'automatico', frequencia: 'diaria'),
  (modelo: 'dentro_meta', nome: 'Dentro da meta de calorias', tipo: 'sim_nao', unidade: null, fonte: 'automatico', frequencia: 'diaria'),
  (modelo: 'treino', nome: 'Treino', tipo: 'sim_nao', unidade: null, fonte: 'automatico', frequencia: 'vezes_semana'),
];

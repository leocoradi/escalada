import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'comum.dart';
import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/habitos.dart';
import '../dados/medidas.dart';
import '../dados/metas.dart';
import '../dados/progresso.dart';
import '../dominio/habitos.dart';
import '../dominio/nutricao.dart';
import '../dominio/progresso.dart';
import '../dominio/treino.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'habitos_tela.dart';
import 'medidas_tela.dart';
import '../tema.dart';

typedef _Dados = ({
  List<RegistroPeso> pesos,
  List<Medida> medidas,
  Map<String, double> kcal,
  List<Meta> metas,
  List<SeriesNaSessao> series,
  Map<String, String> nomes,
});

/// Gráficos da aba Progresso (doc 09, "Gráficos"): período, peso, dieta,
/// treino e hábitos. Cada gráfico tem resumo em texto e tabela.
class GraficosProgresso extends StatefulWidget {
  const GraficosProgresso({super.key, required this.db});
  final Banco db;

  @override
  State<GraficosProgresso> createState() => _GraficosProgressoState();
}

class _GraficosProgressoState extends State<GraficosProgresso> {
  final hoje = dataLocal(DateTime.now());
  late final _repo = RepositorioProgresso(widget.db);
  late final _dados = _repo.mudancas().asyncMap((_) => _carregar());
  late final _habitos = RepositorioHabitos(widget.db).observar(hoje);
  var _periodo = Periodo.semanas4;
  String? _exercicio;

  Future<_Dados> _carregar() async {
    final t = await _repo.treinos();
    return (
      pesos: await _repo.pesos(),
      medidas: await _repo.medidas(),
      kcal: await Diario(widget.db).kcalPorDia(),
      metas: await RepositorioMetas(widget.db).observar().first,
      series: t.series,
      nomes: t.nomes,
    );
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: _dados,
        builder: (context, snap) {
          final d = snap.data;
          final falha = snap.hasError ? FalhaAoLer(erro: snap.error!) : null;
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SegmentedButton<Periodo>(
              segments: [for (final p in Periodo.values) ButtonSegment(value: p, label: Text(p.rotulo))],
              selected: {_periodo},
              showSelectedIcon: false,
              onSelectionChanged: (s) => setState(() => _periodo = s.first),
            ),
            ?falha,
            if (d != null) ...[
              const SizedBox(height: Espaco.x3),
              _peso(context, d),
              const SizedBox(height: Espaco.x3),
              _medidas(context, d),
              const SizedBox(height: Espaco.x3),
              _dieta(context, d),
              ..._treino(context, d),
            ],
            StreamBuilder(stream: _habitos, builder: (context, h) => _listaHabitos(context, h.data ?? const [])),
          ]);
        },
      );

  Widget _peso(BuildContext context, _Dados d) {
    final cores = Theme.of(context).colorScheme;
    final pontos = pesosDiarios(d.pesos);
    // Tendência e variação usam o histórico todo; o período só recorta a exibição.
    final tend = tendencia([for (final p in pontos) p.kg]);
    final de = _periodo.inicio(hoje);
    final idx = [for (var i = 0; i < pontos.length; i++) if (noPeriodo(pontos[i].dia, de, hoje)) i];
    if (idx.isEmpty) {
      return const CartaoGrafico(titulo: 'Peso', resumo: 'Nenhum peso registrado no período.');
    }
    final ultimo = pontos[idx.last];
    final v7 = variacao(pontos, tend, hoje, 7), v28 = variacao(pontos, tend, hoje, 28);
    final resumo = [
      'Último: ${decimal(ultimo.kg)} kg em ${_dia(ultimo.dia)}.',
      if (v7 == null && v28 == null)
        'A tendência aparece a partir do 3º registro, com uma semana de histórico.'
      else
        'Tendência: ${[if (v7 != null) '${sinalDecimal(v7)} kg em 7 dias', if (v28 != null) '${sinalDecimal(v28)} kg em 28 dias'].join(', ')}.',
    ].join(' ');
    final kgs = [for (final i in idx) pontos[i].kg];
    final ponto = FlDotCirclePainter(radius: 3.5, color: cores.onSurface, strokeWidth: 0);
    final importado = FlDotSquarePainter(size: 7, color: cores.onSurface, strokeWidth: 0);
    final importou = idx.any((i) => pontos[i].importado);
    return CartaoGrafico(
      titulo: 'Peso',
      resumo: resumo,
      grafico: LineChart(
        duration: _duracao(context),
        LineChartData(
          minY: (kgs.reduce(math.min) - 1).floorToDouble(),
          maxY: (kgs.reduce(math.max) + 1).ceilToDouble(),
          minX: _eixoX(pontos[idx.first].dia, ultimo.dia).minX,
          maxX: _eixoX(pontos[idx.first].dia, ultimo.dia).maxX,
          lineTouchData: const LineTouchData(enabled: false),
          gridData: _grade(context),
          borderData: FlBorderData(show: false),
          titlesData: _titulos(context, unidade: 'kg', rotuloX: (v) => _dia(_diaDoNumero(v)), intervaloX: _intervalo(pontos[idx.first].dia, ultimo.dia)),
          lineBarsData: [
            LineChartBarData(
              spots: [for (final i in idx) FlSpot(_numero(pontos[i].dia), pontos[i].kg)],
              barWidth: 0,
              color: const Color(0x00000000),
              dotData: FlDotData(getDotPainter: (s, _, _, i) => pontos[idx[i]].importado ? importado : ponto),
            ),
            LineChartBarData(
              spots: [for (final i in idx) if (tend[i] != null) FlSpot(_numero(pontos[i].dia), tend[i]!)],
              barWidth: 2.5,
              color: cores.primary,
              dotData: const FlDotData(show: false),
            ),
          ],
        ),
      ),
      legenda: [
        (TablerIcons.circle_filled, 'registro do app'),
        if (importou) (TablerIcons.square_filled, 'do Health Connect'),
        (TablerIcons.minus, 'tendência (média de 7 registros)'),
      ],
      colunas: const ['Dia', 'Peso (kg)', 'Tendência (kg)', 'Origem'],
      linhas: [
        for (final i in idx.reversed)
          [_dia(pontos[i].dia), decimal(pontos[i].kg), tend[i] == null ? '—' : decimal(tend[i]!), pontos[i].importado ? 'Health Connect' : 'app'],
      ],
    );
  }

  /// Medidas além do peso (doc 09): último valor e variação no período; o
  /// toque abre o gráfico da medida.
  Widget _medidas(BuildContext context, _Dados d) {
    final de = _periodo.inicio(hoje);
    final porTipo = <String, List<({String dia, double valor})>>{};
    for (final m in d.medidas) {
      porTipo.putIfAbsent(m.tipo, () => []).add((dia: m.dataLocal, valor: m.valor));
    }
    final tipos = [for (final t in tiposMedida.keys) if (porTipo.containsKey(t)) t];
    String texto(String tipo) {
      final u = tiposMedida[tipo]!.unidade;
      final r = resumoMedida(porTipo[tipo]!, de, hoje);
      return r == null ? 'Sem registro no período' : '${decimal(r.ultimo)} $u em ${_dia(r.dia)} · ${sinalDecimal(r.variacao)} $u';
    }

    return CartaoGrafico(
      titulo: 'Medidas',
      resumo: tipos.isEmpty
          ? 'Nenhuma medida além do peso. Registre % de gordura, cintura e outras.'
          : 'Último valor no período e variação desde o primeiro registro do período.',
      extra: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final t in tipos)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(tiposMedida[t]!.rotulo),
            subtitle: Text(texto(t)),
            trailing: const Icon(TablerIcons.chevron_right),
            onTap: () => Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => MedidaTela(db: widget.db, tipo: t))),
          ),
        TextButton.icon(
          onPressed: () => abrirFolhaMedida(context, widget.db),
          icon: const Icon(TablerIcons.plus),
          label: const Text('Registrar medida'),
        ),
      ]),
    );
  }

  Widget _dieta(BuildContext context, _Dados d) {
    const titulo = 'Aderência à dieta';
    if (d.metas.isEmpty) {
      return const CartaoGrafico(titulo: titulo, resumo: 'Defina uma meta de calorias para ver a aderência.');
    }
    // Hoje ainda está aberto e fica fora da conta (doc 07, regra 3).
    final ontem = somarDias(hoje, -1);
    final de = _periodo.inicio(ontem) ?? d.metas.map((m) => m.vigenteDesde).reduce((a, b) => a.compareTo(b) <= 0 ? a : b);
    final estados = estadosDieta(kcalPorDia: d.kcal, metas: d.metas, de: de, ate: ontem);
    final r = resumoDieta(estados);
    if (r.dias == 0) {
      return const CartaoGrafico(titulo: titulo, resumo: 'Ainda não há dias fechados com meta no período. Hoje conta à meia-noite.');
    }
    final semanas = dietaPorSemana(estados).entries.toList();
    final cores = Theme.of(context).colorScheme;
    return CartaoGrafico(
      titulo: titulo,
      // Revisão de UX, M14: o que aconteceu, em frase, e quando hoje entra.
      resumo: '${r.dentro > 0 ? 'Dentro da meta em ${r.dentro} de ${r.dias} dias '
              '(${formatarPct(r.dentro.toDouble(), r.dias.toDouble())})' : r.dias == 1 ? 'O dia fechado ficou fora da meta' : 'Nenhum dos ${r.dias} dias fechados ficou dentro da meta'} '
          '${switch (_periodo) {
            Periodo.semanas4 => 'nos últimos 28 dias',
            Periodo.meses3 => 'nos últimos 3 meses',
            Periodo.ano => 'no último ano',
            Periodo.tudo => 'desde a primeira meta',
          }}; você registrou comida em ${r.registrados} deles. Hoje conta à meia-noite.',
      grafico: barrasProgresso(context, [for (final s in semanas) (_dia(s.key), s.value * 100)], unidade: '% dos dias', maxY: 100),
      extra: _CalendarioDieta(estados: estados, ate: ontem, cores: cores),
      colunas: const ['Semana de', 'Dentro', 'Dias com meta'],
      linhas: [
        for (final s in semanas.reversed)
          [
            _dia(s.key),
            '${estados.entries.where((e) => segundaDe(e.key) == s.key && e.value == EstadoDieta.dentro).length}',
            '${estados.keys.where((k) => segundaDe(k) == s.key).length}',
          ],
      ],
    );
  }

  List<Widget> _treino(BuildContext context, _Dados d) {
    final de = _periodo.inicio(hoje);
    final l = [for (final x in d.series) if (noPeriodo(x.dia, de, hoje)) x];
    if (l.isEmpty) {
      return const [SizedBox(height: Espaco.x3), CartaoGrafico(titulo: 'Treino', resumo: 'Nenhum treino finalizado no período.')];
    }
    final freq = frequenciaSemanal(l);
    final semanas = _semanas(de ?? l.first.dia, hoje);
    final sessoes = freq.values.fold(0, (a, b) => a + b);
    final musculos = seriesPorMusculo(l);

    // Exercícios do período, do mais feito para o menos feito.
    final vezes = <String, int>{};
    for (final x in l) {
      vezes.update(x.exercicioId, (v) => v + 1, ifAbsent: () => 1);
    }
    final exercicios = vezes.keys.toList()..sort((a, b) => vezes[b]!.compareTo(vezes[a]!));
    final ex = exercicios.contains(_exercicio) ? _exercicio! : exercicios.first;
    final doEx = [for (final x in l) if (x.exercicioId == ex) x];
    final rm = umRmPorSessao(doEx, ex);
    final kg = somaSemanal(doEx, volumeKg);
    final semCarga = kg.values.every((v) => v == 0);
    final volume = semCarga ? somaSemanal(doEx, (s) => repeticoesSemCarga(s).toDouble()) : kg;
    final unidade = semCarga ? 'repetições' : 'kg';
    final cores = Theme.of(context).colorScheme;
    final semanasEx = _semanas(doEx.first.dia, hoje);
    final comVolume = [for (final s in semanasEx) if ((volume[s] ?? 0) > 0) volume[s]!];

    return [
      const SizedBox(height: Espaco.x3),
      CartaoGrafico(
        titulo: 'Frequência',
        resumo: '$sessoes ${sessoes == 1 ? 'sessão' : 'sessões'} no período, '
            'média de ${decimal(sessoes / semanas.length)} por semana.',
        grafico: barrasProgresso(context, [for (final s in semanas) (_dia(s), (freq[s] ?? 0).toDouble())], unidade: 'sessões', inteiro: true),
        colunas: const ['Semana de', 'Sessões'],
        linhas: [for (final s in semanas.reversed) [_dia(s), '${freq[s] ?? 0}']],
      ),
      const SizedBox(height: Espaco.x3),
      CartaoGrafico(
        titulo: 'Séries por músculo',
        resumo: musculos.isEmpty
            ? 'Nenhuma série de trabalho concluída no período.'
            : 'Séries de trabalho concluídas por músculo primário, com a média por semana do período.',
        extra: Column(children: [
          for (final (m, n) in musculos.take(8))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Espaco.x1),
              child: Row(children: [
                Expanded(child: Text(m)),
                Text('$n ${n == 1 ? 'série' : 'séries'} · ${decimal(n / semanas.length)}/sem'),
              ]),
            ),
        ]),
        colunas: const ['Músculo', 'Séries', 'Por semana'],
        linhas: [for (final (m, n) in musculos) [m, '$n', decimal(n / semanas.length)]],
      ),
      const SizedBox(height: Espaco.x3),
      DropdownMenu<String>(
        key: ValueKey(ex),
        initialSelection: ex,
        expandedInsets: EdgeInsets.zero,
        label: const Text('Exercício'),
        onSelected: (v) => setState(() => _exercicio = v),
        dropdownMenuEntries: [for (final e in exercicios) DropdownMenuEntry(value: e, label: d.nomes[e] ?? e)],
      ),
      const SizedBox(height: Espaco.x3),
      CartaoGrafico(
        titulo: '1RM estimado',
        resumo: rm.isEmpty
            ? 'Sem séries com carga de 1 a 10 repetições no período.'
            : 'Melhor no período: ${decimal(rm.map((x) => x.umRm).reduce(math.max))} kg. '
                'Última sessão: ${decimal(rm.last.umRm)} kg em ${_dia(rm.last.dia)}. Fórmula de Epley.',
        grafico: rm.isEmpty
            ? null
            : linhaProgresso(context, [for (final x in rm) (x.dia, x.umRm)], unidade: 'kg', folga: .05),
        colunas: const ['Dia', '1RM (kg)'],
        linhas: [for (final x in rm.reversed) [_dia(x.dia), decimal(x.umRm)]],
      ),
      const SizedBox(height: Espaco.x3),
      CartaoGrafico(
        titulo: semCarga ? 'Repetições por semana' : 'Volume por semana',
        resumo: comVolume.isEmpty
            ? 'Sem séries de trabalho concluídas no período.'
            : 'Média de ${formatarInteiro(comVolume.reduce((a, b) => a + b) / comVolume.length)} $unidade nas semanas com treino; '
                'maior semana: ${formatarInteiro(comVolume.reduce(math.max))} $unidade.'
                '${semCarga ? ' Exercício sem carga: conta repetições.' : ''}',
        grafico: comVolume.isEmpty
            ? null
            : barrasProgresso(context, [for (final s in semanasEx) (_dia(s), volume[s] ?? 0)], unidade: unidade, cor: cores.primary),
        colunas: ['Semana de', semCarga ? 'Repetições' : 'Volume (kg)'],
        linhas: [for (final s in semanasEx.reversed) [_dia(s), formatarInteiro(volume[s] ?? 0)]],
      ),
    ];
  }

  Widget _listaHabitos(BuildContext context, List<SituacaoHabito> todos) {
    final ativos = [for (final s in todos) if (s.habito.arquivadoEm == null) s];
    if (ativos.isEmpty) return const SizedBox.shrink();
    final de = _periodo.inicio(hoje);
    return Padding(
      padding: const EdgeInsets.only(top: Espaco.x3),
      child: CartaoGrafico(
        titulo: 'Hábitos',
        resumo: 'Cumprimento no período; dia ou semana em aberto fica fora da conta.',
        extra: Column(children: [
          for (final s in ativos)
            Builder(builder: (context) {
              final inicio = de == null || de.compareTo(s.dados.inicio) < 0 ? s.dados.inicio : de;
              final tx = taxa(s.dados, s.dias, hoje, inicio, hoje);
              final unidade = s.dados.semanal ? 'semanas' : 'dias';
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(s.habito.nome),
                subtitle: Text(tx.programados == 0
                    ? 'Nada encerrado no período'
                    : '${tx.cumpridos} de ${tx.programados} $unidade'),
                trailing: Text(tx.programados == 0 ? '—' : formatarPct(tx.cumpridos.toDouble(), tx.programados.toDouble()),
                    style: Theme.of(context).textTheme.titleMedium),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => HabitoDetalheTela(db: widget.db, habitoId: s.habito.id))),
              );
            }),
        ]),
      ),
    );
  }
}

/// Últimas 4 semanas da aderência, segunda a domingo, com ícone e rótulo em
/// cada dia (doc 09: três estados, não só cor). O período longo fica nas barras.
class _CalendarioDieta extends StatelessWidget {
  const _CalendarioDieta({required this.estados, required this.ate, required this.cores});
  final Map<String, EstadoDieta> estados;
  final String ate;
  final ColorScheme cores;

  static const _letras = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

  (IconData, Color, String)? _visual(EstadoDieta? e) => switch (e) {
        EstadoDieta.dentro => (TablerIcons.circle_check_filled, cores.primary, 'dentro da meta'),
        EstadoDieta.fora => (TablerIcons.circle_x, cores.error, 'fora da meta'),
        EstadoDieta.semRegistro => (TablerIcons.circle_dashed, cores.onSurfaceVariant, 'sem registro'),
        null => null,
      };

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final primeira = segundaDe(somarDias(ate, -27));
    return Column(children: [
      Row(children: [
        for (final l in _letras)
          Expanded(child: ExcludeSemantics(child: Text(l, textAlign: TextAlign.center, style: t.labelSmall))),
      ]),
      for (var s = primeira; s.compareTo(ate) <= 0; s = somarDias(s, 7))
        Row(children: [
          for (var i = 0; i < 7; i++)
            Expanded(
              child: Builder(builder: (context) {
                final dia = somarDias(s, i);
                if (dia.compareTo(ate) > 0) return const SizedBox.shrink();
                final v = _visual(estados[dia]);
                return Semantics(
                  label: '${_dia(dia)}: ${v?.$3 ?? 'sem meta ou ainda não encerrado'}',
                  excludeSemantics: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Espaco.x1),
                    child: Column(children: [
                      Text('${int.parse(dia.substring(8))}', style: t.labelSmall),
                      v == null ? const SizedBox(height: 20) : Icon(v.$1, color: v.$2, size: 20),
                    ]),
                  ),
                );
              }),
            ),
        ]),
      const SizedBox(height: Espaco.x1),
      Wrap(spacing: 12, children: [
        for (final e in EstadoDieta.values)
          if (_visual(e) case final v?) _ItemLegenda(icone: v.$1, cor: v.$2, texto: v.$3),
      ]),
    ]);
  }
}

class _ItemLegenda extends StatelessWidget {
  const _ItemLegenda({required this.icone, required this.texto, this.cor});
  final IconData icone;
  final String texto;
  final Color? cor;

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icone, size: 14, color: cor),
        const SizedBox(width: Espaco.x1),
        Flexible(child: Text(texto, style: Theme.of(context).textTheme.bodySmall)),
      ]);
}

/// Cartão de gráfico (doc 09, "Gráficos"): título, resumo em texto, o
/// gráfico (o leitor de tela lê o resumo no lugar dele) e "Ver dados".
class CartaoGrafico extends StatelessWidget {
  const CartaoGrafico({
    super.key,
    required this.titulo,
    required this.resumo,
    this.grafico,
    this.legenda = const [],
    this.extra,
    this.colunas = const [],
    this.linhas = const [],
  });
  final String titulo, resumo;
  final Widget? grafico, extra;
  final List<(IconData, String)> legenda;
  final List<String> colunas;
  final List<List<String>> linhas;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return CartaoVidro(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x3, Espaco.x4, Espaco.x2),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(titulo, style: t.titleMedium),
          const SizedBox(height: Espaco.x1),
          Text(resumo, style: t.bodyMedium),
          if (grafico != null) ...[
            const SizedBox(height: Espaco.x4),
            SizedBox(height: 180, child: ExcludeSemantics(child: grafico)),
          ],
          if (legenda.isNotEmpty) ...[
            const SizedBox(height: Espaco.x2),
            Wrap(spacing: 12, children: [for (final (i, r) in legenda) _ItemLegenda(icone: i, texto: r)]),
          ],
          if (extra != null) ...[const SizedBox(height: Espaco.x3), extra!],
          if (linhas.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => _verDados(context),
                icon: const Icon(TablerIcons.table),
                label: const Text('Ver dados'),
              ),
            )
          else
            const SizedBox(height: Espaco.x2),
        ]),
      ),
    );
  }

  // shortcut: DataTable monta todas as linhas; com anos de pesos diários são
  // centenas, o que ainda abre rápido. Trocar por lista paginada se pesar.
  Future<void> _verDados(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (context) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: .6,
          maxChildSize: .95,
          builder: (context, rolagem) => ListView(
            controller: rolagem,
            padding: EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4 + MediaQuery.paddingOf(context).bottom),
            children: [
              Text(titulo, style: Theme.of(context).textTheme.titleLarge),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 24,
                  columns: [for (final c in colunas) DataColumn(label: Text(c))],
                  rows: [for (final l in linhas) DataRow(cells: [for (final v in l) DataCell(Text(v))])],
                ),
              ),
            ],
          ),
        ),
      );
}

/// Barras com rótulo de texto no eixo x (semanas ou dias) e linha opcional
/// da meta. Usado aqui e no detalhe do hábito.
Widget barrasProgresso(
  BuildContext context,
  List<(String, double)> barras, {
  required String unidade,
  double? maxY,
  double? meta,
  Color? cor,
  bool inteiro = false,
}) {
  final cores = Theme.of(context).colorScheme;
  final passo = math.max(1, (barras.length / 4).ceil());
  final maior = [for (final (_, v) in barras) v, ?meta].fold(0.0, math.max);
  return BarChart(
    duration: _duracao(context),
    BarChartData(
      maxY: maxY ?? (maior == 0 ? 1 : maior * 1.1),
      barTouchData: const BarTouchData(enabled: false),
      gridData: _grade(context),
      borderData: FlBorderData(show: false),
      titlesData: _titulos(
        context,
        unidade: unidade,
        rotuloX: (v) => v.toInt() % passo == 0 && v.toInt() < barras.length ? barras[v.toInt()].$1 : '',
        intervaloX: 1,
        intervaloY: inteiro ? math.max(1, (maior / 4).ceilToDouble()) : null,
      ),
      extraLinesData: meta == null
          ? null
          : ExtraLinesData(horizontalLines: [
              HorizontalLine(y: meta, color: cores.onSurface, strokeWidth: 1.5, dashArray: [6, 4]),
            ]),
      barGroups: [
        for (var i = 0; i < barras.length; i++)
          BarChartGroupData(x: i, barRods: [
            BarChartRodData(
              toY: barras[i].$2,
              color: cor ?? cores.primary,
              width: math.min(16, 240 / barras.length),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
            ),
          ]),
      ],
    ),
  );
}

/// Linha com marcador em cada ponto, eixo x de datas. [folga] é a fração
/// acrescentada acima e abaixo da faixa dos valores.
Widget linhaProgresso(BuildContext context, List<(String dia, double valor)> pontos,
    {required String unidade, double folga = .05}) {
  final cor = Theme.of(context).colorScheme.primary;
  final valores = [for (final (_, v) in pontos) v];
  final menor = valores.reduce(math.min), maior = valores.reduce(math.max);
  final margem = math.max(1.0, (maior - menor) * folga + maior * folga / 2);
  final x = _eixoX(pontos.first.$1, pontos.last.$1);
  return LineChart(
    duration: _duracao(context),
    LineChartData(
      minX: x.minX,
      maxX: x.maxX,
      minY: (menor - margem).floorToDouble(),
      maxY: (maior + margem).ceilToDouble(),
      lineTouchData: const LineTouchData(enabled: false),
      gridData: _grade(context),
      borderData: FlBorderData(show: false),
      titlesData: _titulos(context,
          unidade: unidade, rotuloX: (v) => _dia(_diaDoNumero(v)), intervaloX: _intervalo(pontos.first.$1, pontos.last.$1)),
      lineBarsData: [
        LineChartBarData(
          spots: [for (final (d, v) in pontos) FlSpot(_numero(d), v)],
          barWidth: 2.5,
          color: cor,
          dotData: FlDotData(getDotPainter: (_, _, _, _) => FlDotCirclePainter(radius: 3.5, color: cor, strokeWidth: 0)),
        ),
      ],
    ),
  );
}

Duration _duracao(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 150);

FlGridData _grade(BuildContext context) => FlGridData(
      drawVerticalLine: false,
      getDrawingHorizontalLine: (_) => FlLine(color: Theme.of(context).colorScheme.outlineVariant, strokeWidth: 1),
    );

FlTitlesData _titulos(
  BuildContext context, {
  required String unidade,
  required String Function(double) rotuloX,
  double? intervaloX,
  double? intervaloY,
}) {
  final estilo = Theme.of(context).textTheme.bodySmall;
  return FlTitlesData(
    topTitles: const AxisTitles(),
    rightTitles: const AxisTitles(),
    leftTitles: AxisTitles(
      // O nome do eixo é girado: Center o põe no meio da altura do eixo.
      axisNameWidget: Center(child: Text(unidade, style: estilo)),
      axisNameSize: 20,
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 44,
        interval: intervaloY,
        minIncluded: false,
        maxIncluded: false,
        getTitlesWidget: (v, m) => SideTitleWidget(meta: m, child: Text(_numeroCurto(v), style: estilo)),
      ),
    ),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 24,
        interval: intervaloX,
        minIncluded: false,
        maxIncluded: false,
        getTitlesWidget: (v, m) => SideTitleWidget(meta: m, child: Text(rotuloX(v), style: estilo)),
      ),
    ),
  );
}

/// Eixo x de datas: dias desde 1970. Um ponto só ganha um dia de folga de
/// cada lado para não virar intervalo vazio.
({double minX, double maxX}) _eixoX(String de, String ate) {
  final a = _numero(de), b = _numero(ate);
  return a == b ? (minX: a - 1, maxX: b + 1) : (minX: a, maxX: b);
}

double _intervalo(String de, String ate) => math.max(1, ((_numero(ate) - _numero(de)) / 3).ceilToDouble());

double _numero(String dia) => DateTime.parse('${dia}T00:00:00Z').millisecondsSinceEpoch / Duration.millisecondsPerDay;

String _diaDoNumero(double v) =>
    DateTime.fromMillisecondsSinceEpoch((v.round() * Duration.millisecondsPerDay), isUtc: true).toIso8601String().substring(0, 10);

/// "2026-12-02" → "2/12".
String _dia(String d) => '${int.parse(d.substring(8))}/${int.parse(d.substring(5, 7))}';

String _numeroCurto(double v) => v == v.roundToDouble() ? formatarInteiro(v) : decimal(v);

/// Segundas-feiras de [de] a [ate], para as semanas sem dado aparecerem com zero.
List<String> _semanas(String de, String ate) => [
      for (var s = segundaDe(de); s.compareTo(ate) <= 0; s = somarDias(s, 7)) s,
    ];

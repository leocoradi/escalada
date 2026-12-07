import 'dart:async';
import 'dart:math' show max;

import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dominio/nutricao.dart';
import '../tema.dart';
import '../util/formato.dart';

/// "‹ ter, 2 dez ›" no topo do Início e do Diário (doc 03). Tocar na data
/// abre o seletor do sistema.
class SeletorDeDia extends StatelessWidget {
  const SeletorDeDia({super.key, required this.dia});
  final ValueNotifier<DateTime> dia;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: dia,
        builder: (context, d, _) {
          final hoje = DateUtils.dateOnly(DateTime.now());
          final rotulo = d == hoje
              ? 'Hoje'
              : d == hoje.subtract(const Duration(days: 1))
                  ? 'Ontem'
                  : diaCurto(d);
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Dia anterior',
                icon: const Icon(TablerIcons.chevron_left),
                onPressed: () => dia.value = DateUtils.addDaysToDate(d, -1),
              ),
              TextButton(
                onPressed: () async {
                  final escolhido = await showDatePicker(
                    context: context,
                    initialDate: d,
                    firstDate: DateTime(2020),
                    lastDate: hoje.add(const Duration(days: 365)),
                  );
                  if (escolhido != null) dia.value = escolhido;
                },
                child: Semantics(label: 'Dia: ${diaCurto(d)}. Toque para escolher', child: Text(rotulo)),
              ),
              IconButton(
                tooltip: 'Próximo dia',
                icon: const Icon(TablerIcons.chevron_right),
                onPressed: () => dia.value = DateUtils.addDaysToDate(d, 1),
              ),
            ],
          );
        },
      );
}

/// Calorias e os três macros do dia contra a meta (doc 03, fluxo 2). Sem
/// meta, só os totais (doc 07).
class BarrasDoDia extends StatelessWidget {
  const BarrasDoDia({super.key, required this.total, required this.meta});
  final Macros total;
  final Meta? meta;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<CoresMacros>()!;
    final m = meta;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Barra(rotulo: 'Calorias', valor: total.kcal ?? 0, alvo: m?.kcal, unidade: 'kcal', cor: c.calorias, kcal: true),
        _Barra(rotulo: 'Proteína', valor: total.proteinaG ?? 0, alvo: m?.proteinaG, unidade: 'g', cor: c.proteina),
        _Barra(rotulo: 'Carboidrato', valor: total.carboidratoG ?? 0, alvo: m?.carboidratoG, unidade: 'g', cor: c.carboidrato),
        _Barra(rotulo: 'Gordura', valor: total.gorduraG ?? 0, alvo: m?.gorduraG, unidade: 'g', cor: c.gordura),
      ],
    );
  }
}

/// Resumo do Início (revisão de UX, M2): responde "quanto falta" com o número
/// grande das kcal restantes e os macros em três colunas. Sem meta, as barras
/// só com os totais.
class ResumoDoDia extends StatelessWidget {
  const ResumoDoDia({super.key, required this.total, required this.meta});
  final Macros total;
  final Meta? meta;

  @override
  Widget build(BuildContext context) {
    final m = meta;
    if (m == null || m.kcal <= 0) return BarrasDoDia(total: total, meta: m);
    final t = Theme.of(context).textTheme;
    final esquema = Theme.of(context).colorScheme;
    final c = Theme.of(context).extension<CoresMacros>()!;
    final kcal = total.kcal ?? 0, resta = m.kcal - kcal;
    final acima = resta < 0;
    final frase = acima ? 'kcal acima da meta' : 'kcal restantes';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
        container: true,
        label: '${formatarKcal(resta.abs())} $frase; ${formatarKcal(kcal)} de ${formatarKcal(m.kcal)} kcal',
        child: ExcludeSemantics(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(crossAxisAlignment: WrapCrossAlignment.end, spacing: Espaco.x2, children: [
              // Conta até o valor novo em 200 ms (revisão de UX, M10).
              TweenAnimationBuilder<double>(
                tween: Tween(end: resta.abs()),
                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 200),
                builder: (context, v, _) =>
                    Text(formatarKcal(v), style: t.displaySmall!.copyWith(color: acima ? esquema.error : null)),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: Espaco.x1),
                child: Text(frase, style: t.bodyLarge!.copyWith(color: acima ? esquema.error : null)),
              ),
            ]),
            Text('${formatarKcal(kcal)} de ${formatarKcal(m.kcal)} kcal',
                style: t.bodyMedium!.copyWith(color: esquema.onSurfaceVariant)),
            const SizedBox(height: Espaco.x2),
            SizedBox(
              height: 12,
              child: _BarraAnimada(fracao: kcal / m.kcal, cor: c.calorias),
            ),
          ]),
        ),
      ),
      const SizedBox(height: Espaco.x4),
      LayoutBuilder(builder: (context, limites) {
        final colunas = [
          for (final (rotulo, valor, alvo, cor) in [
            ('Proteína', total.proteinaG ?? 0, m.proteinaG, c.proteina),
            ('Carboidrato', total.carboidratoG ?? 0, m.carboidratoG, c.carboidrato),
            ('Gordura', total.gorduraG ?? 0, m.gorduraG, c.gordura),
          ])
            _ColunaMacro(rotulo: rotulo, valor: valor, alvo: alvo, cor: cor),
        ];
        // Três colunas se o nome e o "faltam" mais largos couberem sem quebrar;
        // com fonte grande, um macro por linha.
        final largura = (limites.maxWidth - 2 * Espaco.x3) / 3;
        if (colunas.every((k) => k.larguraTexto(context) <= largura)) {
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (i, k) in colunas.indexed) ...[
              if (i > 0) const SizedBox(width: Espaco.x3),
              Expanded(child: k),
            ],
          ]);
        }
        return Column(children: [
          for (final (i, k) in colunas.indexed) ...[if (i > 0) const SizedBox(height: Espaco.x3), k],
        ]);
      }),
    ]);
  }
}

class _ColunaMacro extends StatelessWidget {
  const _ColunaMacro({required this.rotulo, required this.valor, required this.alvo, required this.cor});
  final String rotulo;
  final double valor, alvo;
  final Color cor;

  String get _principal {
    final resta = alvo - valor;
    return resta >= 0.5 ? 'faltam ${formatarGramas(resta)} g' : resta > -0.5 ? 'na meta' : '${formatarGramas(-resta)} g acima';
  }

  /// Largura do maior texto de uma linha (nome ou "faltam"), na fonte atual.
  double larguraTexto(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final p = TextPainter(textScaler: MediaQuery.textScalerOf(context), textDirection: TextDirection.ltr);
    var maior = 0.0;
    for (final (texto, estilo) in [(rotulo, t.labelMedium), (_principal, t.titleMedium)]) {
      maior = max(maior, (p..text = TextSpan(text: texto, style: estilo)..layout()).width);
    }
    p.dispose();
    return maior;
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final esquema = Theme.of(context).colorScheme;
    final resta = alvo - valor;
    final principal = _principal;
    return Semantics(
      container: true,
      label: '$rotulo: $principal; ${formatarGramas(valor)} de ${formatarGramas(alvo)} g',
      child: ExcludeSemantics(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(rotulo, style: t.labelMedium!.copyWith(color: esquema.onSurfaceVariant)),
          Text(principal, style: t.titleMedium!.copyWith(color: resta <= -0.5 ? esquema.error : null)),
          const SizedBox(height: Espaco.x1),
          SizedBox(
            height: 6,
            child: _BarraAnimada(fracao: alvo > 0 ? valor / alvo : 0, cor: cor),
          ),
          const SizedBox(height: Espaco.x1),
          Text('${formatarGramas(valor)} / ${formatarGramas(alvo)} g', style: t.bodySmall),
        ]),
      ),
    );
  }
}

/// Linha compacta do Diário (revisão de UX, M1): o Início já tem o resumo
/// grande; aqui o que falta cabe numa linha e o primeiro alimento sobe.
class LinhaDoDia extends StatelessWidget {
  const LinhaDoDia({super.key, required this.total, required this.meta});
  final Macros total;
  final Meta? meta;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final esquema = Theme.of(context).colorScheme;
    final m = meta;
    final kcal = total.kcal ?? 0;
    if (m == null || m.kcal <= 0) return Text(resumoMacros(total), style: t.bodyLarge);
    String falta(double alvo, double? v) => formatarGramas(max(alvo - (v ?? 0), 0));
    final resta = m.kcal - kcal;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(
        '${resta >= 0 ? 'Faltam ${formatarKcal(resta)} kcal' : '${formatarKcal(-resta)} kcal acima da meta'} · '
        'P ${falta(m.proteinaG, total.proteinaG)} · C ${falta(m.carboidratoG, total.carboidratoG)} · '
        'G ${falta(m.gorduraG, total.gorduraG)} g',
        style: t.bodyLarge!.copyWith(color: resta < 0 ? esquema.error : null),
      ),
      const SizedBox(height: Espaco.x2),
      ExcludeSemantics(
        child: SizedBox(
          height: 8,
          child: _BarraAnimada(fracao: kcal / m.kcal,
                cor: Theme.of(context).extension<CoresMacros>()!.calorias),
        ),
      ),
    ]);
  }
}

class _Barra extends StatelessWidget {
  const _Barra({
    required this.rotulo,
    required this.valor,
    required this.alvo,
    required this.unidade,
    required this.cor,
    this.kcal = false,
  });
  final String rotulo, unidade;
  final double valor;
  final double? alvo;
  final Color cor;
  final bool kcal;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final esquema = Theme.of(context).colorScheme;
    String f(double v) => kcal ? formatarKcal(v) : formatarGramas(v);
    final a = alvo;
    final acima = a != null && a > 0 && valor > a;
    final texto = a == null ? '${f(valor)} $unidade' : '${f(valor)} / ${f(a)} $unidade';
    return Semantics(
      container: true,
      label: '$rotulo: $texto${acima ? ', acima da meta' : ''}',
      child: ExcludeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: Espaco.x2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Wrap: com fonte grande ou tela estreita o valor desce para a linha
              // de baixo em vez de quebrar o nome do macro no meio ("Caloria s").
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.end,
                spacing: Espaco.x2,
                children: [
                  Text(rotulo, style: t.bodyMedium),
                  Wrap(spacing: Espaco.x2, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    if (acima) Text('acima da meta', style: t.labelMedium!.copyWith(color: esquema.error)),
                    Text(texto, style: t.bodyLarge),
                  ]),
                ],
              ),
              if (a != null && a > 0) ...[
                const SizedBox(height: Espaco.x1),
                SizedBox(
                  height: 8,
                  child: _BarraAnimada(fracao: valor / a, cor: cor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Barra que anda em 200 ms quando o valor muda (revisão de UX, M10); parada
/// com "Remover animações" ligado no Android.
class _BarraAnimada extends StatelessWidget {
  const _BarraAnimada({required this.fracao, required this.cor});
  final double fracao;
  final Color cor;

  @override
  Widget build(BuildContext context) {
    final fundo = Theme.of(context).colorScheme.surfaceContainerHighest;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: fracao.isFinite ? fracao : 0),
      duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      builder: (context, f, _) => CustomPaint(painter: _PintorBarra(fracao: f, cor: cor, fundo: fundo)),
    );
  }
}

/// Barra cheia até a meta; acima dela fica listrada, para não depender só de
/// cor (doc 03, acessibilidade 7).
class _PintorBarra extends CustomPainter {
  _PintorBarra({required this.fracao, required this.cor, required this.fundo});
  final double fracao;
  final Color cor, fundo;

  @override
  void paint(Canvas canvas, Size s) {
    final r = RRect.fromRectAndRadius(Offset.zero & s, Radius.circular(s.height / 2));
    canvas.clipRRect(r);
    canvas.drawRect(Offset.zero & s, Paint()..color = fundo);
    canvas.drawRect(Rect.fromLTWH(0, 0, s.width * fracao.clamp(0, 1), s.height), Paint()..color = cor);
    if (fracao > 1) {
      final listra = Paint()
        ..color = fundo
        ..strokeWidth = 3;
      for (var x = -s.height; x < s.width; x += 8) {
        canvas.drawLine(Offset(x, s.height), Offset(x + s.height, 0), listra);
      }
    }
  }

  @override
  bool shouldRepaint(_PintorBarra o) => o.fracao != fracao || o.cor != cor || o.fundo != fundo;
}

/// "kcal 192 · P 4 · C 42 · G < 1"
String resumoMacros(Macros m) => [
      'kcal ${m.kcal == null ? '—' : formatarKcal(m.kcal!)}',
      'P ${m.proteinaG == null ? '—' : formatarGramas(m.proteinaG!)}',
      'C ${m.carboidratoG == null ? '—' : formatarGramas(m.carboidratoG!)}',
      'G ${m.gorduraG == null ? '—' : formatarGramas(m.gorduraG!)}',
    ].join(' · ');

void avisar(BuildContext context, String texto, {VoidCallback? desfazer}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(texto),
      // "Desfazer" por 5 s (doc 06). No Flutter 3.50 um aviso com ação
      // fica na tela até o toque, a menos que `persist` seja falso.
      duration: const Duration(seconds: 5),
      persist: false,
      action: desfazer == null ? null : SnackBarAction(label: 'Desfazer', onPressed: desfazer),
    ));
}

/// Vidro (doc 14, seção 6) das barras que flutuam sobre o conteúdo: a
/// cápsula das abas e o topo das cinco abas. O que rola por baixo aparece
/// desfocado, mais saturado e com o brilho comprimido ([vidroBarra]), sob a
/// tinta translúcida; a cápsula tem o fio em degradê e a sombra por fora, o
/// topo tem o fio do acento embaixo. Com alto contraste ligado no Android,
/// fica sólido.
class Vidro extends StatelessWidget {
  const Vidro({super.key, this.capsula = false, this.child});

  /// Cápsula com fio em volta (barra de abas); sem ela, faixa de largura total
  /// com fio embaixo (topo das abas).
  final bool capsula;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final solido = MediaQuery.highContrastOf(context);
    // Raio 28 numa barra de 64: quase cápsula, sem a curva cortar o rótulo das pontas.
    const raio = BorderRadius.all(Radius.circular(Raio.folha));
    final ShapeBorder forma = solido
        ? (capsula
            ? RoundedRectangleBorder(borderRadius: raio, side: BorderSide(color: cores.outlineVariant))
            : Border(bottom: BorderSide(color: cores.outlineVariant)))
        : (capsula
            ? BordaDeVidro(borderRadius: raio, aresta: arestaVidro(cores))
            : Border(bottom: BorderSide(color: cores.primary.withValues(alpha: .35))));
    final receita = vidroBarra(cores);
    final fundo = DecoratedBox(
      decoration: ShapeDecoration(color: solido ? cores.surfaceContainer : receita.tinta, shape: forma),
      // Sem filho (fundo da AppBar), ocupa todo o espaço dado.
      child: child ?? const SizedBox.expand(),
    );
    if (solido) return fundo;
    // Sem grupo: a barra fica por cima dos cartões, que já usam o do fundo.
    final vidro = ClipPath(
      clipper: ShapeBorderClipper(shape: forma, textDirection: Directionality.of(context)),
      child: BackdropFilter(filter: receita.filtro, child: fundo),
    );
    return capsula ? CustomPaint(painter: SombraDeFora(raio, sombraVidro(cores)), child: vidro) : vidro;
  }
}

/// Cartão de vidro (doc 14, seção 6), no lugar do `Card` nas telas. O fundo
/// atrás aparece desfocado e mais saturado ([vidroCartao]) sob a tinta
/// translúcida, com o reflexo do alto por baixo do conteúdo, o fio em
/// degradê na aresta (a forma do tema do `Card`) e a sombra só por fora.
/// Os cartões de uma página dividem uma captura do fundo (o `BackdropGroup`
/// do [FundoEscalada]). Com alto contraste, cartão sólido com contorno.
class CartaoVidro extends StatelessWidget {
  const CartaoVidro({super.key, this.margin = EdgeInsets.zero, this.clipBehavior, required this.child});
  final EdgeInsetsGeometry margin;
  final Clip? clipBehavior;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    const raio = BorderRadius.all(Radius.circular(Raio.cartao));
    // Dentro de outro vidro (uma lâmina): cartão translúcido sem desfoque,
    // porque vidro desfocado sobre vidro desfocado pesa e embaralha.
    if (context.dependOnInheritedWidgetOfExactType<_DentroDoVidro>() != null) {
      return Card(margin: margin, clipBehavior: clipBehavior, color: corPainel(cores), child: child);
    }
    if (MediaQuery.highContrastOf(context)) {
      return Card(
          margin: margin,
          clipBehavior: clipBehavior,
          color: cores.surfaceContainerLow,
          shape: RoundedRectangleBorder(borderRadius: raio, side: BorderSide(color: cores.outlineVariant)),
          child: child);
    }
    final receita = vidroCartao(cores);
    return Padding(
      padding: margin,
      child: CustomPaint(
        painter: SombraDeFora(raio, sombraVidro(cores)),
        child: ClipRRect(
          borderRadius: raio,
          child: BackdropFilter.grouped(
            filter: receita.filtro,
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: receita.tintaComReflexo),
              child: Card(clipBehavior: clipBehavior, child: _DentroDoVidro(child: child)),
            ),
          ),
        ),
      ),
    );
  }
}

/// Espera, erro ou nada (revisão de UX, A6): leitura que falhou não pode
/// parecer dia vazio. Devolve o widget de espera ou de erro, ou null quando
/// todos os [snaps] já têm dados.
Widget? estadoDeCarga(List<AsyncSnapshot<Object?>> snaps) {
  for (final s in snaps) {
    if (s.hasError) return FalhaAoLer(erro: s.error!);
  }
  return snaps.any((s) => !s.hasData) ? const Esperando() : null;
}

/// Indicador de espera que só aparece depois de 300 ms: a leitura do banco
/// costuma vir antes disso, e um indicador piscando é pior que nada.
class Esperando extends StatefulWidget {
  const Esperando({super.key});

  @override
  State<Esperando> createState() => _EsperandoState();
}

class _EsperandoState extends State<Esperando> {
  late final Timer _t;
  bool _visivel = false;

  @override
  void initState() {
    super.initState();
    _t = Timer(const Duration(milliseconds: 300), () => setState(() => _visivel = true));
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _visivel
      ? const Padding(
          padding: EdgeInsets.all(Espaco.x6),
          child: Center(child: CircularProgressIndicator(semanticsLabel: 'Carregando')),
        )
      : const SizedBox.shrink();
}

/// Erro de leitura com "Tentar de novo" quando há um [Recarregavel] acima.
/// O texto do erro é do banco (não tem conteúdo do diário) e não vai para log.
class FalhaAoLer extends StatelessWidget {
  const FalhaAoLer({super.key, required this.erro});
  final Object erro;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final recarregar = context.findAncestorStateOfType<_RecarregavelState>()?.recarregar;
    return Padding(
      padding: const EdgeInsets.all(Espaco.x6),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(TablerIcons.alert_triangle, color: Theme.of(context).colorScheme.error),
        const SizedBox(height: Espaco.x2),
        Text('Não foi possível ler os dados', style: t.titleMedium),
        const SizedBox(height: Espaco.x1),
        Text(recarregar == null
            ? 'Os registros continuam no aparelho. Volte e abra esta tela de novo; se repetir, feche e abra o app.'
            : 'Os registros continuam no aparelho. Tente de novo; se repetir, feche e abra o app.'),
        const SizedBox(height: Espaco.x2),
        SelectableText('$erro', style: t.bodySmall, maxLines: 4),
        if (recarregar != null) ...[
          const SizedBox(height: Espaco.x3),
          FilledButton.tonal(onPressed: recarregar, child: const Text('Tentar de novo')),
        ],
      ]),
    );
  }
}

/// Recria a subárvore (e as leituras dela) quando [FalhaAoLer] pede.
class Recarregavel extends StatefulWidget {
  const Recarregavel({super.key, required this.child});
  final Widget child;

  @override
  State<Recarregavel> createState() => _RecarregavelState();
}

class _RecarregavelState extends State<Recarregavel> {
  int _vez = 0;
  void recarregar() => setState(() => _vez++);

  @override
  Widget build(BuildContext context) => KeyedSubtree(key: ValueKey(_vez), child: widget.child);
}

class _DentroDoVidro extends InheritedWidget {
  const _DentroDoVidro({required super.child});
  @override
  bool updateShouldNotify(_DentroDoVidro old) => false;
}

/// Lâmina de vidro (doc 14, seção 6): o corpo inteiro de uma tela de
/// formulário, lista ou texto sobre um só cartão de vidro, a 8 dp do fundo
/// marmorizado. O texto pequeno nunca fica direto no fundo, que é vivo demais
/// para ele (test/texto_sobre_vidro_test.dart). Cartões dentro dela ficam sem
/// desfoque.
class LaminaDeVidro extends StatelessWidget {
  const LaminaDeVidro({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Espaco.x2, 0, Espaco.x2, Espaco.x2),
          child: CartaoVidro(clipBehavior: Clip.antiAlias, child: child),
        ),
      );
}

/// Formulário com a ação principal fixa embaixo (revisão de UX, M13): a lista
/// de campos rola na lâmina de vidro e o botão cheio fica no terço de baixo,
/// perto do polegar (doc 03), com o erro logo acima dele. Fica no corpo da
/// tela, e não no `bottomNavigationBar`, para subir junto com o teclado.
/// Ao abrir, fecha o aviso que veio da tela anterior, que cobriria o botão.
class LaminaComAcao extends StatefulWidget {
  const LaminaComAcao({super.key, required this.campos, required this.rotulo, required this.aoSalvar, this.erro});
  final Widget campos;
  final String rotulo;
  final VoidCallback aoSalvar;
  final String? erro;

  @override
  State<LaminaComAcao> createState() => _LaminaComAcaoState();
}

class _LaminaComAcaoState extends State<LaminaComAcao> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();
    });
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final erro = widget.erro;
    return LaminaDeVidro(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Expanded(child: widget.campos),
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x3, Espaco.x4, Espaco.x3),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (erro != null)
              Padding(
                padding: const EdgeInsets.only(bottom: Espaco.x2),
                child: Semantics(
                  liveRegion: true,
                  child: Text(erro, style: tema.textTheme.bodyMedium!.copyWith(color: tema.colorScheme.error)),
                ),
              ),
            FilledButton(onPressed: widget.aoSalvar, child: Text(widget.rotulo)),
          ]),
        ),
      ]),
    );
  }
}

/// Revisão de UX, M4: o botão flutuante vira só o ícone enquanto a lista desce
/// e volta com o rótulo ao subir ou no topo, para não cobrir o texto de baixo.
/// Envolve o `Scaffold` inteiro: o botão e o corpo são irmãos lá dentro, e a
/// rolagem do corpo só chega ao botão por aqui. Rolagem lateral (abas da
/// Dieta) não conta.
class RecolheAoRolar extends StatefulWidget {
  const RecolheAoRolar({super.key, required this.builder});
  final Widget Function(BuildContext context, bool recolhido) builder;

  @override
  State<RecolheAoRolar> createState() => _RecolheAoRolarState();
}

class _RecolheAoRolarState extends State<RecolheAoRolar> {
  var _recolhido = false;

  bool _rolou(UserScrollNotification n) {
    if (n.metrics.axis != Axis.vertical) return false;
    final recolher = switch (n.direction) {
      ScrollDirection.reverse => true,
      ScrollDirection.forward => false,
      ScrollDirection.idle => _recolhido && n.metrics.pixels > n.metrics.minScrollExtent,
    };
    if (recolher != _recolhido) setState(() => _recolhido = recolher);
    return false;
  }

  @override
  Widget build(BuildContext context) => NotificationListener<UserScrollNotification>(
        onNotification: _rolou,
        child: widget.builder(context, _recolhido),
      );
}

/// Botão flutuante das abas: com rótulo, ou só o ícone (com dica e o mesmo
/// nome para o leitor de tela) quando [recolhido].
class BotaoFlutuante extends StatelessWidget {
  const BotaoFlutuante(
      {super.key, required this.recolhido, required this.icone, required this.rotulo, required this.aoTocar});
  final bool recolhido;
  final IconData icone;
  final String rotulo;
  final VoidCallback? aoTocar;

  @override
  Widget build(BuildContext context) => FloatingActionButton.extended(
        heroTag: null, // as abas ficam montadas juntas: tags iguais quebram a navegação
        onPressed: aoTocar,
        tooltip: recolhido ? rotulo : null,
        isExtended: !recolhido,
        icon: Icon(icone),
        label: Text(rotulo),
      );
}

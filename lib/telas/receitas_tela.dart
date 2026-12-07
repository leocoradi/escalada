import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/metas.dart';
import '../dados/receitas.dart';
import '../dominio/nutricao.dart';
import '../dominio/receitas.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'comum.dart';
import 'diario_tela.dart';
import 'meta_tela.dart';
import 'preferencias_tela.dart';
import 'receita_tela.dart';
import '../tema.dart';

/// Aba Dieta (doc 03): Diário e Receitas. As abas trocam só pelo
/// toque, para o deslizar das cartas não mudar de aba.
class AlimentacaoTela extends StatelessWidget {
  const AlimentacaoTela({super.key, required this.db, required this.dia});
  final Banco db;
  final ValueNotifier<DateTime> dia;

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 2,
        child: Scaffold(
          extendBodyBehindAppBar: !MediaQuery.highContrastOf(context),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            scrolledUnderElevation: 0,
            flexibleSpace: const Vidro(),
            title: const Text('Dieta'),
            bottom: const TabBar(tabs: [Tab(text: 'Diário'), Tab(text: 'Receitas')]),
          ),
          body: TabBarView(
            physics: const NeverScrollableScrollPhysics(),
            children: [DiarioTela(db: db, dia: dia), ReceitasTela(db: db)],
          ),
        ),
      );
}

/// "1,5 porção" ou "240 g".
String quantidadeReceita(double q, {required bool emGramas}) => emGramas
    ? '${decimal(q, casas: 0)} g'
    : '${q == q.roundToDouble() ? q.toInt() : decimal(q)} ${q > 1 ? 'porções' : 'porção'}';

String seloReceita(Receita r) => switch (r.origem) {
      'prato_app' => 'prato do app',
      'usuario' => 'sua receita',
      _ => r.completa ? 'valores estimados' : 'estimado, parcial',
    };

/// Receitas por tipo de refeição (doc 08): uma carta por vez, deslizar ou
/// botões para "Quero" e "Agora não", "Escolhidas de hoje" e registrar.
class ReceitasTela extends StatefulWidget {
  const ReceitasTela({super.key, required this.db});
  final Banco db;

  @override
  State<ReceitasTela> createState() => _ReceitasTelaState();
}

class _ReceitasTelaState extends State<ReceitasTela> {
  late final repo = RepositorioReceitas(widget.db);
  String _tipo = refeicaoPelaHora(DateTime.now());
  bool _mesmoAssim = false;

  /// Cartas com ação nesta tela; somem antes do próximo cálculo.
  final _ocultas = <String>{};
  String? _chave;
  Future<(ResultadoCartas, Map<String, ReceitaCompleta>)>? _futuro;

  Future<(ResultadoCartas, Map<String, ReceitaCompleta>)> _cartas(Macros alvo, String hoje, String prefs) {
    final chave = [_tipo, hoje, alvo.kcal, alvo.proteinaG, alvo.carboidratoG, alvo.gorduraG, prefs].join('|');
    if (chave != _chave) {
      _chave = chave;
      _futuro = repo.cartas(tipo: _tipo, hoje: hoje, alvo: alvo);
    }
    return _futuro!;
  }

  Future<void> _acao(Carta c, String acao) async {
    final id = c.receita.id;
    setState(() => _ocultas.add(id));
    final avaliacao = await repo.avaliar(id, _tipo, acao);
    if (!mounted) return;
    avisar(context, acao == 'quero' ? '${c.receita.nome} está nas escolhidas.' : '${c.receita.nome} sai por 14 dias.',
        desfazer: () async {
      await repo.desfazerAvaliacao(avaliacao);
      if (mounted) setState(() => _ocultas.remove(id));
    });
  }

  Future<void> _nunca(Carta c) async {
    final id = c.receita.id;
    setState(() => _ocultas.add(id));
    await repo.definirNuncaMostrar(id, true);
    if (!mounted) return;
    avisar(context, '${c.receita.nome} não aparece mais.', desfazer: () async {
      await repo.definirNuncaMostrar(id, false);
      if (mounted) setState(() => _ocultas.remove(id));
    });
  }

  Future<void> _registrar(Receita r, Macros alvo) async {
    final rc = await repo.completa(r.id);
    if (rc == null || !mounted) return;
    final emGramas = rc.dados.porGramas;
    final sugerida = porcaoSugerida(rc.dados, alvo.kcal ?? 0).quantidade;
    final q = await showDialog<double>(
      context: context,
      builder: (_) => _DialogoQuantidade(receita: rc.dados, inicial: sugerida, emGramas: emGramas),
    );
    if (q == null || !mounted) return;
    final (registro, avaliacao) =
        await repo.registrar(r, quantidade: q, tipo: _tipo, dataLocal: dataLocal(DateTime.now()));
    if (!mounted) return;
    avisar(context, '${r.nome} registrado em ${nomeRefeicao(_tipo)}.', desfazer: () async {
      await Diario(widget.db).excluir([registro]);
      await repo.desfazerAvaliacao(avaliacao);
    });
  }

  void _escolhidas(List<Receita> l, Macros alvo) => showModalBottomSheet<void>(
        context: context,
        builder: (c) => ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: Espaco.x4), children: [
          ListTile(title: Text('Escolhidas de hoje · ${nomeRefeicao(_tipo)}', style: Theme.of(c).textTheme.titleMedium)),
          if (l.isEmpty) const ListTile(title: Text('Deslize uma carta para a direita ou toque em "Quero".')),
          for (final r in l)
            ListTile(
              title: Text(r.nome),
              subtitle: Text(seloReceita(r)),
              onTap: () => _detalhe(r.id, null),
              trailing: FilledButton(
                onPressed: () {
                  Navigator.pop(c);
                  _registrar(r, alvo);
                },
                child: const Text('Registrar'),
              ),
            ),
        ]),
      );

  Future<void> _detalhe(String id, Carta? carta) async {
    final rc = await repo.completa(id);
    if (rc == null || !mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (folha) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        builder: (c, rolagem) => _Detalhe(
          db: widget.db,
          rc: rc,
          carta: carta,
          rolagem: rolagem,
          // Revisão de UX, M9: decidir sem precisar fechar a folha antes.
          aoDecidir: carta == null
              ? null
              : (acao) {
                  Navigator.pop(folha);
                  _acao(carta, acao);
                },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hoje = dataLocal(DateTime.now());
    return StreamBuilder(
      stream: RepositorioMetas(widget.db).observar(),
      builder: (context, ms) => StreamBuilder(
        stream: Diario(widget.db).observarDia(hoje),
        builder: (context, ds) => StreamBuilder(
          stream: repo.observarPreferencias(),
          builder: (context, ps) => StreamBuilder(
            stream: repo.observarEscolhidas(_tipo, hoje),
            builder: (context, es) {
              if (estadoDeCarga([ms, ds, ps]) case final w?) return w;
              final meta = metaDoDia(ms.data!, hoje);
              final refeicoes = ds.data!;
              final consumido = refeicoes.fold(Macros.zero, (t, r) => t + r.total);
              final resta = meta == null ? null : restanteDoDia(meta, consumido);
              final alvo = resta == null
                  ? Macros.zero
                  : alvoDaRefeicao(resta, refeicoesRestantes({for (final r in refeicoes) r.refeicao.tipo}, _tipo));
              final escolhidas = es.data ?? const <Receita>[];
              return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SizedBox(height: MediaQuery.paddingOf(context).top), // abaixo da barra de vidro
                // Em vidro: o fundo marmorizado não leva texto pequeno. Sem meta não
                // há carta: os controles ficam fora (revisão de UX, A5).
                if (meta != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(Espaco.x2, Espaco.x2, Espaco.x2, 0),
                  child: CartaoVidro(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      _barra(escolhidas, alvo),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x3),
                          child: Text('Alvo de ${nomeRefeicao(_tipo).toLowerCase()}: ${resumoMacros(alvo)}',
                              style: Theme.of(context).textTheme.bodyMedium),
                        ),
                    ]),
                  ),
                ),
                Expanded(
                  child: meta == null
                      ? _aviso('Defina a meta diária para ver receitas com a porção certa para você.', 'Definir meta diária',
                          () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => MetaTela(db: widget.db))))
                      : resta!.kcal! < kcalMinimaRestante && !_mesmoAssim
                          ? _aviso('A meta de hoje já foi atingida.', 'Mostrar assim mesmo',
                              () => setState(() => _mesmoAssim = true))
                          : FutureBuilder(
                              future: _cartas(alvo, hoje, [for (final p in ps.data!) p.id].join(',')),
                              builder: (context, s) {
                                if (estadoDeCarga([s]) case final w?) return w;
                                final (r, porId) = s.data!;
                                final ids = {...escolhidas.map((e) => e.id), ..._ocultas};
                                final carta = r.cartas.where((c) => !ids.contains(c.receita.id)).firstOrNull;
                                if (carta == null) {
                                  return _aviso(
                                      'Acabaram as receitas de ${nomeRefeicao(_tipo).toLowerCase()}. Ficaram de fora '
                                          '${r.porExclusao} por "Não quero ver", ${r.porAlergia} por alergia e '
                                          '${r.porRecusa} recusadas.',
                                      'Cadastrar receita',
                                      () => Navigator.of(context).push(MaterialPageRoute<void>(
                                          builder: (_) => ReceitaTela(db: widget.db, tipoInicial: _tipo))));
                                }
                                return _carta(carta, porId[carta.receita.id]!.receita, alvo);
                              },
                            ),
                ),
              ]);
            },
          ),
        ),
      ),
    );
  }

  Widget _barra(List<Receita> escolhidas, Macros alvo) => Padding(
        padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x1, Espaco.x1, 0),
        child: Row(children: [
          // Com fonte grande o nome da refeição corta com reticências em vez de
          // empurrar "Escolhidas" para fora da tela.
          // IntrinsicWidth: a seta fica colada ao nome quando há espaço. Expanded
          // com Align (e não Flexible com Spacer, que dava só metade da sobra):
          // "Café da manhã" cabe inteiro em 360 dp.
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: IntrinsicWidth(
                child: DropdownButton<String>(
              isExpanded: true,
              value: _tipo,
              underline: const SizedBox.shrink(),
              items: [
                for (final t in tiposRefeicao)
                  DropdownMenuItem(value: t, child: Text(nomeRefeicao(t), overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (t) => setState(() {
                _tipo = t!;
                _ocultas.clear();
              }),
            )),
            ),
          ),
          TextButton.icon(
            onPressed: () => _escolhidas(escolhidas, alvo),
            icon: const Icon(TablerIcons.checklist),
            label: Text('Escolhidas ${escolhidas.length}'),
          ),
          PopupMenuButton<String>(
            tooltip: 'Mais opções',
            onSelected: (v) => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => v == 'pref' ? PreferenciasTela(db: widget.db) : MinhasReceitasTela(db: widget.db))),
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'pref', child: Text('Preferências alimentares')),
              PopupMenuItem(value: 'minhas', child: Text('Minhas receitas')),
            ],
          ),
        ]),
      );

  Widget _aviso(String texto, String botao, VoidCallback acao) => Center(
        child: Padding(
          padding: const EdgeInsets.all(Espaco.x4),
          child: CartaoVidro(
            child: Padding(
              padding: const EdgeInsets.all(Espaco.x6),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(texto, textAlign: TextAlign.center),
                const SizedBox(height: Espaco.x4),
                FilledButton.tonal(onPressed: acao, child: Text(botao)),
              ]),
            ),
          ),
        ),
      );

  Widget _carta(Carta c, Receita r, Macros alvo) {
    final t = Theme.of(context).textTheme;
    final cores = Theme.of(context).colorScheme;
    final macros = Theme.of(context).extension<CoresMacros>()!;
    final v = c.valores;
    // Revisão de UX, M9: a carta ocupa a área livre, com a faixa da refeição no
    // alto e os números em blocos grandes; o texto miúdo fica para o detalhe.
    final cartao = CartaoVidro(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _detalhe(r.id, c),
        // stretch: dentro do Dismissible (um Stack) a carta encolhia até o texto.
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          ColoredBox(
            color: cores.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: Espaco.x4, vertical: Espaco.x2),
              child: Row(children: [
                Icon(_iconeRefeicao[_tipo] ?? TablerIcons.tools_kitchen_2, color: cores.onPrimaryContainer),
                const SizedBox(width: Espaco.x2),
                Expanded(
                  child: Text(nomeRefeicao(_tipo),
                      style: t.labelLarge!.copyWith(color: cores.onPrimaryContainer), overflow: TextOverflow.ellipsis),
                ),
              ]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Espaco.x4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(r.nome, style: t.headlineSmall),
              const SizedBox(height: Espaco.x1),
              Text('${quantidadeReceita(c.quantidade, emGramas: c.receita.porGramas)} · ${seloReceita(r)}',
                  style: t.bodyMedium),
              const SizedBox(height: Espaco.x4),
              // Dois por linha: quatro em 360 dp apertavam "carboidrato".
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: _bloco('kcal', formatarKcal(v.kcal ?? 0), v.kcal, alvo.kcal, macros.calorias)),
                const SizedBox(width: Espaco.x2),
                Expanded(
                    child: _bloco('proteína', '${formatarGramas(v.proteinaG ?? 0)} g', v.proteinaG, alvo.proteinaG,
                        macros.proteina)),
              ]),
              const SizedBox(height: Espaco.x2),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                    child: _bloco('carboidrato', '${formatarGramas(v.carboidratoG ?? 0)} g', v.carboidratoG,
                        alvo.carboidratoG, macros.carboidrato)),
                const SizedBox(width: Espaco.x2),
                Expanded(
                    child: _bloco('gordura', '${formatarGramas(v.gorduraG ?? 0)} g', v.gorduraG, alvo.gorduraG,
                        macros.gordura)),
              ]),
              if (c.acima) ...[
                const SizedBox(height: Espaco.x2),
                Text('Acima do alvo', style: t.labelLarge?.copyWith(color: cores.error)),
              ],
              const SizedBox(height: Espaco.x3),
              Text('Por que esta: ${c.motivo}.', style: t.bodyMedium),
            ]),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x3),
            child: Row(children: [
              Expanded(child: Text('Toque para ver ingredientes e preparo', style: t.bodySmall)),
              const Icon(TablerIcons.chevron_right),
            ]),
          ),
        ]),
      ),
    );
    // Sem animações no sistema: só os botões, a carta troca sem arrasto (doc 03, fluxo 5).
    final semAnimacao = MediaQuery.of(context).disableAnimations;
    // Carta com a altura que sobra; se o conteúdo passar disso (fonte grande),
    // rola. A folga das barras fica dentro da altura mínima.
    return LayoutBuilder(
      builder: (context, limites) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: limites.maxHeight),
          child: IntrinsicHeight(
            child: Padding(
              padding:
                  EdgeInsets.fromLTRB(Espaco.x4, Espaco.x3, Espaco.x4, Espaco.x4 + MediaQuery.paddingOf(context).bottom),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
              child: semAnimacao
                  ? cartao
                  : Dismissible(
                      key: ValueKey('${_tipo}_${r.id}'),
                      onDismissed: (d) => _acao(c, d == DismissDirection.startToEnd ? 'quero' : 'agora_nao'),
                      background: _fundo(TablerIcons.check, 'Quero', Alignment.centerLeft, cores.primaryContainer),
                      secondaryBackground:
                          _fundo(TablerIcons.x, 'Agora não', Alignment.centerRight, cores.surfaceContainerHighest),
                      child: cartao,
                    ),
            ),
            const SizedBox(height: Espaco.x4),
            _BotoesDecisao(aoAgoraNao: () => _acao(c, 'agora_nao'), aoQuero: () => _acao(c, 'quero')),
            const SizedBox(height: Espaco.x2),
            CartaoVidro(
              child: Wrap(alignment: WrapAlignment.center, spacing: Espaco.x2, children: [
                TextButton(onPressed: () => _nunca(c), child: const Text('Nunca mostrar')),
                TextButton(onPressed: () => _detalhe(r.id, c), child: const Text('Excluir ingrediente…')),
              ]),
            ),
          ]),
            ),
          ),
        ),
      ),
    );
  }

  /// Bloco de um número da carta: valor grande, nome com o ponto da cor do
  /// macro (doc 14 proíbe a faixa colorida de um lado só) e quanto é do alvo.
  Widget _bloco(String rotulo, String valor, double? v, double? a, Color cor) {
    final t = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Raio.campo),
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Espaco.x3),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text(valor, style: t.headlineSmall),
          Row(children: [
            Container(width: 8, height: 8, decoration: BoxDecoration(color: cor, shape: BoxShape.circle)),
            const SizedBox(width: Espaco.x1),
            Flexible(child: Text(rotulo, style: t.bodySmall)),
          ]),
          if (v != null && a != null) Text('${formatarPct(v, a)} do alvo', style: t.bodySmall),
        ]),
      ),
    );
  }


  Widget _fundo(IconData icone, String texto, Alignment lado, Color cor) => Container(
        color: cor,
        alignment: lado,
        padding: const EdgeInsets.symmetric(horizontal: Espaco.x6),
        child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icone), const SizedBox(width: Espaco.x2), Text(texto)]),
      );
}

const _iconeRefeicao = {
  'cafe': TablerIcons.coffee,
  'almoco': TablerIcons.tools_kitchen_2,
  'lanche': TablerIcons.apple,
  'jantar': TablerIcons.soup,
  'ceia': TablerIcons.moon_stars,
};

/// "Agora não" e "Quero", na tela das cartas e no rodapé do detalhe.
class _BotoesDecisao extends StatelessWidget {
  const _BotoesDecisao({required this.aoAgoraNao, required this.aoQuero});
  final VoidCallback aoAgoraNao, aoQuero;

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: aoAgoraNao,
            icon: const Icon(TablerIcons.x),
            label: const Text('Agora não'),
          ),
        ),
        const SizedBox(width: Espaco.x3),
        Expanded(
          child: FilledButton.icon(
            onPressed: aoQuero,
            icon: const Icon(TablerIcons.check),
            label: const Text('Quero'),
          ),
        ),
      ]);
}

/// Detalhe da receita: porção, ingredientes com atalho para preferências,
/// alérgenos marcados e modo de preparo.
class _Detalhe extends StatelessWidget {
  const _Detalhe({required this.db, required this.rc, required this.carta, required this.rolagem, this.aoDecidir});
  final Banco db;
  final ReceitaCompleta rc;
  final Carta? carta;
  final ScrollController rolagem;

  /// 'quero' ou 'agora_nao'; sem ele (aberto das escolhidas), sem rodapé.
  final void Function(String acao)? aoDecidir;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final r = rc.receita;
    final passos = (r.modoPreparo ?? '').split('\n').where((l) => l.trim().isNotEmpty).toList();
    final porPorcao = rc.dados.valores(rc.dados.porGramas ? 100 : 1);
    final lista = ListView(controller: rolagem, padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x6), children: [
      Text(r.nome, style: t.headlineSmall),
      const SizedBox(height: Espaco.x1),
      Text(seloReceita(r), style: t.bodySmall),
      const SizedBox(height: Espaco.x2),
      if (carta case final c?)
        Text('Sugestão: ${quantidadeReceita(c.quantidade, emGramas: c.receita.porGramas)} · ${resumoMacros(c.valores)}'),
      Text('${rc.dados.porGramas ? 'Em 100 g' : 'Por porção'}: ${resumoMacros(porPorcao)}', style: t.bodyMedium),
      if (r.alergenos.isNotEmpty) ...[
        const SizedBox(height: Espaco.x2),
        Text('Alérgenos marcados: ${listaDe(r.alergenos).join(', ')}. A marcação é automática; confira os ingredientes.',
            style: t.bodySmall),
      ],
      const SizedBox(height: Espaco.x4),
      Text('Ingredientes', style: t.titleMedium),
      for (final (i, a) in rc.ingredientes)
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(i.descricao),
          subtitle: Text([
            '${decimal(i.gramas, casas: 0)} g',
            if (a != null && a.nome != i.descricao) a.nome,
          ].join(' · ')),
          trailing: PopupMenuButton<String>(
            tooltip: 'Preferência para ${a?.nome ?? i.descricao}',
            icon: const Icon(TablerIcons.dots_vertical),
            onSelected: (tipo) => criarPreferencia(
              context,
              db,
              alvoTipo: i.alimentoId == null ? 'termo' : 'alimento',
              alvo: i.alimentoId ?? i.descricao,
              rotulo: a?.nome ?? i.descricao,
              tipo: tipo,
            ),
            itemBuilder: (_) => [
              for (final tipo in tiposPreferencia)
                PopupMenuItem(
                    value: tipo,
                    child: Text(switch (tipo) {
                      'gosto' => 'Gosto deste',
                      'excluir' => 'Excluir este ingrediente',
                      _ => 'Tenho alergia',
                    })),
            ],
          ),
        ),
      if (passos.isNotEmpty) ...[
        const SizedBox(height: Espaco.x4),
        Text(r.origem == 'afrodite' ? 'Como fazer (inspiração)' : 'Como fazer', style: t.titleMedium),
        if (r.origem == 'afrodite')
          Text('Texto de receita da internet, não revisado. Os valores nutricionais foram estimados pelas medidas '
              'caseiras dos ingredientes.', style: t.bodySmall),
        const SizedBox(height: Espaco.x2),
        for (var n = 0; n < passos.length; n++)
          Padding(padding: const EdgeInsets.only(bottom: Espaco.x2), child: Text('${n + 1}. ${passos[n]}')),
      ],
    ]);
    final decidir = aoDecidir;
    if (decidir == null) return lista;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Expanded(child: lista),
      const Divider(height: 1),
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x3, Espaco.x4, Espaco.x3),
          child: _BotoesDecisao(aoAgoraNao: () => decidir('agora_nao'), aoQuero: () => decidir('quero')),
        ),
      ),
    ]);
  }
}

class _DialogoQuantidade extends StatefulWidget {
  const _DialogoQuantidade({required this.receita, required this.inicial, required this.emGramas});
  final ReceitaDados receita;
  final double inicial;
  final bool emGramas;
  @override
  State<_DialogoQuantidade> createState() => _DialogoQuantidadeState();
}

class _DialogoQuantidadeState extends State<_DialogoQuantidade> {
  late final _c = TextEditingController(
      text: widget.inicial == widget.inicial.roundToDouble() ? '${widget.inicial.toInt()}' : decimal(widget.inicial));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  double? get _q {
    final q = lerDecimal(_c.text);
    if (q == null || q <= 0) return null;
    final gramas = widget.emGramas ? q : q * widget.receita.pesoG / widget.receita.porcoes;
    return gramas > Diario.limiteGramas ? null : q;
  }

  @override
  Widget build(BuildContext context) {
    final q = _q;
    return AlertDialog(
      title: Text(widget.receita.nome),
      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextField(
          controller: _c,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: widget.emGramas ? 'Quantidade (g)' : 'Porções',
            errorText: q == null ? 'Quantidade maior que zero e até 10 kg.' : null,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: Espaco.x3),
        Text(q == null ? 'kcal — · P — · C — · G —' : resumoMacros(widget.receita.valores(q))),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: q == null ? null : () => Navigator.pop(context, q), child: const Text('Registrar')),
      ],
    );
  }
}

import 'dart:io';

import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/alimentos.dart';
import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/receitas.dart';
import '../dominio/nutricao.dart';
import '../dominio/receitas.dart';
import '../dominio/rotulo.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'codigo_barras_tela.dart';
import 'comum.dart';
import 'preferencias_tela.dart';
import '../tema.dart';

/// Registrar refeição (doc 03, fluxo 1): Recentes, Favoritos, Buscar, código
/// de barras, registro rápido e alimento novo. Devolve os ids registrados,
/// para o "Desfazer" no Diário. Com [ingrediente], só escolhe o alimento e
/// a quantidade para uma receita e devolve `(Alimento, gramas)`.
class AdicionarAlimentoTela extends StatefulWidget {
  const AdicionarAlimentoTela({
    super.key,
    required this.db,
    required this.dataLocal,
    required this.tipo,
    this.ingrediente = false,
  });
  final Banco db;
  final String dataLocal, tipo;
  final bool ingrediente;

  @override
  State<AdicionarAlimentoTela> createState() => _AdicionarAlimentoTelaState();
}

class _AdicionarAlimentoTelaState extends State<AdicionarAlimentoTela> {
  late final alimentos = RepositorioAlimentos(widget.db);
  late final diario = Diario(widget.db);
  late String tipo = widget.tipo;
  final _busca = TextEditingController();
  Future<List<Alimento>>? _resultado;
  /// Registrados nesta visita, com as kcal de cada um: a tela fica aberta
  /// para o próximo item e "Concluir" volta ao Diário (doc 03, fluxo 1).
  final _registrados = <(String, double)>[];
  late final _ontem = Diario(widget.db)
      .observarDia(dataLocal(DateUtils.addDaysToDate(DateTime.parse(widget.dataLocal), -1)));

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  void _buscar(String texto) {
    final r = texto.trim().isEmpty ? null : alimentos.buscar(texto);
    setState(() {
      _resultado = r;
    });
  }

  Future<void> _escolher(Alimento a) async {
    final porcoes = await alimentos.porcoesDe(a.id);
    final ultimo = widget.ingrediente ? null : await alimentos.ultimoRegistro(a.id);
    if (!mounted) return;
    final r = await showModalBottomSheet<ResultadoFolha>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FolhaQuantidade(alimentos: alimentos, alimento: a, porcoes: porcoes, ultimo: ultimo),
    );
    if (r == null || r.excluir || !mounted) return;
    if (widget.ingrediente) {
      Navigator.of(context).pop((a, r.quantidade * (r.porcao?.gramas ?? 1)));
      return;
    }
    await _registrar(a, r.quantidade, r.porcao);
  }

  /// O + de um recente: repete a última porção com um toque.
  Future<void> _repetir(Recente x) async {
    final (q, p) = porcaoDoRegistro(x.ultimo, await alimentos.porcoesDe(x.alimento.id));
    await _registrar(x.alimento, q, p);
  }

  Future<void> _registrar(Alimento a, double quantidade, Porcao? porcao) async {
    // Alergia: confirmação antes de salvar (doc 08, Preferências, regra 3).
    final bloqueio = await RepositorioReceitas(widget.db).bloqueioDe(a);
    if (bloqueio?.tipo == 'alergia' && mounted) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Alergia marcada'),
          content: Text('${a.exibicao} casa com a alergia "${bloqueio!.rotulo}". Registrar mesmo assim?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Registrar')),
          ],
        ),
      );
      if (ok != true) return;
    }
    if (!mounted) return;
    final id = await diario.registrar(
      dataLocal: widget.dataLocal,
      tipo: tipo,
      alimento: a,
      quantidade: quantidade,
      porcao: porcao,
    );
    final kcal = snapshotPor100(Macros(kcal: a.kcal, proteinaG: a.proteinaG, carboidratoG: a.carboidratoG, gorduraG: a.gorduraG))
            .por100
            .paraQuantidade(quantidade * (porcao?.gramas ?? 1))
            .kcal ??
        0;
    _anotar([(id, kcal)], '${a.exibicao} registrado.');
  }

  /// Guarda os registros, limpa a busca para o próximo item e oferece "Desfazer".
  void _anotar(List<(String, double)> novos, String aviso) {
    if (!mounted) return;
    setState(() {
      _registrados.addAll(novos);
      _busca.clear();
      _resultado = null;
    });
    avisar(context, aviso, desfazer: () {
      diario.excluir([for (final (id, _) in novos) id]);
      if (mounted) setState(() => _registrados.removeWhere((r) => novos.any((n) => n.$1 == r.$1)));
    });
  }

  Future<void> _rapido() async {
    final r = await showModalBottomSheet<_Rapido>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _FolhaRapido(),
    );
    if (r == null || !mounted) return;
    final id = await diario.registrarRapido(
      dataLocal: widget.dataLocal,
      tipo: tipo,
      nome: r.nome,
      kcal: r.kcal,
      proteinaG: r.proteinaG,
      carboidratoG: r.carboidratoG,
      gorduraG: r.gorduraG,
    );
    _anotar([(id, r.kcal)], '${r.nome} registrado.');
  }

  Future<void> _repetirOntem(RefeicaoDoDia r) async {
    final ids = await diario.copiarRefeicao(r, widget.dataLocal);
    _anotar([for (final (i, id) in ids.indexed) (id, valoresDoRegistro(r.itens[i]).kcal ?? 0)],
        '${nomeRefeicao(r.refeicao.tipo)} de ontem registrado.');
  }

  Future<void> _codigo() async {
    final a = await Navigator.of(context).push<Alimento>(MaterialPageRoute(
        builder: (_) => CodigoBarrasTela(db: widget.db, escolher: true)));
    if (a != null) await _escolher(a);
  }

  Future<void> _novo() async {
    final a = await Navigator.of(context).push<Alimento>(
        MaterialPageRoute(builder: (_) => NovoAlimentoTela(db: widget.db)));
    if (a != null) await _escolher(a);
  }

  void _concluir() => Navigator.of(context).pop([for (final (id, _) in _registrados) id]);

  @override
  Widget build(BuildContext context) {
    final buscando = _resultado != null;
    final kcal = _registrados.fold(0.0, (t, r) => t + r.$2);
    return PopScope(
      // Voltar com itens registrados equivale a "Concluir": o Diário recebe os ids.
      canPop: _registrados.isEmpty,
      onPopInvokedWithResult: (saiu, _) {
        if (!saiu) _concluir();
      },
      child: DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: widget.ingrediente
              ? const Text('Ingrediente')
              // IntrinsicWidth: a seta fica colada ao nome quando há espaço.
              : IntrinsicWidth(
                  child: DropdownButton<String>(
                  // Ocupa só o espaço do título e corta com reticências: em 360 dp o
                  // nome da refeição passava por baixo dos três ícones.
                  isExpanded: true,
                  value: tipo,
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final t in tiposRefeicao)
                      DropdownMenuItem(value: t, child: Text(nomeRefeicao(t), overflow: TextOverflow.ellipsis)),
                  ],
                  onChanged: (t) => setState(() => tipo = t!),
                )),
          actions: [
            IconButton(
                tooltip: 'Ler código de barras',
                icon: const Icon(TablerIcons.barcode),
                onPressed: _codigo),
            if (!widget.ingrediente)
              IconButton(
                tooltip: 'Registro rápido de calorias',
                icon: const Icon(TablerIcons.bolt),
                onPressed: _rapido),
            IconButton(
                tooltip: 'Cadastrar alimento',
                icon: const Icon(TablerIcons.square_plus),
                onPressed: _novo),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(buscando ? 72 : 120),
            child: Column(children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x2),
                child: TextField(
                  controller: _busca,
                  onChanged: _buscar,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    labelText: 'Buscar alimento',
                    prefixIcon: const Icon(TablerIcons.search),
                    suffixIcon: buscando
                        ? IconButton(
                            tooltip: 'Limpar busca',
                            icon: const Icon(TablerIcons.x),
                            onPressed: () {
                              _busca.clear();
                              _buscar('');
                            })
                        : null,
                  ),
                ),
              ),
              if (!buscando) const TabBar(tabs: [Tab(text: 'Recentes'), Tab(text: 'Favoritos')]),
            ]),
          ),
        ),
        bottomNavigationBar: _registrados.isEmpty
            ? null
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x2),
                  child: FilledButton.icon(
                    onPressed: _concluir,
                    icon: const Icon(TablerIcons.check),
                    label: Text('Concluir · ${_registrados.length} '
                        '${_registrados.length == 1 ? 'item' : 'itens'} · ${formatarKcal(kcal)} kcal'),
                  ),
                ),
              ),
        // Exclusões e alergias marcam o item na lista (doc 08, regra 2).
        body: LaminaDeVidro(child: StreamBuilder(
          stream: RepositorioReceitas(widget.db).observarPreferencias(),
          builder: (context, ps) {
            final prefs = [for (final p in ps.data ?? const <Preferencia>[]) if (p.tipo != 'gosto') prefDe(p)];
            return buscando
            ? FutureBuilder(
                future: _resultado,
                builder: (_, s) => _Lista(
                  prefs: prefs,
                  itens: s.data,
                  erro: s.error,
                  vazio: 'Nada encontrado. Cadastre o alimento pelo botão no topo.',
                  aoTocar: _escolher,
                ),
              )
            : TabBarView(children: [
                StreamBuilder(
                  stream: alimentos.observarRecentes(),
                  builder: (_, s) => StreamBuilder(
                    stream: _ontem,
                    builder: (_, o) {
                      final ontem = widget.ingrediente
                          ? null
                          : (o.data ?? const <RefeicaoDoDia>[]).where((r) => r.refeicao.tipo == tipo).firstOrNull;
                      final recentes = s.data;
                      return _Lista(
                        prefs: prefs,
                        itens: recentes?.map((r) => r.alimento).toList(),
                        erro: s.error,
                        ultimos: {for (final r in recentes ?? const <Recente>[]) r.alimento.id: r.ultimo},
                        topo: ontem == null
                            ? null
                            : ListTile(
                                leading: const Icon(TablerIcons.repeat),
                                title: Text('Repetir ${nomeRefeicao(tipo).toLowerCase()} de ontem'),
                                subtitle: Text('${ontem.itens.length} '
                                    '${ontem.itens.length == 1 ? 'item' : 'itens'} · '
                                    '${formatarKcal(ontem.total.kcal ?? 0)} kcal'),
                                onTap: () => _repetirOntem(ontem),
                              ),
                        vazio: 'Os alimentos registrados aparecem aqui. Use a busca acima.',
                        aoTocar: _escolher,
                        aoRepetir: widget.ingrediente
                            ? null
                            : (a) => _repetir(recentes!.firstWhere((r) => r.alimento.id == a.id)),
                      );
                    },
                  ),
                ),
                StreamBuilder(
                  stream: alimentos.observarFavoritos(),
                  builder: (_, s) => _Lista(
                      prefs: prefs,
                      itens: s.data,
                      erro: s.error,
                      vazio: 'Marque a estrela de um alimento para ele aparecer aqui.',
                      aoTocar: _escolher),
                ),
              ]);
          },
        )),
      ),
    ),
    );
  }
}

class _Lista extends StatelessWidget {
  const _Lista({
    required this.prefs,
    required this.itens,
    required this.vazio,
    required this.aoTocar,
    this.ultimos = const {},
    this.aoRepetir,
    this.topo,
    this.erro,
  });
  final List<Pref> prefs;
  final List<Alimento>? itens;
  final String vazio;
  final void Function(Alimento) aoTocar;
  /// Último registro de cada alimento (Recentes): a linha mostra a porção de
  /// sempre e o botão + repete essa porção.
  final Map<String, RegistroAlimento> ultimos;
  final void Function(Alimento)? aoRepetir;
  final Widget? topo;
  final Object? erro;

  @override
  Widget build(BuildContext context) {
    final l = itens;
    if (erro != null) return FalhaAoLer(erro: erro!);
    if (l == null) return const Esperando();
    if (l.isEmpty && topo == null) {
      return Padding(padding: const EdgeInsets.all(Espaco.x6), child: Text(vazio, textAlign: TextAlign.center));
    }
    final extra = topo == null ? 0 : 1;
    return ListView.builder(
      itemCount: l.length + extra,
      itemBuilder: (_, i) {
        if (i < extra) return topo!;
        final a = l[i - extra];
        final base = a.base == '100ml' ? '100 ml' : '100 g';
        final u = ultimos[a.id];
        final repetir = aoRepetir;
        return ListTile(
          title: Text(a.exibicao),
          subtitle: Text([
            if (a.marca != null) a.marca!,
            if (u != null)
              '${textoQuantidade(u)} · ${formatarKcal(valoresDoRegistro(u).kcal ?? 0)} kcal'
            else
              a.kcal == null ? 'sem kcal' : '${formatarKcal(a.kcal!)} kcal em $base',
            fonteDoAlimento(a),
            if (preferenciaQueCasa(prefs, [casavelDe(a)]) case final p?) p == 'alergia' ? 'ALERGIA' : 'excluído',
          ].join(' · ')),
          trailing: u != null && repetir != null
              ? IconButton(
                  tooltip: 'Registrar ${textoQuantidade(u)} de ${a.exibicao}',
                  icon: const Icon(TablerIcons.circle_plus),
                  onPressed: () => repetir(a),
                )
              : a.favorito
                  ? const Icon(TablerIcons.star_filled, semanticLabel: 'Favorito')
                  : null,
          onTap: () => aoTocar(a),
        );
      },
    );
  }
}

/// "150 g", "2 porções · 100 g" ou "registro rápido".
String textoQuantidade(RegistroAlimento r) => switch (r.unidade) {
      'rapido' => 'registro rápido',
      'porcao' => '${decimal(r.quantidade, casas: r.quantidade == r.quantidade.roundToDouble() ? 0 : 1)} '
          '${r.quantidade == 1 ? 'porção' : 'porções'} · ${decimal(r.gramas, casas: 0)} g',
      final u => '${decimal(r.quantidade, casas: 0)} $u',
    };

/// Quantidade e porção para repetir um registro. Se a porção foi apagada,
/// repete em gramas, para "1 porção" não virar 1 g.
(double, Porcao?) porcaoDoRegistro(RegistroAlimento r, List<Porcao> porcoes) {
  if (r.porcaoId == null) return (r.quantidade, null);
  final p = porcoes.where((p) => p.id == r.porcaoId).firstOrNull;
  return p == null ? (r.gramas, null) : (r.quantidade, p);
}

String fonteDoAlimento(Alimento a) => switch (a.origem) {
      'taco' => 'TACO',
      'off' => a.conferido ? 'Open Food Facts' : 'Open Food Facts, não conferido',
      'usuario' => 'próprio',
      final o => o,
    };

/// O que a folha de quantidade devolve.
class ResultadoFolha {
  const ResultadoFolha(this.quantidade, this.porcao) : excluir = false;
  const ResultadoFolha.excluir()
      : quantidade = 0,
        porcao = null,
        excluir = true;
  final double quantidade;
  final Porcao? porcao;
  final bool excluir;
}

/// Folha de quantidade (doc 03): número, unidade (g/ml ou porção), prévia
/// de kcal e macros, estrela de favorito. Com [registro], edita e oferece
/// "Excluir". Com [ultimo], abre na porção registrada da última vez.
class FolhaQuantidade extends StatefulWidget {
  const FolhaQuantidade({
    super.key,
    required this.alimentos,
    required this.alimento,
    required this.porcoes,
    this.registro,
    this.inicial,
    this.ultimo,
  });
  final RepositorioAlimentos alimentos;
  final Alimento alimento;
  final List<Porcao> porcoes;
  final RegistroAlimento? registro;
  /// Quantidade e porção sugeridas (Início, "Para fechar o dia").
  final (double, Porcao?)? inicial;
  final RegistroAlimento? ultimo;

  @override
  State<FolhaQuantidade> createState() => _FolhaQuantidadeState();
}

class _FolhaQuantidadeState extends State<FolhaQuantidade> {
  static const _nova = '+nova';
  late final List<Porcao> porcoes = [...widget.porcoes];
  // Edição: o registro. Sugestão: a quantidade sugerida. Senão a última
  // porção usada deste alimento, ou 100 g. O texto abre selecionado: digitar troca.
  late final (double, Porcao?) _inicial = widget.registro != null
      ? porcaoDoRegistro(widget.registro!, widget.porcoes)
      : widget.inicial ??
          (widget.ultimo == null ? (100.0, null) : porcaoDoRegistro(widget.ultimo!, widget.porcoes));
  late final _qtd = _selecionado(_semZeros(_inicial.$1));
  late String _unidade = _inicial.$2?.id ?? '';

  static TextEditingController _selecionado(String texto) => TextEditingController.fromValue(
      TextEditingValue(text: texto, selection: TextSelection(baseOffset: 0, extentOffset: texto.length)));

  void _definir(double q) => setState(() {
        _erro = null;
        _qtd.value = _selecionado(_semZeros(q)).value;
      });
  late bool _favorito = widget.alimento.favorito;
  String? _erro;

  Porcao? get _porcao => porcoes.where((p) => p.id == _unidade).firstOrNull;
  String get _base => widget.alimento.base == '100ml' ? 'ml' : 'g';

  @override
  void dispose() {
    _qtd.dispose();
    super.dispose();
  }

  Future<void> _novaPorcao() async {
    final r = await showDialog<(String, double)>(context: context, builder: (_) => const _DialogoPorcao());
    if (r == null) return;
    try {
      final p = await widget.alimentos.criarPorcao(widget.alimento.id, r.$1, r.$2);
      setState(() {
        porcoes.add(p);
        _unidade = p.id;
        _qtd.text = '1';
      });
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  void _salvar() {
    final q = lerDecimal(_qtd.text);
    final gramas = q == null ? null : q * (_porcao?.gramas ?? 1);
    if (q == null || q <= 0 || gramas! > Diario.limiteGramas) {
      setState(() => _erro = 'Quantidade entre 0 e 10 kg.');
      return;
    }
    Navigator.of(context).pop(ResultadoFolha(q, _porcao));
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.alimento;
    final t = Theme.of(context).textTheme;
    final q = lerDecimal(_qtd.text);
    final snap = snapshotPor100(Macros(
        kcal: a.kcal, proteinaG: a.proteinaG, carboidratoG: a.carboidratoG, gorduraG: a.gorduraG));
    // Na edição, a prévia usa o snapshot do registro, que não muda com o catálogo.
    final r = widget.registro;
    final por100 = r == null
        ? snap.por100
        : Macros(kcal: r.snapKcal, proteinaG: r.snapProteinaG, carboidratoG: r.snapCarboidratoG, gorduraG: r.snapGorduraG);
    final previa = q == null || q <= 0 ? null : por100.paraQuantidade(q * (_porcao?.gramas ?? 1));

    return Padding(
      padding: EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a.exibicao, style: t.titleLarge),
                // Com nome curto, o da tabela fica embaixo: diz o que foi medido.
                if (a.nomeCurto != null) Text(a.nome, style: t.bodySmall),
              ]),
            ),
            IconButton(
              tooltip: _favorito ? 'Tirar dos favoritos' : 'Favoritar',
              icon: Icon(_favorito ? TablerIcons.star_filled : TablerIcons.star),
              onPressed: () async {
                await widget.alimentos.definirFavorito(a, !_favorito);
                setState(() => _favorito = !_favorito);
              },
            ),
            PopupMenuButton<String>(
              tooltip: 'Preferência para ${a.exibicao}',
              onSelected: (tipo) => criarPreferencia(context, widget.alimentos.db,
                  alvoTipo: 'alimento', alvo: a.id, rotulo: a.exibicao, tipo: tipo),
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'gosto', child: Text('Gosto deste')),
                PopupMenuItem(value: 'excluir', child: Text('Não quero ver')),
                PopupMenuItem(value: 'alergia', child: Text('Tenho alergia')),
              ],
            ),
          ]),
          Text('Fonte: ${fonteDoAlimento(a)}', style: t.bodySmall),
          if (!alimentoCompleto(a))
            Text('Faltam valores neste alimento; eles contam como 0 no total.', style: t.bodySmall),
          if (snap.energiaEstimada) Text('kcal estimada pelos macros (4/4/9).', style: t.bodySmall),
          const SizedBox(height: Espaco.x4),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: TextField(
                controller: _qtd,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(labelText: 'Quantidade', errorText: _erro),
                onChanged: (_) => setState(() => _erro = null),
                onSubmitted: (_) => _salvar(),
              ),
            ),
            const SizedBox(width: Espaco.x3),
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: _unidade,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Unidade'),
                items: [
                  DropdownMenuItem(value: '', child: Text(_base)),
                  for (final p in porcoes)
                    DropdownMenuItem(value: p.id, child: Text('${p.nome} (${decimal(p.gramas, casas: 0)} $_base)')),
                  const DropdownMenuItem(value: _nova, child: Text('Nova porção…')),
                ],
                onChanged: (v) {
                  if (v == _nova) {
                    _novaPorcao();
                  } else {
                    setState(() {
                      if ((v == '') != (_unidade == '')) _qtd.text = v == '' ? '100' : '1';
                      _unidade = v!;
                    });
                  }
                },
              ),
            ),
          ]),
          const SizedBox(height: Espaco.x2),
          // Atalhos de quantidade (doc 03, fluxo 1): gramas ou porções comuns.
          Wrap(spacing: Espaco.x2, runSpacing: Espaco.x2, children: [
            for (final q in _unidade == '' ? const [50.0, 100.0, 150.0, 200.0] : const [0.5, 1.0, 2.0])
              ActionChip(
                label: Text(_unidade == '' ? '${_semZeros(q)} $_base' : q == .5 ? '½' : _semZeros(q)),
                onPressed: () => _definir(q),
              ),
          ]),
          const SizedBox(height: Espaco.x4),
          Text(previa == null ? 'kcal — · P — · C — · G —' : resumoMacros(previa), style: t.bodyLarge),
          const SizedBox(height: Espaco.x4),
          // OverflowBar: com fonte grande os botões descem um para cada linha em vez
          // de cortar o "Salvar" (doc 03, acessibilidade 3).
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            if (r != null)
              TextButton(
                onPressed: () => Navigator.of(context).pop(const ResultadoFolha.excluir()),
                child: const Text('Excluir'),
              ),
            Expanded(
              child: OverflowBar(
                alignment: MainAxisAlignment.end,
                overflowAlignment: OverflowBarAlignment.end,
                spacing: Espaco.x2,
                overflowSpacing: Espaco.x2,
                children: [
                  TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
                  FilledButton(onPressed: _salvar, child: const Text('Salvar')),
                ],
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

/// 150.0 → "150"; 1.5 → "1,5".
String _semZeros(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : decimal(v, casas: 2).replaceFirst(RegExp(r'0$'), '');

class _DialogoPorcao extends StatefulWidget {
  const _DialogoPorcao();
  @override
  State<_DialogoPorcao> createState() => _DialogoPorcaoState();
}

class _DialogoPorcaoState extends State<_DialogoPorcao> {
  final _nome = TextEditingController();
  final _gramas = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _nome.dispose();
    _gramas.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Nova porção'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
              controller: _nome,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Nome (ex.: concha, pote)')),
          const SizedBox(height: Espaco.x3),
          TextField(
            controller: _gramas,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: 'Gramas ou ml', errorText: _erro),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              final g = lerDecimal(_gramas.text);
              if (_nome.text.trim().isEmpty || g == null || g <= 0 || g > 5000) {
                setState(() => _erro = 'Informe o nome e um peso entre 0 e 5.000.');
                return;
              }
              Navigator.of(context).pop((_nome.text.trim(), g));
            },
            child: const Text('Salvar'),
          ),
        ],
      );
}

typedef _Rapido = ({String nome, double kcal, double? proteinaG, double? carboidratoG, double? gorduraG});

/// Registro rápido (doc 06): kcal obrigatória, macros opcionais.
class _FolhaRapido extends StatefulWidget {
  const _FolhaRapido();
  @override
  State<_FolhaRapido> createState() => _FolhaRapidoState();
}

class _FolhaRapidoState extends State<_FolhaRapido> {
  final _c = {for (final k in ['nome', 'kcal', 'p', 'c', 'g']) k: TextEditingController()};
  String? _erro;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _salvar() {
    final kcal = lerDecimal(_c['kcal']!.text);
    double? opc(String k) => _c[k]!.text.trim().isEmpty ? null : lerDecimal(_c[k]!.text) ?? -1;
    final m = [opc('p'), opc('c'), opc('g')];
    if (kcal == null || kcal <= 0 || kcal > 10000 || m.any((v) => v != null && (v < 0 || v > 10000))) {
      setState(() => _erro = 'kcal entre 0 e 10.000; macros vazios ou entre 0 e 10.000.');
      return;
    }
    Navigator.of(context).pop((
      nome: _c['nome']!.text,
      kcal: kcal,
      proteinaG: m[0],
      carboidratoG: m[1],
      gorduraG: m[2],
    ));
  }

  @override
  Widget build(BuildContext context) {
    Widget numero(String k, String rotulo) => Expanded(
          child: TextField(
            controller: _c[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: rotulo),
          ),
        );
    return Padding(
      padding: EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Registro rápido', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: Espaco.x4),
          TextField(controller: _c['nome'], decoration: const InputDecoration(labelText: 'Descrição (opcional)')),
          const SizedBox(height: Espaco.x3),
          TextField(
            controller: _c['kcal'],
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: 'Calorias (kcal)', errorText: _erro),
          ),
          const SizedBox(height: Espaco.x3),
          Row(children: [
            numero('p', 'Proteína g'),
            const SizedBox(width: Espaco.x2),
            numero('c', 'Carbo g'),
            const SizedBox(width: Espaco.x2),
            numero('g', 'Gordura g'),
          ]),
          const SizedBox(height: Espaco.x4),
          Align(alignment: Alignment.centerRight, child: FilledButton(onPressed: _salvar, child: const Text('Salvar'))),
        ],
      ),
    );
  }
}

/// Cadastro de alimento próprio ou pelo rótulo (doc 06): valores por 100 g/ml
/// ou por porção; por porção, converte para 100 e salva a porção.
class NovoAlimentoTela extends StatefulWidget {
  const NovoAlimentoTela({super.key, required this.db, this.codigoBarras});
  final Banco db;
  final String? codigoBarras;

  @override
  State<NovoAlimentoTela> createState() => _NovoAlimentoTelaState();
}

class _NovoAlimentoTelaState extends State<NovoAlimentoTela> {
  final _c = {for (final k in ['nome', 'porcao', 'kcal', 'p', 'c', 'g']) k: TextEditingController()};
  String _base = '100g';
  bool _porPorcao = false;
  bool _lendo = false;
  String? _erro;

  /// Leitura de rótulo por foto (doc 06, "Cadastro pelo rótulo"): o texto é
  /// reconhecido no aparelho (ML Kit), a foto é apagada em seguida e os
  /// valores só preenchem o formulário, para a pessoa conferir e salvar.
  Future<void> _lerFoto(ImageSource fonte) async {
    setState(() {
      _lendo = true;
      _erro = null;
    });
    final leitor = TextRecognizer();
    XFile? foto;
    try {
      foto = await ImagePicker().pickImage(source: fonte, maxWidth: 2000, maxHeight: 2000);
      if (foto == null) return;
      final texto = await leitor.processImage(InputImage.fromFilePath(foto.path));
      final r = lerRotulo(linhasDaFoto([
        for (final b in texto.blocks)
          for (final l in b.lines)
            (x: l.boundingBox.left, topo: l.boundingBox.top, base: l.boundingBox.bottom, texto: l.text),
      ]));
      if (!mounted) return;
      if (r == null) {
        avisar(context, 'Não achei a tabela nutricional na foto. Tente com a tabela reta, inteira e bem iluminada.');
        return;
      }
      String numero(double v) => decimal(v, casas: v == v.roundToDouble() ? 0 : 1);
      setState(() {
        _base = r.unidade == 'ml' ? '100ml' : '100g';
        _porPorcao = !r.por100;
        if (r.porcao != null) _c['porcao']!.text = numero(r.porcao!);
        for (final (k, v) in [('kcal', r.kcal), ('p', r.proteinaG), ('c', r.carboidratoG), ('g', r.gorduraG)]) {
          if (v != null) _c[k]!.text = numero(v);
        }
      });
      avisar(context, 'Li ${r.encontrados} de 4 valores ${r.por100 ? 'por 100 ${r.unidade}' : 'por porção'}. '
          'Confira com o rótulo antes de salvar.');
    } catch (e) {
      if (mounted) avisar(context, 'Não foi possível ler a foto: $e');
    } finally {
      await leitor.close();
      if (foto != null) File(foto.path).delete().ignore();
      if (mounted) setState(() => _lendo = false);
    }
  }

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _salvar() async {
    double? opc(String k) => _c[k]!.text.trim().isEmpty ? null : lerDecimal(_c[k]!.text) ?? double.nan;
    final porcao = _porPorcao ? lerDecimal(_c['porcao']!.text) : 100.0;
    if (porcao == null || porcao <= 0 || porcao > 5000) {
      setState(() => _erro = 'Informe o tamanho da porção (0 a 5.000).');
      return;
    }
    double? para100(double? v) => v == null ? null : v * 100 / porcao;
    try {
      final repo = RepositorioAlimentos(widget.db);
      final a = await repo.criarProprio(
        nome: _c['nome']!.text,
        base: _base,
        kcal: para100(opc('kcal')),
        proteinaG: para100(opc('p')),
        carboidratoG: para100(opc('c')),
        gorduraG: para100(opc('g')),
        codigoBarras: widget.codigoBarras,
      );
      if (_porPorcao) await repo.criarPorcao(a.id, 'porção', porcao);
      if (mounted) Navigator.of(context).pop(a);
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = _base == '100ml' ? 'ml' : 'g';
    Widget numero(String k, String rotulo) => Padding(
          padding: const EdgeInsets.only(top: Espaco.x3),
          child: TextField(
            controller: _c[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: rotulo),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: Text(widget.codigoBarras == null ? 'Novo alimento' : 'Cadastro pelo rótulo')),
      body: LaminaDeVidro(child: ListView(
        padding: const EdgeInsets.all(Espaco.x4),
        children: [
          if (widget.codigoBarras != null) ...[Text('Código ${widget.codigoBarras}'), const SizedBox(height: Espaco.x2)],
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _lendo ? null : () => _lerFoto(ImageSource.camera),
                icon: const Icon(TablerIcons.camera),
                label: const Text('Tirar foto'),
              ),
            ),
            const SizedBox(width: Espaco.x2),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _lendo ? null : () => _lerFoto(ImageSource.gallery),
                icon: const Icon(TablerIcons.photo),
                label: const Text('Da galeria'),
              ),
            ),
          ]),
          if (_lendo) const LinearProgressIndicator(),
          const SizedBox(height: Espaco.x1),
          Text('Preencha pela foto da tabela nutricional: a leitura é feita no aparelho e a foto é apagada em seguida.',
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: Espaco.x2),
          TextField(controller: _c['nome'], decoration: const InputDecoration(labelText: 'Nome')),
          const SizedBox(height: Espaco.x3),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: '100g', label: Text('Sólido (g)')),
              ButtonSegment(value: '100ml', label: Text('Líquido (ml)')),
            ],
            selected: {_base},
            onSelectionChanged: (s) => setState(() => _base = s.single),
          ),
          const SizedBox(height: Espaco.x3),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: false, label: Text('Valores por 100 $u')),
              const ButtonSegment(value: true, label: Text('Por porção')),
            ],
            selected: {_porPorcao},
            onSelectionChanged: (s) => setState(() => _porPorcao = s.single),
          ),
          if (_porPorcao) numero('porcao', 'Tamanho da porção ($u)'),
          numero('kcal', 'Calorias (kcal)'),
          numero('p', 'Proteína (g)'),
          numero('c', 'Carboidrato (g)'),
          numero('g', 'Gordura (g)'),
          const SizedBox(height: Espaco.x3),
          Text('Campo vazio conta como 0 no total e o alimento fica marcado como incompleto.',
              style: Theme.of(context).textTheme.bodySmall),
          if (_erro != null)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x2),
              child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: Espaco.x4),
          FilledButton(onPressed: _salvar, child: const Text('Salvar')),
        ],
      )),
    );
  }
}

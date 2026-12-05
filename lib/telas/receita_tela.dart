import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/receitas.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'adicionar_alimento_tela.dart';
import 'comum.dart';
import '../tema.dart';

/// Receitas cadastradas pelo usuário (doc 06, "Cadastrar receita").
class MinhasReceitasTela extends StatelessWidget {
  const MinhasReceitasTela({super.key, required this.db});
  final Banco db;

  @override
  Widget build(BuildContext context) {
    final repo = RepositorioReceitas(db);
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas receitas')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReceitaTela(db: db))),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Nova receita'),
      ),
      body: LaminaDeVidro(child: StreamBuilder(
        stream: repo.observarMinhas(),
        builder: (context, s) {
          if (estadoDeCarga([s]) case final w?) return w;
          final l = s.data ?? const <Receita>[];
          if (s.hasData && l.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(Espaco.x6),
              child: Text('Cadastre as receitas que você faz em casa: elas entram nas cartas com a porção calculada '
                  'pela meta.'),
            );
          }
          return ListView(padding: const EdgeInsets.only(bottom: Espaco.folgaBotao), children: [
            for (final r in l)
              ListTile(
                title: Text(r.nome),
                subtitle: Text([
                  listaDe(r.tiposRefeicao).map(nomeRefeicao).join(', '),
                  r.kcal == null
                      ? 'sem kcal em algum ingrediente'
                      : '${formatarKcal(r.kcal! / r.porcoes)} kcal por porção',
                ].where((x) => x.isNotEmpty).join(' · ')),
                onTap: () =>
                    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReceitaTela(db: db, editar: r))),
                trailing: IconButton(
                  tooltip: 'Excluir ${r.nome}',
                  icon: const Icon(TablerIcons.trash),
                  onPressed: () async {
                    await repo.excluirReceita(r.id);
                    if (context.mounted) {
                      avisar(context, '${r.nome} excluída.', desfazer: () => repo.restaurarReceita(r.id));
                    }
                  },
                ),
              ),
          ]);
        },
      )),
    );
  }
}

/// Cadastro e edição de receita: nome, tipos de refeição, porções, peso
/// final opcional, ingredientes com gramas e modo de preparo. Totais pela
/// regra do doc 07.
class ReceitaTela extends StatefulWidget {
  const ReceitaTela({super.key, required this.db, this.editar, this.tipoInicial});
  final Banco db;
  final Receita? editar;
  final String? tipoInicial;

  @override
  State<ReceitaTela> createState() => _ReceitaTelaState();
}

class _ReceitaTelaState extends State<ReceitaTela> {
  late final repo = RepositorioReceitas(widget.db);
  late final _nome = TextEditingController(text: widget.editar?.nome);
  late final _porcoes = TextEditingController(
      text: widget.editar == null ? '1' : decimal(widget.editar!.porcoes, casas: 1).replaceFirst(',0', ''));
  final _peso = TextEditingController();
  late final _preparo = TextEditingController(text: widget.editar?.modoPreparo);
  late final _tipos = <String>{
    ...?(widget.editar == null ? null : listaDe(widget.editar!.tiposRefeicao)),
    ?widget.tipoInicial,
  };
  final _ingredientes = <(Alimento, double)>[];
  String? _erro;

  @override
  void initState() {
    super.initState();
    final e = widget.editar;
    if (e != null) _carregar(e);
  }

  Future<void> _carregar(Receita e) async {
    final rc = await repo.completa(e.id);
    if (rc == null || !mounted) return;
    final soma = rc.ingredientes.fold(0.0, (s, i) => s + i.$1.gramas);
    setState(() {
      _ingredientes.addAll([for (final (i, a) in rc.ingredientes) if (a != null) (a, i.gramas)]);
      if ((e.pesoG - soma).abs() > 0.01) _peso.text = decimal(e.pesoG, casas: 0);
    });
  }

  @override
  void dispose() {
    for (final c in [_nome, _porcoes, _peso, _preparo]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _adicionar() async {
    final r = await Navigator.of(context).push<(Alimento, double)>(MaterialPageRoute(
        builder: (_) => AdicionarAlimentoTela(db: widget.db, dataLocal: dataLocal(DateTime.now()), tipo: 'almoco', ingrediente: true)));
    if (r != null) setState(() => _ingredientes.add(r));
  }

  Future<void> _salvar() async {
    final porcoes = lerDecimal(_porcoes.text);
    final peso = _peso.text.trim().isEmpty ? null : lerDecimal(_peso.text);
    if (porcoes == null || (_peso.text.trim().isNotEmpty && peso == null)) {
      setState(() => _erro = 'Confira porções e peso final.');
      return;
    }
    try {
      await repo.salvarReceita(
        id: widget.editar?.id,
        nome: _nome.text,
        tipos: [for (final t in tiposRefeicao) if (_tipos.contains(t)) t],
        porcoes: porcoes,
        pesoFinalG: peso,
        modoPreparo: _preparo.text,
        ingredientes: _ingredientes,
      );
      if (mounted) Navigator.of(context).pop();
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final total = _ingredientes.fold(Macros.zero, (s, i) {
      final (a, g) = i;
      return s + Macros(kcal: a.kcal, proteinaG: a.proteinaG, carboidratoG: a.carboidratoG, gorduraG: a.gorduraG)
          .paraQuantidade(g);
    });
    final porcoes = lerDecimal(_porcoes.text);
    final semKcal = _ingredientes.any((i) => i.$1.kcal == null);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editar == null ? 'Nova receita' : 'Editar receita'),
        actions: [TextButton(onPressed: _salvar, child: const Text('Salvar'))],
      ),
      body: LaminaDeVidro(child: ListView(padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x8), children: [
        TextField(controller: _nome, decoration: const InputDecoration(labelText: 'Nome')),
        const SizedBox(height: Espaco.x3),
        Row(children: [
          Expanded(
            child: TextField(
              controller: _porcoes,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Rende (porções)'),
              onChanged: (_) => setState(() {}),
            ),
          ),
          const SizedBox(width: Espaco.x3),
          Expanded(
            child: TextField(
              controller: _peso,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Peso pronto (g)', helperText: 'Opcional'),
            ),
          ),
        ]),
        const SizedBox(height: Espaco.x3),
        Text('Refeições', style: t.titleSmall),
        Wrap(spacing: 8, children: [
          for (final tipo in tiposRefeicao)
            FilterChip(
              label: Text(nomeRefeicao(tipo)),
              selected: _tipos.contains(tipo),
              onSelected: (v) => setState(() => v ? _tipos.add(tipo) : _tipos.remove(tipo)),
            ),
        ]),
        const SizedBox(height: Espaco.x4),
        Row(children: [
          Expanded(child: Text('Ingredientes', style: t.titleMedium)),
          TextButton.icon(onPressed: _adicionar, icon: const Icon(TablerIcons.plus), label: const Text('Adicionar')),
        ]),
        for (var n = 0; n < _ingredientes.length; n++)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(_ingredientes[n].$1.exibicao),
            subtitle: Text('${decimal(_ingredientes[n].$2, casas: 0)} g'),
            trailing: IconButton(
              tooltip: 'Tirar ${_ingredientes[n].$1.exibicao}',
              icon: const Icon(TablerIcons.x),
              onPressed: () => setState(() => _ingredientes.removeAt(n)),
            ),
          ),
        if (_ingredientes.isNotEmpty && porcoes != null && porcoes > 0)
          Padding(
            padding: const EdgeInsets.only(top: Espaco.x2),
            child: Text(
              semKcal
                  ? 'Algum ingrediente está sem kcal: a receita fica fora das cartas até ele ter valores.'
                  : 'Por porção: ${resumoMacros(Macros(kcal: total.kcal! / porcoes, proteinaG: total.proteinaG! / porcoes, carboidratoG: total.carboidratoG! / porcoes, gorduraG: total.gorduraG! / porcoes))}',
              style: t.bodyLarge,
            ),
          ),
        const SizedBox(height: Espaco.x4),
        TextField(
          controller: _preparo,
          minLines: 3,
          maxLines: 12,
          decoration: const InputDecoration(
              labelText: 'Modo de preparo', helperText: 'Opcional, um passo por linha', alignLabelWithHint: true),
        ),
        if (_erro != null)
          Padding(
            padding: const EdgeInsets.only(top: Espaco.x3),
            child: Text(_erro!, style: t.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.error)),
          ),
      ])),
    );
  }
}

import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/receitas.dart';
import 'comum.dart';
import '../tema.dart';

String nomePreferencia(String tipo) => switch (tipo) {
      'gosto' => 'Gosto',
      'excluir' => 'Não quero ver',
      _ => 'Alergia',
    };

/// Cria a preferência, mostra o aviso da primeira alergia (doc 08,
/// Preferências, regra 3) e oferece "Desfazer".
Future<void> criarPreferencia(
  BuildContext context,
  Banco db, {
  required String alvoTipo,
  required String alvo,
  required String rotulo,
  required String tipo,
}) async {
  final repo = RepositorioReceitas(db);
  final primeiraAlergia =
      tipo == 'alergia' && !(await repo.observarPreferencias().first).any((p) => p.tipo == 'alergia');
  final id = await repo.adicionarPreferencia(alvoTipo: alvoTipo, alvo: alvo, rotulo: rotulo, tipo: tipo);
  if (!context.mounted) return;
  if (primeiraAlergia) {
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Sobre o filtro de alergia'),
        content: const Text('O filtro usa o nome, o grupo e os ingredientes cadastrados. Confira sempre o rótulo. '
            'Nos pratos e receitas, os alérgenos foram marcados por palavra-chave e podem faltar. '
            'Para alérgenos, use os nomes: glúten, leite, ovo, amendoim, castanhas, peixe, crustáceos, soja.'),
        actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Entendi'))],
      ),
    );
  }
  if (context.mounted) {
    avisar(context, '${nomePreferencia(tipo)}: $rotulo.', desfazer: () => repo.removerPreferencia(id));
  }
}

/// Preferências (doc 03, fluxo 6): gosto, não quero ver e alergia, com
/// quantas receitas e alimentos cada uma alcança; receitas em "Nunca mostrar".
class PreferenciasTela extends StatelessWidget {
  const PreferenciasTela({super.key, required this.db});
  final Banco db;

  Future<void> _adicionar(BuildContext context) async {
    final r = await showDialog<(String, String)>(context: context, builder: (_) => const _DialogoPreferencia());
    if (r == null || !context.mounted) return;
    await criarPreferencia(context, db, alvoTipo: 'termo', alvo: r.$1, rotulo: r.$1, tipo: r.$2);
  }

  @override
  Widget build(BuildContext context) {
    final repo = RepositorioReceitas(db);
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Preferências alimentares')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _adicionar(context),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Adicionar'),
      ),
      body: LaminaDeVidro(child: StreamBuilder(
        stream: repo.observarPreferencias(),
        builder: (context, s) {
          if (estadoDeCarga([s]) case final w?) return w;
          final prefs = s.data ?? const <Preferencia>[];
          return FutureBuilder(
            future: repo.alcances(prefs),
            builder: (context, a) => ListView(
              padding: const EdgeInsets.only(bottom: Espaco.folgaBotao),
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x2),
                  child: Text('"Não quero ver" e "Alergia" tiram das sugestões tudo que tiver o termo no nome, '
                      'no grupo ou nos ingredientes. "Gosto" faz as receitas com o termo subirem na fila.'),
                ),
                if (s.hasData && prefs.isEmpty)
                  const ListTile(title: Text('Nenhuma preferência ainda.')),
                for (final p in prefs)
                  ListTile(
                    title: Text(p.rotulo),
                    subtitle: Text([
                      nomePreferencia(p.tipo),
                      if (a.data?[p.id] case final n?) '${n.receitas} receitas e ${n.alimentos} alimentos',
                    ].join(' · ')),
                    trailing: IconButton(
                      tooltip: 'Remover ${p.rotulo}',
                      icon: const Icon(TablerIcons.trash),
                      onPressed: () async {
                        await repo.removerPreferencia(p.id);
                        if (context.mounted) {
                          avisar(context, '${p.rotulo} removido.', desfazer: () => repo.restaurarPreferencia(p.id));
                        }
                      },
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x6, Espaco.x4, 0),
                  child: Text('Receitas em "Nunca mostrar"', style: t.titleMedium),
                ),
                StreamBuilder(
                  stream: repo.observarNuncaMostrar(),
                  builder: (context, n) => Column(children: [
                    if (n.hasData && n.data!.isEmpty) const ListTile(title: Text('Nenhuma.')),
                    for (final r in n.data ?? const <Receita>[])
                      ListTile(
                        title: Text(r.nome),
                        trailing: TextButton(
                          onPressed: () => repo.definirNuncaMostrar(r.id, false),
                          child: const Text('Mostrar de novo'),
                        ),
                      ),
                  ]),
                ),
              ],
            ),
          );
        },
      )),
    );
  }
}

class _DialogoPreferencia extends StatefulWidget {
  const _DialogoPreferencia();
  @override
  State<_DialogoPreferencia> createState() => _DialogoPreferenciaState();
}

class _DialogoPreferenciaState extends State<_DialogoPreferencia> {
  final _termo = TextEditingController();
  String _tipo = 'excluir';

  @override
  void dispose() {
    _termo.dispose();
    super.dispose();
  }

  void _ok() {
    final termo = _termo.text.trim();
    if (termo.isNotEmpty) Navigator.pop(context, (termo, _tipo));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Nova preferência'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(
            controller: _termo,
            autofocus: true,
            decoration: const InputDecoration(labelText: 'Alimento, ingrediente ou termo', hintText: 'ex.: coentro'),
            onSubmitted: (_) => _ok(),
          ),
          const SizedBox(height: Espaco.x4),
          SegmentedButton<String>(
            segments: [
              for (final t in const ['gosto', 'excluir', 'alergia'])
                ButtonSegment(value: t, label: Text(nomePreferencia(t))),
            ],
            selected: {_tipo},
            onSelectionChanged: (s) => setState(() => _tipo = s.first),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(onPressed: _ok, child: const Text('Salvar')),
        ],
      );
}

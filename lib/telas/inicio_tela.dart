import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/metas.dart';
import '../dados/pesos.dart';
import '../dados/treinos.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'comum.dart';
import 'diario_tela.dart';
import 'meta_tela.dart';
import 'peso_tela.dart';
import 'privacidade_tela.dart';
import 'treino_tela.dart';

/// Barra inferior com as abas (doc 03). Hábitos entra quando for construído
/// (fase 1, passo 4), para não mostrar aba vazia.
class PrincipalTela extends StatefulWidget {
  const PrincipalTela({super.key, required this.db});
  final Banco db;

  @override
  State<PrincipalTela> createState() => _PrincipalTelaState();
}

class _PrincipalTelaState extends State<PrincipalTela> {
  static const _alimentacao = 1, _treino = 2, _progresso = 3;
  final _dia = ValueNotifier(DateUtils.dateOnly(DateTime.now()));
  int _aba = 0;

  @override
  void dispose() {
    _dia.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: _aba, children: [
          InicioTela(db: widget.db, dia: _dia, abrirAba: (i) => setState(() => _aba = i)),
          DiarioTela(db: widget.db, dia: _dia),
          TreinoTela(db: widget.db),
          PesoTela(db: widget.db),
        ]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _aba,
          onDestinationSelected: (i) => setState(() => _aba = i),
          destinations: const [
            NavigationDestination(icon: Icon(TablerIcons.home), selectedIcon: Icon(TablerIcons.home_filled), label: 'Início'),
            NavigationDestination(
                icon: Icon(TablerIcons.tools_kitchen_2), selectedIcon: Icon(TablerIcons.tools_kitchen_2), label: 'Alimentação'),
            NavigationDestination(icon: Icon(TablerIcons.barbell), label: 'Treino'),
            NavigationDestination(
                icon: Icon(TablerIcons.chart_line), label: 'Progresso'),
          ],
        ),
      );
}

/// Início (doc 03): calorias e macros do dia contra a meta, refeições
/// registradas e último peso. Cada cartão abre a aba do setor.
class InicioTela extends StatelessWidget {
  const InicioTela({super.key, required this.db, required this.dia, required this.abrirAba});
  final Banco db;
  final ValueNotifier<DateTime> dia;
  final void Function(int aba) abrirAba;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final metas = RepositorioMetas(db);
    return Scaffold(
      appBar: AppBar(
        title: SeletorDeDia(dia: dia),
        actions: [
          IconButton(
            tooltip: 'Ajustes',
            icon: const Icon(TablerIcons.settings),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => _AjustesTela(db: db))),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => adicionarAlimento(context, db, dia.value),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Adicionar'),
      ),
      body: ValueListenableBuilder(
        valueListenable: dia,
        builder: (context, d, _) => StreamBuilder(
          stream: metas.observar(),
          builder: (context, ms) => StreamBuilder(
            stream: Diario(db).observarDia(dataLocal(d)),
            builder: (context, s) {
              final refeicoes = s.data ?? const <RefeicaoDoDia>[];
              final total = refeicoes.fold(Macros.zero, (a, r) => a + r.total);
              final meta = metaDoDia(ms.data ?? const [], dataLocal(d));
              final registradas = refeicoes.where((r) => tiposRefeicao.contains(r.refeicao.tipo)).length;
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                children: [
                  if (ms.hasData && meta == null)
                    Card(
                      color: Theme.of(context).colorScheme.surfaceContainer,
                      child: ListTile(
                        title: const Text('Defina a meta diária'),
                        subtitle: const Text('Com a meta, as barras mostram quanto falta de cada macro.'),
                        trailing: const Icon(TablerIcons.chevron_right),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                            builder: (_) => MetaTela(db: db))),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Card(
                    color: Theme.of(context).colorScheme.surfaceContainer,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => abrirAba(_PrincipalTelaState._alimentacao),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          BarrasDoDia(total: total, meta: meta),
                          const SizedBox(height: 8),
                          Text('Refeições: $registradas de ${tiposRefeicao.length}', style: t.bodyMedium),
                        ]),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _CartaoTreino(db: db, dia: d, abrir: () => abrirAba(_PrincipalTelaState._treino)),
                  const SizedBox(height: 12),
                  StreamBuilder(
                    stream: Pesos(db).observar(),
                    builder: (context, p) {
                      final ultimo = p.data?.firstOrNull;
                      return Card(
                        color: Theme.of(context).colorScheme.surfaceContainer,
                        child: ListTile(
                          title: const Text('Peso'),
                          subtitle: Text(ultimo == null
                              ? 'Nenhum registro'
                              : '${decimal(ultimo.valor)} kg · ${dataHora(ultimo.instante)}'),
                          trailing: const Icon(TablerIcons.chevron_right),
                          onTap: () => abrirAba(_PrincipalTelaState._progresso),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Treino do dia no Início: em andamento, feito hoje ou nenhum.
class _CartaoTreino extends StatelessWidget {
  const _CartaoTreino({required this.db, required this.dia, required this.abrir});
  final Banco db;
  final DateTime dia;
  final VoidCallback abrir;

  @override
  Widget build(BuildContext context) {
    final treinos = Treinos(db);
    return StreamBuilder(
      stream: treinos.observarAberta(),
      builder: (context, aberta) => StreamBuilder(
        stream: treinos.observarHistorico(limite: 10),
        builder: (context, h) {
          final doDia = (h.data ?? const <SessaoResumo>[])
              .where((s) => s.sessao.dataLocal == dataLocal(dia))
              .map((s) => s.sessao.nome)
              .toList();
          final texto = aberta.data != null
              ? '${aberta.data!.nome} em andamento'
              : doDia.isEmpty
                  ? 'Nenhum treino neste dia'
                  : 'Feito: ${doDia.join(', ')}';
          return Card(
            color: Theme.of(context).colorScheme.surfaceContainer,
            child: ListTile(
              title: const Text('Treino'),
              subtitle: Text(texto),
              trailing: const Icon(TablerIcons.chevron_right),
              onTap: aberta.data != null ? () => abrirSessao(context, db, aberta.data!.id) : abrir,
            ),
          );
        },
      ),
    );
  }
}

/// Ajustes (doc 03). Os demais itens entram com as funções deles.
class _AjustesTela extends StatelessWidget {
  const _AjustesTela({required this.db});
  final Banco db;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ajustes')),
        body: StreamBuilder(
          stream: RepositorioMetas(db).observar(),
          builder: (context, s) {
            final atual = metaDoDia(s.data ?? const [], dataLocal(DateTime.now()));
            return ListView(children: [
              ListTile(
                title: const Text('Meta diária'),
                subtitle: Text(atual == null
                    ? 'Não definida'
                    : '${formatarKcal(atual.kcal)} kcal · P ${formatarGramas(atual.proteinaG)} · '
                        'C ${formatarGramas(atual.carboidratoG)} · G ${formatarGramas(atual.gorduraG)} g'),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => MetaTela(db: db, atual: atual))),
              ),
              ListTile(
                title: const Text('Privacidade'),
                onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => const PrivacidadeTela())),
              ),
            ]);
          },
        ),
      );
}

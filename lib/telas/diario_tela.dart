import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/alimentos.dart';
import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/metas.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'adicionar_alimento_tela.dart';
import 'comum.dart';
import '../tema.dart';

/// Abre o registro de alimento e oferece "Desfazer" (doc 03, fluxo 1).
Future<void> adicionarAlimento(BuildContext context, Banco db, DateTime dia, {String? tipo}) async {
  final ids = await Navigator.of(context).push<List<String>>(MaterialPageRoute(
    builder: (_) => AdicionarAlimentoTela(
      db: db,
      dataLocal: dataLocal(dia),
      tipo: tipo ?? refeicaoPelaHora(DateTime.now()),
    ),
  ));
  if (ids != null && context.mounted) {
    avisar(context, 'Registrado.', desfazer: () => Diario(db).excluir(ids));
  }
}

/// Diário (doc 03): refeições do dia, totais, adicionar, editar, copiar.
class DiarioTela extends StatelessWidget {
  const DiarioTela({super.key, required this.db, required this.dia});
  final Banco db;
  final ValueNotifier<DateTime> dia;

  @override
  Widget build(BuildContext context) {
    final diario = Diario(db);
    // Fica dentro da aba Dieta, que tem a barra do topo (receitas_tela.dart).
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => adicionarAlimento(context, db, dia.value),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Adicionar'),
      ),
      body: ValueListenableBuilder(
        valueListenable: dia,
        builder: (context, d, _) => StreamBuilder(
          stream: RepositorioMetas(db).observar(),
          builder: (context, metas) => StreamBuilder(
            stream: diario.observarDia(dataLocal(d)),
            builder: (context, s) {
              final refeicoes = s.data ?? const <RefeicaoDoDia>[];
              final total = refeicoes.fold(Macros.zero, (t, r) => t + r.total);
              final porTipo = {for (final r in refeicoes) r.refeicao.tipo: r};
              return ListView(
                padding: EdgeInsets.fromLTRB(Espaco.x4, MediaQuery.paddingOf(context).top, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom), // folga das barras de vidro e do botão
                children: [
                  // Cartões de vidro: o fundo marmorizado não leva texto pequeno.
                  CartaoVidro(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Center(child: SeletorDeDia(dia: dia)),
                        BarrasDoDia(total: total, meta: metaDoDia(metas.data ?? const [], dataLocal(d))),
                        if (s.hasData && refeicoes.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: Espaco.x4),
                            child: Text('Nada registrado neste dia. Use o + de uma refeição ou o '
                                'botão Adicionar; a refeição sugerida segue a hora.'),
                          ),
                      ]),
                    ),
                  ),
                  for (final tipo in tiposRefeicao)
                    Padding(
                      padding: const EdgeInsets.only(top: Espaco.x3),
                      child: CartaoVidro(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Espaco.x4),
                          child: _Refeicao(db: db, dia: d, tipo: tipo, r: porTipo[tipo]),
                        ),
                      ),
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

class _Refeicao extends StatelessWidget {
  const _Refeicao({required this.db, required this.dia, required this.tipo, required this.r});
  final Banco db;
  final DateTime dia;
  final String tipo;
  final RefeicaoDoDia? r;

  Future<void> _copiar(BuildContext context, RefeicaoDoDia r, {required bool paraHoje}) async {
    DateTime? destino = DateUtils.dateOnly(DateTime.now());
    if (!paraHoje) {
      destino = await showDatePicker(
        context: context,
        initialDate: destino,
        firstDate: DateTime(2020),
        lastDate: destino.add(const Duration(days: 365)),
        helpText: 'Copiar para',
      );
    }
    if (destino == null) return;
    final ids = await Diario(db).copiarRefeicao(r, dataLocal(destino));
    if (context.mounted) {
      avisar(context, '${nomeRefeicao(tipo)} copiado para ${diaCurto(destino)}.',
          desfazer: () => Diario(db).excluir(ids));
    }
  }

  Future<void> _editar(BuildContext context, RegistroAlimento item) async {
    final diario = Diario(db);
    final repo = RepositorioAlimentos(db);
    final alimento = item.alimentoId == null ? null : await repo.porId(item.alimentoId!);
    if (!context.mounted) return;
    final ResultadoFolha? res;
    if (alimento == null) {
      // Registro rápido: só excluir.
      res = await showModalBottomSheet<ResultadoFolha>(
        context: context,
        builder: (c) => Padding(
          padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(item.nome, style: Theme.of(c).textTheme.titleLarge),
            const SizedBox(height: Espaco.x2),
            Text(resumoMacros(valoresDoRegistro(item))),
            const SizedBox(height: Espaco.x4),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(
                onPressed: () => Navigator.of(c).pop(const ResultadoFolha.excluir()),
                child: const Text('Excluir'),
              ),
            ),
          ]),
        ),
      );
    } else {
      final porcoes = await repo.porcoesDe(alimento.id);
      if (!context.mounted) return;
      res = await showModalBottomSheet<ResultadoFolha>(
        context: context,
        isScrollControlled: true,
        builder: (_) => FolhaQuantidade(alimentos: repo, alimento: alimento, porcoes: porcoes, registro: item),
      );
    }
    if (res == null) return;
    if (res.excluir) {
      await diario.excluir([item.id]);
      if (context.mounted) {
        avisar(context, '${item.nome} excluído.', desfazer: () => diario.restaurar([item.id]));
      }
    } else {
      await diario.editarQuantidade(item, res.quantidade, porcao: res.porcao);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final r = this.r;
    final hoje = DateUtils.isSameDay(dia, DateTime.now());
    return Padding(
      padding: const EdgeInsets.only(top: Espaco.x4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Expanded(
              child: Text(
                r == null ? nomeRefeicao(tipo) : '${nomeRefeicao(tipo)} · ${formatarKcal(r.total.kcal ?? 0)} kcal',
                style: t.titleMedium,
              ),
            ),
            if (r != null)
              PopupMenuButton<bool>(
                tooltip: 'Copiar ${nomeRefeicao(tipo)}',
                icon: const Icon(TablerIcons.copy),
                onSelected: (paraHoje) => _copiar(context, r, paraHoje: paraHoje),
                itemBuilder: (_) => [
                  if (!hoje) const PopupMenuItem(value: true, child: Text('Copiar para hoje')),
                  const PopupMenuItem(value: false, child: Text('Copiar para outro dia')),
                ],
              ),
            IconButton(
              tooltip: 'Adicionar em ${nomeRefeicao(tipo)}',
              icon: const Icon(TablerIcons.plus),
              onPressed: () => adicionarAlimento(context, db, dia, tipo: tipo),
            ),
          ]),
          if (r != null)
            for (final item in r.itens)
              ListTile(
                // kcal na mesma borda dos ícones de copiar e adicionar do título.
                contentPadding: const EdgeInsetsDirectional.only(end: Espaco.recuoIcone),
                title: Text(item.nome),
                subtitle: Text(_quantidade(item)),
                trailing: Text('${formatarKcal(valoresDoRegistro(item).kcal ?? 0)} kcal', style: t.bodyLarge),
                onTap: () => _editar(context, item),
              ),
        ],
      ),
    );
  }

  static String _quantidade(RegistroAlimento r) => switch (r.unidade) {
        'rapido' => 'registro rápido',
        'porcao' => '${decimal(r.quantidade, casas: r.quantidade == r.quantidade.roundToDouble() ? 0 : 1)} '
            '${r.quantidade == 1 ? 'porção' : 'porções'} · ${decimal(r.gramas, casas: 0)} g',
        final u => '${decimal(r.quantidade, casas: 0)} $u',
      };
}

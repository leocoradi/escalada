import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../tema.dart';
import 'comum.dart';
import 'meta_tela.dart';
import 'preferencias_tela.dart';

/// Primeiro uso (doc 03, revisão de UX A5): boas-vindas com o logotipo, meta
/// diária (a tela de sempre) e restrições e alergias, que dá para pular. Só
/// aparece com o banco sem meta e sem esta marca gravada.
class BoasVindasTela extends StatefulWidget {
  const BoasVindasTela({super.key, required this.db, required this.depois});
  final Banco db;

  /// A tela que substitui esta no fim (o app).
  final WidgetBuilder depois;

  static const chave = 'boas_vindas_vistas';

  /// Mostrar as boas-vindas? Não, se já foram vistas ou se já há meta (quem
  /// usava o app antes desta tela existir).
  static Future<bool> mostrar(Banco db) async =>
      await db.lerMeta(chave) == null && (await db.select(db.metas).get()).isEmpty;

  @override
  State<BoasVindasTela> createState() => _BoasVindasTelaState();
}

class _BoasVindasTelaState extends State<BoasVindasTela> {
  bool _restricoes = false;

  Future<void> _concluir() async {
    await widget.db.gravarMeta(BoasVindasTela.chave, DateTime.now().toUtc().toIso8601String());
    if (mounted) Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: widget.depois));
  }

  Future<void> _meta() async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => MetaTela(db: widget.db)));
    if (mounted) setState(() => _restricoes = true);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final escuro = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: LaminaDeVidro(
          child: ListView(padding: const EdgeInsets.all(Espaco.x6), children: [
            if (!_restricoes) ...[
              Image.asset(
                'assets/marca/escalada-vertical-${escuro ? 'escuro' : 'claro'}.png',
                height: 180,
                semanticLabel: 'Escalada',
              ),
              const SizedBox(height: Espaco.x6),
              Text('Dieta, treino e hábitos num lugar só, guardados só neste aparelho.', style: t.titleMedium),
              const SizedBox(height: Espaco.x3),
              const Text('Primeiro, a meta diária de calorias e macros. É com ela que o Início mostra quanto '
                  'falta e que as receitas acertam a porção. Dá para calcular pelos seus dados.'),
              const SizedBox(height: Espaco.x6),
              FilledButton(onPressed: _meta, child: const Text('Definir a meta')),
              const SizedBox(height: Espaco.x2),
              TextButton(onPressed: _concluir, child: const Text('Pular por agora')),
            ] else ...[
              Icon(TablerIcons.heart, size: 40, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: Espaco.x4),
              Text('Restrições e alergias', style: t.titleLarge),
              const SizedBox(height: Espaco.x3),
              const Text('Alimento que você não quer ver some das sugestões e das receitas. Alergia também avisa '
                  'antes de registrar. Dá para mudar depois em Ajustes, Preferências alimentares.'),
              const SizedBox(height: Espaco.x6),
              OutlinedButton(
                onPressed: () => Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => PreferenciasTela(db: widget.db))),
                child: const Text('Adicionar restrição ou alergia'),
              ),
              const SizedBox(height: Espaco.x2),
              FilledButton(onPressed: _concluir, child: const Text('Concluir')),
            ],
          ]),
        ),
      ),
    );
  }
}

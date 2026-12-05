import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/metas.dart';
import '../dominio/calculo_meta.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'perfil_tela.dart';
import '../tema.dart';
import 'comum.dart';

/// Definir meta diária (doc 07, Metas): calculada pelos dados do corpo ou
/// digitada, sempre editável antes de salvar. Avisa quando a kcal diverge da
/// soma 4/4/9 em mais de 5%.
class MetaTela extends StatefulWidget {
  const MetaTela({super.key, required this.db, this.atual});
  final Banco db;
  final Meta? atual;

  @override
  State<MetaTela> createState() => _MetaTelaState();
}

class _MetaTelaState extends State<MetaTela> {
  late final _c = {
    'kcal': _campo(widget.atual?.kcal),
    'p': _campo(widget.atual?.proteinaG),
    'c': _campo(widget.atual?.carboidratoG),
    'g': _campo(widget.atual?.gorduraG),
    'tol': _campo(widget.atual?.toleranciaPct ?? 10),
  };
  DateTime _inicio = DateUtils.dateOnly(DateTime.now());
  String? _erro;
  CalculoMeta? _calculo;

  Future<void> _calcular() async {
    final c = await Navigator.of(context).push<CalculoMeta>(
        MaterialPageRoute(builder: (_) => PerfilTela(db: widget.db)));
    if (c == null) return;
    setState(() {
      _calculo = c;
      _erro = null;
      _c['kcal']!.text = formatarKcal(c.meta.kcal);
      _c['p']!.text = decimal(c.meta.proteinaG, casas: 0);
      _c['c']!.text = decimal(c.meta.carboidratoG, casas: 0);
      _c['g']!.text = decimal(c.meta.gorduraG, casas: 0);
    });
  }

  // Com separador de milhar, como no resto do app; lerDecimal aceita "2.800".
  static TextEditingController _campo(double? v) =>
      TextEditingController(text: v == null ? '' : formatarInteiro(v));

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    super.dispose();
  }

  Meta? _lida() {
    final v = {for (final e in _c.entries) e.key: lerDecimal(e.value.text)};
    if (v.values.any((x) => x == null)) return null;
    return Meta(
      vigenteDesde: dataLocal(_inicio),
      kcal: v['kcal']!,
      proteinaG: v['p']!,
      carboidratoG: v['c']!,
      gorduraG: v['g']!,
      toleranciaPct: v['tol']!,
    );
  }

  Future<void> _salvar() async {
    final m = _lida();
    final erro = m == null ? 'Preencha todos os campos com números.' : m.erro;
    if (erro != null) {
      setState(() => _erro = erro);
      return;
    }
    await RepositorioMetas(widget.db).definir(m!);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final m = _lida();
    Widget numero(String k, String rotulo) => Padding(
          padding: const EdgeInsets.only(top: Espaco.x3),
          child: TextField(
            controller: _c[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: rotulo),
            onChanged: (_) => setState(() => _erro = null),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Meta diária')),
      body: LaminaDeVidro(child: ListView(
        padding: const EdgeInsets.all(Espaco.x4),
        children: [
          FilledButton.tonalIcon(
            onPressed: _calcular,
            icon: const Icon(TablerIcons.calculator),
            label: const Text('Calcular pelos meus dados'),
          ),
          if (_calculo case final c?) _Explicacao(c: c),
          numero('kcal', 'Calorias (kcal)'),
          numero('p', 'Proteína (g)'),
          numero('c', 'Carboidrato (g)'),
          numero('g', 'Gordura (g)'),
          numero('tol', 'Tolerância para "dentro da meta" (%)'),
          const SizedBox(height: Espaco.x3),
          if (m != null && m.kcal > 0)
            Text(
              m.inconsistente
                  ? 'Pelos macros, a meta dá ${formatarKcal(m.kcalPelosMacros)} kcal '
                      '(4 por g de proteína e carboidrato, 9 por g de gordura), mais de 5% '
                      'longe das ${formatarKcal(m.kcal)} kcal informadas. Dá para salvar assim.'
                  : 'Pelos macros: ${formatarKcal(m.kcalPelosMacros)} kcal.',
              style: t.bodyMedium,
            ),
          const SizedBox(height: Espaco.x3),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Vale a partir de'),
            subtitle: Text(diaCurto(_inicio)),
            trailing: const Icon(TablerIcons.calendar),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _inicio,
                firstDate: DateTime(2020),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (d != null) setState(() => _inicio = d);
            },
          ),
          Text('Metas anteriores continuam valendo para os dias antes desta data.', style: t.bodySmall),
          if (_erro != null)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x2),
              child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: Espaco.x4),
          FilledButton(onPressed: _salvar, child: const Text('Salvar meta')),
        ],
      )),
    );
  }
}

/// De onde veio cada número do cálculo (doc 07, "Cálculo da meta").
class _Explicacao extends StatelessWidget {
  const _Explicacao({required this.c});
  final CalculoMeta c;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final ajuste = c.ajuste == 0
        ? 'sem ajuste'
        : '${c.ajuste > 0 ? '+' : '−'}${formatarKcal(c.ajuste.abs())} kcal pelo objetivo';
    return Padding(
      padding: const EdgeInsets.only(top: Espaco.x3),
      child: CartaoVidro(
        child: Padding(
          padding: const EdgeInsets.all(Espaco.x4),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Gasto basal: ${formatarKcal(c.basal)} kcal (${c.formulaBasal})', style: t.bodyMedium),
            Text('Gasto do dia: ${formatarKcal(c.gastoTotal)} kcal (basal × atividade)', style: t.bodyMedium),
            Text('Meta: ${formatarKcal(c.meta.kcal)} kcal, $ajuste', style: t.bodyMedium),
            const SizedBox(height: Espaco.x2),
            Text('Estimativa. Confira o peso por 2 a 3 semanas e ajuste a meta se ele não '
                'andar no ritmo esperado. Os campos abaixo podem ser editados.', style: t.bodySmall),
            for (final a in c.avisos)
              Padding(
                padding: const EdgeInsets.only(top: Espaco.x2),
                child: Text(a, style: t.bodySmall!.copyWith(color: Theme.of(context).colorScheme.error)),
              ),
          ]),
        ),
      ),
    );
  }
}

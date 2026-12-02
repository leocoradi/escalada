import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/metas.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';

/// Definir meta diária (doc 07, Metas): kcal, macros, tolerância e data de
/// início. Avisa quando a kcal diverge da soma 4/4/9 em mais de 5%.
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

  static TextEditingController _campo(double? v) =>
      TextEditingController(text: v == null ? '' : decimal(v, casas: 0));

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
          padding: const EdgeInsets.only(top: 12),
          child: TextField(
            controller: _c[k],
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: rotulo),
            onChanged: (_) => setState(() => _erro = null),
          ),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Meta diária')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          numero('kcal', 'Calorias (kcal)'),
          numero('p', 'Proteína (g)'),
          numero('c', 'Carboidrato (g)'),
          numero('g', 'Gordura (g)'),
          numero('tol', 'Tolerância para "dentro da meta" (%)'),
          const SizedBox(height: 12),
          if (m != null && m.kcal > 0)
            Text(
              m.inconsistente
                  ? 'Pelos macros, a meta dá ${formatarKcal(m.kcalPelosMacros)} kcal '
                      '(4 por g de proteína e carboidrato, 9 por g de gordura), mais de 5% '
                      'longe das ${formatarKcal(m.kcal)} kcal informadas. Dá para salvar assim.'
                  : 'Pelos macros: ${formatarKcal(m.kcalPelosMacros)} kcal.',
              style: t.bodyMedium,
            ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Vale a partir de'),
            subtitle: Text(diaCurto(_inicio)),
            trailing: const Icon(Icons.calendar_today),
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
              padding: const EdgeInsets.only(top: 8),
              child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _salvar, child: const Text('Salvar meta')),
        ],
      ),
    );
  }
}

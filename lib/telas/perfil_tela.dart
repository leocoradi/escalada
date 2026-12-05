import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/metas.dart';
import '../dados/medidas.dart';
import '../dominio/calculo_meta.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import '../tema.dart';
import 'comum.dart';

/// Dados do corpo para calcular a meta (doc 07, "Cálculo da meta"). Escolhas
/// por toque onde a resposta é uma lista curta; número digitado onde precisa
/// de precisão. Devolve o cálculo para a tela de meta preencher os campos.
class PerfilTela extends StatefulWidget {
  const PerfilTela({super.key, required this.db});
  final Banco db;

  @override
  State<PerfilTela> createState() => _PerfilTelaState();
}

class _PerfilTelaState extends State<PerfilTela> {
  late final metas = RepositorioMetas(widget.db);
  late final pesos = RepositorioMedidas(widget.db);
  final _altura = TextEditingController();
  final _peso = TextEditingController();
  final _gordura = TextEditingController();
  Sexo? _sexo;
  DateTime? _nascimento;
  Atividade _atividade = Atividade.sedentaria;
  Objetivo _objetivo = Objetivo.manter;
  double _ritmo = 0.5;
  double? _pesoSalvo;
  String? _erro;

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final p = await metas.lerPerfil();
    final ultimo = (await pesos.observar().first).firstOrNull;
    if (!mounted) return;
    setState(() {
      if (p != null) {
        _sexo = p.sexo;
        _nascimento = DateTime.tryParse(p.nascimento);
        _altura.text = decimal(p.alturaCm, casas: 0);
        _atividade = p.atividade;
        _objetivo = p.objetivo;
        _ritmo = p.ritmoPctSemana;
        if (p.gorduraPct != null) _gordura.text = decimal(p.gorduraPct!);
      }
      if (ultimo != null) {
        _pesoSalvo = ultimo.valor;
        _peso.text = decimal(ultimo.valor);
      }
    });
  }

  @override
  void dispose() {
    _altura.dispose();
    _peso.dispose();
    _gordura.dispose();
    super.dispose();
  }

  Future<void> _calcular() async {
    final altura = lerDecimal(_altura.text);
    final peso = lerDecimal(_peso.text);
    final gordura = _gordura.text.trim().isEmpty ? null : lerDecimal(_gordura.text) ?? double.nan;
    if (_sexo == null || _nascimento == null || altura == null || peso == null) {
      setState(() => _erro = 'Preencha sexo, nascimento, altura e peso.');
      return;
    }
    final perfil = Perfil(
      sexo: _sexo!,
      nascimento: dataLocal(_nascimento!),
      alturaCm: altura,
      atividade: _atividade,
      objetivo: _objetivo,
      gorduraPct: gordura,
      ritmoPctSemana: _ritmo,
    );
    try {
      final calculo = calcularMeta(perfil, peso, DateTime.now());
      await metas.gravarPerfil(perfil);
      // Peso novo digitado aqui vira registro de peso de hoje.
      if (peso != _pesoSalvo) await pesos.registrar(peso, DateTime.now());
      if (mounted) Navigator.of(context).pop(calculo);
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    // Rótulo curto e o detalhe embaixo: rótulo longo vira dica cortada (revisão de UX, M5).
    Widget numero(TextEditingController c, String rotulo, {String? ajuda}) => Padding(
          padding: const EdgeInsets.only(top: Espaco.x3),
          child: TextField(
            controller: c,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: rotulo, helperText: ajuda, helperMaxLines: 2),
          ),
        );
    Widget titulo(String s) => Padding(
          padding: const EdgeInsets.only(top: Espaco.x6, bottom: Espaco.x2),
          child: Text(s, style: t.titleMedium),
        );

    return Scaffold(
      appBar: AppBar(title: const Text('Seus dados')),
      body: LaminaDeVidro(child: ListView(
        padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x8),
        children: [
          Text('Usados só para calcular a meta. Ficam no aparelho e no backup cifrado.', style: t.bodySmall),
          titulo('Sexo biológico'),
          SegmentedButton<Sexo>(
            segments: const [
              ButtonSegment(value: Sexo.masculino, label: Text('Masculino')),
              ButtonSegment(value: Sexo.feminino, label: Text('Feminino')),
            ],
            emptySelectionAllowed: true,
            selected: {?_sexo},
            onSelectionChanged: (s) => setState(() => _sexo = s.firstOrNull),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Data de nascimento'),
            subtitle: Text(_nascimento == null ? 'Toque para escolher' : '${diaCurto(_nascimento!)} ${_nascimento!.year}'),
            trailing: const Icon(TablerIcons.calendar),
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _nascimento ?? DateTime(1990),
                firstDate: DateTime(1920),
                lastDate: DateTime.now(),
                initialDatePickerMode: DatePickerMode.year,
              );
              if (d != null) setState(() => _nascimento = d);
            },
          ),
          numero(_altura, 'Altura (cm)'),
          numero(_peso, 'Peso (kg)'),
          numero(_gordura, '% de gordura', ajuda: 'Opcional, de bioimpedância ou DEXA'),
          titulo('Atividade no dia a dia'),
          for (final a in Atividade.values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              selected: a == _atividade,
              title: Text(a.nome),
              subtitle: Text(a.descricao),
              trailing: a == _atividade ? const Icon(TablerIcons.check) : null,
              onTap: () => setState(() => _atividade = a),
            ),
          titulo('Objetivo'),
          SegmentedButton<Objetivo>(
            segments: [
              for (final o in Objetivo.values) ButtonSegment(value: o, label: Text(o.nome)),
            ],
            selected: {_objetivo},
            onSelectionChanged: (s) => setState(() => _objetivo = s.single),
          ),
          if (_objetivo == Objetivo.perder) ...[
            titulo('Ritmo (% do peso por semana)'),
            SegmentedButton<double>(
              segments: const [
                ButtonSegment(value: 0.5, label: Text('0,5%')),
                ButtonSegment(value: 0.75, label: Text('0,75%')),
                ButtonSegment(value: 1.0, label: Text('1%')),
              ],
              selected: {_ritmo},
              onSelectionChanged: (s) => setState(() => _ritmo = s.single),
            ),
          ],
          if (_objetivo == Objetivo.ganhar)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x2),
              child: Text('Superávit de 10% sobre o gasto do dia; o alvo é ganhar 0,25 a 0,5% do peso por semana.',
                  style: t.bodySmall),
            ),
          if (_erro != null)
            Padding(
              padding: const EdgeInsets.only(top: Espaco.x4),
              child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: Espaco.x6),
          FilledButton(onPressed: _calcular, child: const Text('Calcular meta')),
        ],
      )),
    );
  }
}

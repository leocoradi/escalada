import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import 'comum.dart';
import '../dados/banco.dart';
import '../dados/medidas.dart';
import '../dominio/nutricao.dart' show formatarInteiro;
import '../util/formato.dart';
import 'progresso_graficos.dart';
import '../tema.dart';

String valorMedida(Medida m) => '${decimal(m.valor)} ${m.unidade}';

/// Abre a folha de registro ([medida] null) ou de edição. Sem [tipo] no
/// registro, a folha pergunta o tipo. Devolve true se salvou ou excluiu.
Future<bool> abrirFolhaMedida(BuildContext context, Banco db, {Medida? medida, String? tipo}) async =>
    await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FolhaMedida(repo: RepositorioMedidas(db), medida: medida, tipo: tipo),
    ) ==
    true;

/// Folha para registrar, editar ou descartar uma medida (peso, % de
/// gordura ou circunferência).
class FolhaMedida extends StatefulWidget {
  const FolhaMedida({super.key, required this.repo, this.medida, this.tipo});
  final RepositorioMedidas repo;
  final Medida? medida;
  final String? tipo;

  @override
  State<FolhaMedida> createState() => _FolhaMedidaState();
}

class _FolhaMedidaState extends State<FolhaMedida> {
  late final _valor = TextEditingController(text: widget.medida == null ? '' : decimal(widget.medida!.valor));
  late DateTime _instante = widget.medida?.instante.toLocal() ?? DateTime.now();
  late String _tipo = widget.medida?.tipo ?? widget.tipo ?? 'peso';
  String? _erro;

  bool get _novo => widget.medida == null;
  bool get _importado => !_novo && widget.medida!.origem != 'usuario';
  TipoMedida get _t => tiposMedida[_tipo]!;

  @override
  void dispose() {
    _valor.dispose();
    super.dispose();
  }

  Future<void> _escolherData() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _instante,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (d == null || !mounted) return;
    final h = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_instante));
    setState(() =>
        _instante = DateTime(d.year, d.month, d.day, h?.hour ?? _instante.hour, h?.minute ?? _instante.minute));
  }

  Future<void> _salvar() async {
    final v = lerDecimal(_valor.text);
    if (v == null || v < _t.min || v > _t.max) {
      setState(() => _erro = 'Digite um valor entre ${formatarInteiro(_t.min)} e ${formatarInteiro(_t.max)} ${_t.unidade}.');
      return;
    }
    final m = widget.medida;
    m == null ? await widget.repo.registrar(v, _instante, tipo: _tipo) : await widget.repo.editar(m, v, _instante);
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _excluir() async {
    await widget.repo.excluir(widget.medida!);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final rotulo = _t.rotulo;
    return Padding(
      // Sobe junto com o teclado.
      padding: EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _novo ? 'Registrar ${widget.tipo == null ? 'medida' : rotulo.toLowerCase()}' : (_importado ? '$rotulo importado' : 'Editar ${rotulo.toLowerCase()}'),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: Espaco.x4),
          if (_importado)
            Text('${valorMedida(widget.medida!)}, gravado por ${widget.medida!.origemApp ?? 'outro app'}. '
                'Descartar tira o registro só do Escalada; no Health Connect ele continua.')
          else ...[
            if (_novo && widget.tipo == null) ...[
              DropdownMenu<String>(
                initialSelection: _tipo,
                expandedInsets: EdgeInsets.zero,
                label: const Text('Medida'),
                onSelected: (v) => setState(() {
                  _tipo = v ?? _tipo;
                  _erro = null;
                }),
                dropdownMenuEntries: [
                  for (final MapEntry(key: k, value: t) in tiposMedida.entries) DropdownMenuEntry(value: k, label: t.rotulo),
                ],
              ),
              const SizedBox(height: Espaco.x3),
            ],
            TextField(
              controller: _valor,
              autofocus: _novo && widget.tipo != null,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: rotulo, suffixText: _t.unidade, errorText: _erro),
              onSubmitted: (_) => _salvar(),
            ),
            const SizedBox(height: Espaco.x2),
            OutlinedButton.icon(
              onPressed: _escolherData,
              icon: const Icon(TablerIcons.calendar),
              label: Text(dataHora(_instante)),
              style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
            ),
            if (tiposMedidaHc.contains(_tipo))
              Padding(
                padding: const EdgeInsets.only(top: Espaco.x2),
                child: Text('Com o Health Connect conectado, vai para lá também.',
                    style: Theme.of(context).textTheme.bodySmall),
              ),
          ],
          const SizedBox(height: Espaco.x4),
          Row(
            children: [
              if (!_novo)
                TextButton(
                  onPressed: _excluir,
                  style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error, minimumSize: const Size(64, 48)),
                  child: Text(_importado ? 'Descartar' : 'Excluir'),
                ),
              const Spacer(),
              if (!_importado) FilledButton(onPressed: _salvar, child: const Text('Salvar')),
            ],
          ),
        ],
      ),
    );
  }
}

/// Uma medida (doc 09, "Medidas"): gráfico com tabela e a lista dos
/// registros para editar.
class MedidaTela extends StatelessWidget {
  const MedidaTela({super.key, required this.db, required this.tipo});
  final Banco db;
  final String tipo;

  @override
  Widget build(BuildContext context) {
    final t = tiposMedida[tipo]!;
    return RecolheAoRolar(builder: (context, recolhido) => Scaffold(
      appBar: AppBar(title: Text(t.rotulo)),
      floatingActionButton: BotaoFlutuante(recolhido: recolhido, icone: TablerIcons.plus, rotulo: 'Registrar', aoTocar: () => abrirFolhaMedida(context, db, tipo: tipo)),
      body: LaminaDeVidro(child: StreamBuilder<List<Medida>>(
        stream: RepositorioMedidas(db).observar(tipo),
        builder: (context, snap) {
          if (estadoDeCarga([snap]) case final w?) return w;
          final lista = snap.data ?? const <Medida>[];
          final cronologica = lista.reversed.toList();
          return ListView(
            padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom),
            children: [
              if (lista.isNotEmpty)
                CartaoGrafico(
                  titulo: t.rotulo,
                  resumo: 'Último: ${valorMedida(lista.first)} em ${diaCurto(lista.first.instante.toLocal())}. '
                      '${lista.length == 1 ? '1 registro.' : '${lista.length} registros, '
                          '${sinalDecimal(lista.first.valor - lista.last.valor)} ${t.unidade} desde o primeiro.'}',
                  grafico: linhaProgresso(context, [for (final m in cronologica) (m.dataLocal, m.valor)], unidade: t.unidade),
                  colunas: ['Dia', '${t.rotulo} (${t.unidade})', 'Origem'],
                  linhas: [
                    for (final m in lista)
                      [dataHora(m.instante), decimal(m.valor), m.origem == 'usuario' ? 'app' : (m.origemApp ?? 'outro app')],
                  ],
                ),
              if (snap.hasData && lista.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: Espaco.x4),
                  child: Text('Nenhum registro ainda. Use o botão abaixo.'),
                ),
              const SizedBox(height: Espaco.x4),
              for (final m in lista)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(valorMedida(m)),
                  subtitle: Text(dataHora(m.instante) + (m.origem == 'usuario' ? '' : ' · de ${m.origemApp ?? 'outro app'}')),
                  trailing: const Icon(TablerIcons.chevron_right),
                  onTap: () => abrirFolhaMedida(context, db, medida: m),
                ),
            ],
          );
        },
      )),
    ));
  }
}

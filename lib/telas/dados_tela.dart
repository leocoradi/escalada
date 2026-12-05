import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart' show SystemNavigator;
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/chave_banco.dart';
import '../dados/exportacao.dart';
import '../dominio/progresso.dart' show Periodo;
import '../saude/health_connect.dart';
import '../util/ids.dart';
import 'comum.dart';
import '../tema.dart';

/// Ajustes > Exportar CSV (doc 04, "Exportação legível"): tipo e período,
/// com aviso de que o arquivo sai sem cifra.
class ExportarCsvTela extends StatefulWidget {
  const ExportarCsvTela({super.key, required this.db});
  final Banco db;

  @override
  State<ExportarCsvTela> createState() => _ExportarCsvTelaState();
}

class _ExportarCsvTelaState extends State<ExportarCsvTela> {
  var _tipo = TipoCsv.diario;
  var _periodo = Periodo.tudo;
  var _ocupado = false;

  Future<void> _exportar() async {
    setState(() => _ocupado = true);
    try {
      final hoje = dataLocal(DateTime.now());
      final texto = await ExportacaoCsv(widget.db).gerar(_tipo, _periodo.inicio(hoje), hoje);
      final caminho = await FilePicker.saveFile(
        fileName: 'escalada-${_tipo.arquivo}-${hoje.replaceAll('-', '')}.csv',
        bytes: utf8.encode(texto),
      );
      if (mounted) avisar(context, caminho == null ? 'Exportação cancelada.' : 'Arquivo salvo.');
    } catch (e) {
      if (mounted) avisar(context, 'Erro ao exportar: $e');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Exportar CSV')),
      body: LaminaDeVidro(child: ListView(padding: const EdgeInsets.all(Espaco.x4), children: [
        Text('Dados', style: t.titleSmall),
        const SizedBox(height: Espaco.x2),
        SegmentedButton<TipoCsv>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: TipoCsv.diario, label: Text('Diário')),
            ButtonSegment(value: TipoCsv.series, label: Text('Séries')),
            ButtonSegment(value: TipoCsv.medidas, label: Text('Medidas')),
          ],
          selected: {_tipo},
          onSelectionChanged: (s) => setState(() => _tipo = s.first),
        ),
        const SizedBox(height: Espaco.x1),
        Text(switch (_tipo) {
          TipoCsv.diario => 'Uma linha por alimento: data, refeição, quantidade, kcal e macros.',
          TipoCsv.series => 'Uma linha por série dos treinos finalizados: exercício, carga, repetições, RPE.',
          TipoCsv.medidas => 'Uma linha por registro de peso, % de gordura e circunferências.',
        }, style: t.bodySmall),
        const SizedBox(height: Espaco.x4),
        Text('Período', style: t.titleSmall),
        const SizedBox(height: Espaco.x2),
        SegmentedButton<Periodo>(
          showSelectedIcon: false,
          segments: [for (final p in Periodo.values) ButtonSegment(value: p, label: Text(p.rotulo))],
          selected: {_periodo},
          onSelectionChanged: (s) => setState(() => _periodo = s.first),
        ),
        const SizedBox(height: Espaco.x4),
        Text(
          'O CSV sai sem cifra: quem tiver o arquivo lê os dados. Separador ponto e vírgula e vírgula '
          'decimal, para abrir direto no Excel ou no Planilhas em português.',
          style: t.bodyMedium,
        ),
        const SizedBox(height: Espaco.x4),
        FilledButton(onPressed: _ocupado ? null : _exportar, child: const Text('Exportar')),
      ])),
    );
  }
}

/// Ajustes > Apagar tudo (doc 06, "Dados e ajustes"): confirmação digitada e
/// opção de apagar antes o que o app gravou no Health Connect. Depois o app
/// fecha; na próxima abertura começa vazio, com chave nova.
class ApagarTudoTela extends StatefulWidget {
  const ApagarTudoTela({super.key, required this.db});
  final Banco db;

  static const palavra = 'APAGAR';

  @override
  State<ApagarTudoTela> createState() => _ApagarTudoTelaState();
}

class _ApagarTudoTelaState extends State<ApagarTudoTela> {
  final _confirmacao = TextEditingController();
  var _healthConnect = false;
  var _ocupado = false;

  @override
  void dispose() {
    _confirmacao.dispose();
    super.dispose();
  }

  Future<void> _apagar() async {
    setState(() => _ocupado = true);
    try {
      if (_healthConnect) await ServicoHealthConnect(widget.db).apagarEnviados();
      await ChaveBanco.apagarTudo(widget.db);
      await SystemNavigator.pop();
    } catch (e) {
      if (mounted) {
        setState(() => _ocupado = false);
        avisar(context, 'Não foi possível apagar: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cores = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Apagar tudo')),
      body: LaminaDeVidro(child: ListView(padding: const EdgeInsets.all(Espaco.x4), children: [
        Text(
          'Apaga deste aparelho o diário, as metas, os treinos, os hábitos, as medidas, as receitas e as '
          'preferências, e a chave que cifra o banco. Não dá para desfazer. Os backups que você salvou '
          'continuam onde estão e podem ser restaurados depois.',
          style: t.bodyLarge,
        ),
        const SizedBox(height: Espaco.x2),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          value: _healthConnect,
          onChanged: _ocupado ? null : (v) => setState(() => _healthConnect = v ?? false),
          title: const Text('Apagar também o que o Escalada gravou no Health Connect'),
          subtitle: const Text('Peso, % de gordura, refeições, treinos e água enviados pelo app. '
              'O que veio de outros apps fica lá.'),
        ),
        const SizedBox(height: Espaco.x2),
        TextField(
          controller: _confirmacao,
          enabled: !_ocupado,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(labelText: 'Digite ${ApagarTudoTela.palavra} para confirmar'),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: Espaco.x4),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: cores.error, foregroundColor: cores.onError),
          onPressed: _ocupado || _confirmacao.text.trim() != ApagarTudoTela.palavra ? null : _apagar,
          child: const Text('Apagar tudo e fechar o app'),
        ),
      ])),
    );
  }
}

import 'package:file_picker/file_picker.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../backup/backup.dart';
import '../backup/formato_backup.dart';
import '../dados/banco.dart';
import '../tema.dart';
import '../util/formato.dart';
import 'comum.dart';

/// Backup cifrado e restauração (doc 04), em Ajustes desde a revisão de UX
/// (M8): antes ficava no menu da aba Progresso, junto dos gráficos.
class BackupTela extends StatefulWidget {
  const BackupTela({super.key, required this.db});
  final Banco db;

  @override
  State<BackupTela> createState() => _BackupTelaState();
}

class _BackupTelaState extends State<BackupTela> {
  late final backup = Backup(widget.db);
  String? _ultimoBackup;
  bool _ocupado = false;

  @override
  void initState() {
    super.initState();
    _sincronizar();
  }

  Future<void> _sincronizar() async {
    final ultimo = await widget.db.lerMeta(Backup.chaveUltimoBackup);
    if (mounted) setState(() => _ultimoBackup = ultimo);
  }

  void _avisar(String texto) {
    if (mounted) avisar(context, texto);
  }

  Future<void> _ocupar(Future<void> Function() tarefa) async {
    setState(() => _ocupado = true);
    try {
      await tarefa();
    } on BackupInvalido catch (e) {
      _avisar(e.mensagem);
    } catch (e) {
      _avisar('Erro: $e');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Backup'),
          bottom: _ocupado
              ? const PreferredSize(
                  preferredSize: Size.fromHeight(4), child: LinearProgressIndicator(semanticsLabel: 'Processando'))
              : null,
        ),
        body: LaminaDeVidro(
          child: ListView(padding: const EdgeInsets.all(Espaco.x4), children: [
            Text(_ultimoBackup == null
                ? 'Nenhum backup feito neste aparelho.'
                : 'Último backup: ${dataHora(DateTime.parse(_ultimoBackup!))}'),
            const SizedBox(height: Espaco.x2),
            const Text('O backup é um arquivo cifrado com uma senha sua. Guarde-o fora do aparelho: '
                'é ele que recupera os dados se o celular for trocado ou apagado.'),
            const SizedBox(height: Espaco.x4),
            FilledButton.icon(
              onPressed: _ocupado ? null : _exportar,
              icon: const Icon(TablerIcons.download),
              label: const Text('Exportar backup'),
            ),
            const SizedBox(height: Espaco.x2),
            OutlinedButton.icon(
              onPressed: _ocupado ? null : _restaurar,
              icon: const Icon(TablerIcons.upload),
              label: const Text('Restaurar backup'),
            ),
          ]),
        ),
      );

  Future<void> _exportar() async {
    final senha = await _pedirSenha('Senha do backup', confirmar: true);
    if (senha == null) return;
    await _ocupar(() async {
      final bytes = await backup.exportar(senha);
      final agora = DateTime.now();
      final nome = 'escalada-${agora.year}${agora.month.toString().padLeft(2, '0')}'
          '${agora.day.toString().padLeft(2, '0')}.escalada';
      // O seletor do sistema deixa escolher pasta do aparelho ou nuvem pessoal.
      final caminho = await FilePicker.saveFile(fileName: nome, bytes: bytes);
      _avisar(caminho == null ? 'Backup cancelado.' : 'Backup salvo.');
      if (caminho == null) return;
      final ultimo = DateTime.now().toUtc().toIso8601String();
      await widget.db.gravarMeta(Backup.chaveUltimoBackup, ultimo);
      if (mounted) setState(() => _ultimoBackup = ultimo);
    });
  }

  Future<void> _restaurar() async {
    final escolha = await FilePicker.pickFiles();
    if (escolha.isEmpty) return;
    final bytes = await escolha.single.readAsBytes();
    final senha = await _pedirSenha('Senha do backup');
    if (senha == null) return;
    await _ocupar(() async {
      final resumo = await backup.abrir(bytes, senha);
      if (!mounted) return;
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Restaurar backup?'),
          content: Text('Backup de ${dataHora(resumo.geradoEm)} com '
              '${resumo.pesos} peso(s). Os dados atuais serão substituídos; '
              'uma cópia deles fica guardada no app.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: const Text('Cancelar')),
            FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: const Text('Restaurar')),
          ],
        ),
      );
      if (ok != true) return;
      await backup.restaurar(resumo, senha, await getApplicationDocumentsDirectory());
      _avisar('Backup restaurado.');
      await _sincronizar();
    });
  }

  Future<String?> _pedirSenha(String titulo, {bool confirmar = false}) =>
      showDialog<String>(
        context: context,
        builder: (_) => _DialogoSenha(titulo: titulo, confirmar: confirmar),
      );
}

class _DialogoSenha extends StatefulWidget {
  const _DialogoSenha({required this.titulo, required this.confirmar});
  final String titulo;
  final bool confirmar;

  @override
  State<_DialogoSenha> createState() => _DialogoSenhaState();
}

class _DialogoSenhaState extends State<_DialogoSenha> {
  final _senha = TextEditingController();
  final _repetir = TextEditingController();
  String? _erro;

  @override
  void dispose() {
    _senha.dispose();
    _repetir.dispose();
    super.dispose();
  }

  void _ok() {
    final s = _senha.text;
    if (widget.confirmar && s.length < FormatoBackup.senhaMinima) {
      setState(() => _erro = 'Use pelo menos ${FormatoBackup.senhaMinima} caracteres.');
    } else if (widget.confirmar && s != _repetir.text) {
      setState(() => _erro = 'As senhas não são iguais.');
    } else {
      Navigator.pop(context, s);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.titulo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.confirmar)
              const Padding(
                padding: EdgeInsets.only(bottom: Espaco.x3),
                child: Text('Sem esta senha o backup não abre, e ela não pode '
                    'ser recuperada. Guarde num gerenciador de senhas.'),
              ),
            TextField(
              controller: _senha,
              obscureText: true,
              autofocus: true,
              decoration: InputDecoration(
                  labelText: 'Senha', errorText: widget.confirmar ? null : _erro),
            ),
            if (widget.confirmar) ...[
              const SizedBox(height: Espaco.x2),
              TextField(
                controller: _repetir,
                obscureText: true,
                decoration:
                    InputDecoration(labelText: 'Repita a senha', errorText: _erro),
                onSubmitted: (_) => _ok(),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(onPressed: _ok, child: const Text('Continuar')),
        ],
      );
}


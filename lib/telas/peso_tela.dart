import 'package:file_picker/file_picker.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../atualizacao/atualizador.dart';
import '../backup/backup.dart';
import '../backup/formato_backup.dart';
import '../dados/banco.dart';
import '../dados/medidas.dart';
import '../saude/health_connect.dart';
import '../util/formato.dart';
import 'codigo_barras_tela.dart';
import 'comum.dart';
import 'health_connect_tela.dart';
import 'medidas_tela.dart';
import 'privacidade_tela.dart';
import 'progresso_graficos.dart';
import '../tema.dart';

/// Aba Progresso: gráficos (doc 09), peso, Health Connect, backup e
/// atualização do app.
class PesoTela extends StatefulWidget {
  const PesoTela({super.key, required this.db});
  final Banco db;

  @override
  State<PesoTela> createState() => _PesoTelaState();
}

class _PesoTelaState extends State<PesoTela> with WidgetsBindingObserver {
  late final pesos = RepositorioMedidas(widget.db);
  late final hc = ServicoHealthConnect(widget.db);
  late final backup = Backup(widget.db);
  final atualizador = Atualizador();
  EstadoHc? _estadoHc;
  String? _ultimoBackup;
  bool _ocupado = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _sincronizar();
    _procurarAtualizacao(silencioso: true);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // A troca com o Health Connect roda na PrincipalTela; aqui só o estado.
  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) _sincronizar();
  }

  Future<void> _sincronizar() async {
    final estado = await hc.estado().catchError((_) => EstadoHc.indisponivel);
    final ultimo = await widget.db.lerMeta(Backup.chaveUltimoBackup);
    if (mounted) {
      setState(() {
        _estadoHc = estado;
        _ultimoBackup = ultimo;
      });
    }
  }

  void _avisar(String texto) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _ocupar(Future<void> Function() tarefa) async {
    setState(() => _ocupado = true);
    try {
      await tarefa();
    } on BackupInvalido catch (e) {
      _avisar(e.mensagem);
    } on FalhaAtualizacao catch (e) {
      _avisar(e.mensagem);
    } catch (e) {
      _avisar('Erro: $e');
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      extendBodyBehindAppBar: !MediaQuery.highContrastOf(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        flexibleSpace: const Vidro(),
        title: const Text('Progresso'),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Mais opções',
            onSelected: (v) => switch (v) {
              'exportar' => _exportar(),
              'restaurar' => _restaurar(),
              'atualizar' => _procurarAtualizacao(silencioso: false),
              'codigo' => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => CodigoBarrasTela(db: widget.db))),
              _ => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => const PrivacidadeTela())),
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'codigo', child: Text('Ler código de barras')),
              PopupMenuItem(value: 'exportar', child: Text('Exportar backup')),
              PopupMenuItem(value: 'restaurar', child: Text('Restaurar backup')),
              PopupMenuItem(value: 'atualizar', child: Text('Atualizar app')),
              PopupMenuItem(value: 'privacidade', child: Text('Privacidade')),
            ],
          ),
        ],
        bottom: _ocupado
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(semanticsLabel: 'Processando'))
            : null,
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null, // as abas ficam montadas juntas: tags iguais quebram a navegação
        onPressed: _ocupado ? null : () => _editar(null),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Registrar peso'),
      ),
      body: StreamBuilder<List<Medida>>(
        stream: pesos.observar(),
        builder: (context, snap) {
          if (snap.hasError) return SafeArea(child: FalhaAoLer(erro: snap.error!));
          final lista = snap.data ?? const <Medida>[];
          return ListView(
            // Espaço para o botão flutuante não cobrir o último item.
            padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2 + MediaQuery.paddingOf(context).top, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom), // folga das barras de vidro e do botão
            children: [
              GraficosProgresso(db: widget.db),
              const SizedBox(height: Espaco.x6),
              _CartaoHealthConnect(
                estado: _estadoHc,
                aoDetalhes: () => Navigator.of(context).push(MaterialPageRoute<void>(
                    builder: (_) => HealthConnectTela(db: widget.db))),
                aoConectar: () => _ocupar(() async {
                  if (_estadoHc == EstadoHc.precisaInstalar) {
                    await hc.instalar();
                  } else {
                    await hc.pedirPermissao();
                    await hc.sincronizar();
                  }
                  await _sincronizar();
                }),
              ),
              const SizedBox(height: Espaco.x2),
              Text(
                _ultimoBackup == null
                    ? 'Nenhum backup feito neste aparelho.'
                    : 'Último backup: ${dataHora(DateTime.parse(_ultimoBackup!))}',
                style: t.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: Espaco.x6),
              Text('Histórico de peso', style: t.titleLarge),
              const SizedBox(height: Espaco.x2),
              if (snap.hasData && lista.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: Espaco.x4),
                  child: Text('Nenhum peso ainda. Registre o primeiro pelo '
                      'botão abaixo; com o Health Connect conectado, ele vai '
                      'para lá também.'),
                ),
              for (final m in lista)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${decimal(m.valor)} kg', style: t.bodyLarge),
                  subtitle: Text(dataHora(m.instante) +
                      (m.origem == 'usuario' ? '' : ' · de ${m.origemApp ?? 'outro app'}')),
                  trailing: const Icon(TablerIcons.chevron_right),
                  onTap: () => _editar(m),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _editar(Medida? m) async {
    if (await abrirFolhaMedida(context, widget.db, medida: m, tipo: 'peso')) _sincronizar();
  }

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

  /// Ao abrir, procura em silêncio e avisa por snackbar. Pelo menu, diz o
  /// resultado mesmo quando não há versão nova.
  Future<void> _procurarAtualizacao({required bool silencioso}) async {
    VersaoNova? v;
    try {
      v = await atualizador.procurar();
    } catch (e) {
      if (!silencioso) _avisar('$e');
      return;
    }
    if (!mounted) return;
    if (v == null) {
      if (!silencioso) _avisar('Você já está na versão mais nova.');
      return;
    }
    final nova = v;
    if (silencioso) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Versão ${nova.nome} disponível.'),
        duration: const Duration(seconds: 10),
        persist: false,
        action: SnackBarAction(label: 'Atualizar', onPressed: () => _atualizar(nova)),
      ));
    } else {
      await _atualizar(nova);
    }
  }

  Future<void> _atualizar(VersaoNova v) async {
    // Backup antes de cada atualização (doc 04).
    final escolha = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Instalar a versão ${v.nome}?'),
        content: Text('Download de ${decimal(v.tamanho / 1048576)} MB. Faça um '
            'backup antes: se algo der errado na atualização, é ele que '
            'recupera seus dados.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancelar')),
          TextButton(
              onPressed: () => Navigator.pop(c, 'backup'),
              child: const Text('Exportar backup')),
          FilledButton(
              onPressed: () => Navigator.pop(c, 'instalar'),
              child: const Text('Instalar')),
        ],
      ),
    );
    if (escolha == 'backup') return _exportar();
    if (escolha != 'instalar') return;
    await _ocupar(() => atualizador.instalar(v));
  }

  Future<String?> _pedirSenha(String titulo, {bool confirmar = false}) =>
      showDialog<String>(
        context: context,
        builder: (_) => _DialogoSenha(titulo: titulo, confirmar: confirmar),
      );
}

class _CartaoHealthConnect extends StatelessWidget {
  const _CartaoHealthConnect({required this.estado, required this.aoConectar, required this.aoDetalhes});
  final EstadoHc? estado;
  final VoidCallback aoConectar, aoDetalhes;

  @override
  Widget build(BuildContext context) {
    final (texto, acao) = switch (estado) {
      null => ('Verificando o Health Connect…', null),
      EstadoHc.conectado => ('Conectado. Toque para ver o que é trocado.', null),
      EstadoHc.semPermissao => ('Sem permissão para trocar dados.', 'Conectar'),
      EstadoHc.precisaInstalar => (
          'O Health Connect precisa ser instalado ou atualizado.',
          'Instalar'
        ),
      EstadoHc.indisponivel => (
          'Health Connect indisponível neste aparelho. O app funciona igual.',
          null
        ),
    };
    return CartaoVidro(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: estado == EstadoHc.indisponivel || estado == null ? null : aoDetalhes,
        child: Padding(
        padding: const EdgeInsets.all(Espaco.x4),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Health Connect',
                      style: Theme.of(context).textTheme.labelMedium),
                  const SizedBox(height: Espaco.x1),
                  Text(texto),
                ],
              ),
            ),
            if (acao != null) ...[
              const SizedBox(width: Espaco.x3),
              FilledButton.tonal(onPressed: aoConectar, child: Text(acao)),
            ],
          ],
        ),
      ),
      ),
    );
  }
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


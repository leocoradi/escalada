import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

import '../atualizacao/atualizador.dart';
import '../backup/backup.dart';
import '../backup/formato_backup.dart';
import '../dados/banco.dart';
import '../dados/pesos.dart';
import '../saude/health_connect.dart';
import '../util/formato.dart';
import 'codigo_barras_tela.dart';
import 'privacidade_tela.dart';

/// Tela da fase 0: valida banco cifrado, Health Connect e backup com o peso.
/// Na fase 1 ela vira parte da aba Progresso (doc 03).
class PesoTela extends StatefulWidget {
  const PesoTela({super.key, required this.db});
  final Banco db;

  @override
  State<PesoTela> createState() => _PesoTelaState();
}

class _PesoTelaState extends State<PesoTela> with WidgetsBindingObserver {
  late final pesos = Pesos(widget.db);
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

  // Troca com o Health Connect ao abrir e ao voltar ao app (doc 02, regra 4).
  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) _sincronizar();
  }

  Future<void> _sincronizar() async {
    try {
      final importados = await hc.sincronizar();
      if (importados > 0) _avisar('$importados peso(s) importado(s) do Health Connect.');
    } catch (e) {
      _avisar('Health Connect: $e');
    }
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
      appBar: AppBar(
        title: const Text('Peso'),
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
        onPressed: _ocupado ? null : () => _editar(null),
        icon: const Icon(Icons.add),
        label: const Text('Registrar peso'),
      ),
      body: StreamBuilder<List<Medida>>(
        stream: pesos.observar(),
        builder: (context, snap) {
          final lista = snap.data ?? const <Medida>[];
          return ListView(
            // Espaço para o botão flutuante não cobrir o último item.
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
            children: [
              _CartaoHealthConnect(
                estado: _estadoHc,
                aoConectar: () => _ocupar(() async {
                  if (_estadoHc == EstadoHc.precisaInstalar) {
                    await hc.instalar();
                  } else {
                    await hc.pedirPermissao();
                  }
                  await _sincronizar();
                }),
              ),
              const SizedBox(height: 8),
              Text(
                _ultimoBackup == null
                    ? 'Nenhum backup feito neste aparelho.'
                    : 'Último backup: ${dataHora(DateTime.parse(_ultimoBackup!))}',
                style: t.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
              Text('Histórico', style: t.titleLarge),
              const SizedBox(height: 8),
              if (snap.hasData && lista.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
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
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _editar(m),
                ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _editar(Medida? m) async {
    final salvou = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => _FolhaPeso(pesos: pesos, medida: m),
    );
    if (salvou == true) _sincronizar();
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
      final ultimo = await widget.db.lerMeta(Backup.chaveUltimoBackup);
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

  /// Ao abrir, procura em silêncio (só se já houver token) e avisa por
  /// snackbar. Pelo menu, pede o token se faltar e diz o resultado.
  Future<void> _procurarAtualizacao({required bool silencioso}) async {
    if (!silencioso && (await atualizador.token()) == null) {
      if (!mounted) return;
      final t = await showDialog<String>(
          context: context, builder: (_) => const _DialogoToken());
      if (t == null || t.trim().isEmpty) return;
      await atualizador.salvarToken(t);
    }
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
  const _CartaoHealthConnect({required this.estado, required this.aoConectar});
  final EstadoHc? estado;
  final VoidCallback aoConectar;

  @override
  Widget build(BuildContext context) {
    final (texto, acao) = switch (estado) {
      null => ('Verificando o Health Connect…', null),
      EstadoHc.conectado => ('Conectado. Pesos vão e vêm do Health Connect.', null),
      EstadoHc.semPermissao => ('Sem permissão para ler e gravar peso.', 'Conectar'),
      EstadoHc.precisaInstalar => (
          'O Health Connect precisa ser instalado ou atualizado.',
          'Instalar'
        ),
      EstadoHc.indisponivel => (
          'Health Connect indisponível neste aparelho. O app funciona igual.',
          null
        ),
    };
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Health Connect',
                      style: Theme.of(context).textTheme.labelMedium),
                  const SizedBox(height: 4),
                  Text(texto),
                ],
              ),
            ),
            if (acao != null) ...[
              const SizedBox(width: 12),
              FilledButton.tonal(onPressed: aoConectar, child: Text(acao)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Folha para registrar (medida == null) ou editar/descartar um peso.
class _FolhaPeso extends StatefulWidget {
  const _FolhaPeso({required this.pesos, required this.medida});
  final Pesos pesos;
  final Medida? medida;

  @override
  State<_FolhaPeso> createState() => _FolhaPesoState();
}

class _FolhaPesoState extends State<_FolhaPeso> {
  late final _valor = TextEditingController(
      text: widget.medida == null ? '' : decimal(widget.medida!.valor));
  late DateTime _instante = widget.medida?.instante.toLocal() ?? DateTime.now();
  String? _erro;

  bool get _importado => widget.medida != null && widget.medida!.origem != 'usuario';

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
    final h = await showTimePicker(
        context: context, initialTime: TimeOfDay.fromDateTime(_instante));
    setState(() => _instante =
        DateTime(d.year, d.month, d.day, h?.hour ?? _instante.hour, h?.minute ?? _instante.minute));
  }

  Future<void> _salvar() async {
    final kg = lerDecimal(_valor.text);
    if (kg == null || kg < Pesos.faixaKg.min || kg > Pesos.faixaKg.max) {
      setState(() => _erro = 'Digite um peso entre 20 e 400 kg.');
      return;
    }
    final m = widget.medida;
    m == null
        ? await widget.pesos.registrar(kg, _instante)
        : await widget.pesos.editar(m, kg, _instante);
    if (mounted) Navigator.pop(context, true);
  }

  Future<void> _excluir() async {
    await widget.pesos.excluir(widget.medida!);
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final novo = widget.medida == null;
    return Padding(
      // Sobe junto com o teclado.
      padding: EdgeInsets.fromLTRB(
          16, 0, 16, 16 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(novo ? 'Registrar peso' : (_importado ? 'Peso importado' : 'Editar peso'),
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          if (_importado)
            Text('${decimal(widget.medida!.valor)} kg, gravado por '
                '${widget.medida!.origemApp ?? 'outro app'}. Descartar tira o '
                'peso só do Escalada; no Health Connect ele continua.')
          else ...[
            TextField(
              controller: _valor,
              autofocus: novo,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                  labelText: 'Peso', suffixText: 'kg', errorText: _erro),
              onSubmitted: (_) => _salvar(),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _escolherData,
              icon: const Icon(Icons.event),
              label: Text(dataHora(_instante)),
              style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              if (!novo)
                TextButton(
                  onPressed: _excluir,
                  style: TextButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.error,
                      minimumSize: const Size(64, 48)),
                  child: Text(_importado ? 'Descartar' : 'Excluir'),
                ),
              const Spacer(),
              if (!_importado)
                FilledButton(onPressed: _salvar, child: const Text('Salvar')),
            ],
          ),
        ],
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
                padding: EdgeInsets.only(bottom: 12),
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
              const SizedBox(height: 8),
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

class _DialogoToken extends StatefulWidget {
  const _DialogoToken();

  @override
  State<_DialogoToken> createState() => _DialogoTokenState();
}

class _DialogoTokenState extends State<_DialogoToken> {
  final _campo = TextEditingController();

  @override
  void dispose() {
    _campo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Token do GitHub'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('O app baixa as versões novas do repositório privado '
                '${Atualizador.repositorio}. Cole um token "fine-grained" com '
                'acesso só a esse repositório e permissão Contents: Read-only. '
                'Ele fica guardado no Keystore do aparelho.'),
            const SizedBox(height: 12),
            TextField(
              controller: _campo,
              obscureText: true,
              autofocus: true,
              decoration: const InputDecoration(labelText: 'Token'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, _campo.text),
              child: const Text('Salvar')),
        ],
      );
}

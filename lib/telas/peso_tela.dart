import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../atualizacao/atualizador.dart';
import '../dados/banco.dart';
import '../dados/medidas.dart';
import '../saude/health_connect.dart';
import '../util/formato.dart';
import 'backup_tela.dart';
import 'codigo_barras_tela.dart';
import 'comum.dart';
import 'health_connect_tela.dart';
import 'medidas_tela.dart';
import 'privacidade_tela.dart';
import 'progresso_graficos.dart';
import '../tema.dart';

/// Aba Progresso: gráficos (doc 09), peso, Health Connect e atualização do
/// app. O backup fica em Ajustes (revisão de UX, M8).
class PesoTela extends StatefulWidget {
  const PesoTela({super.key, required this.db});
  final Banco db;

  @override
  State<PesoTela> createState() => _PesoTelaState();
}

class _PesoTelaState extends State<PesoTela> with WidgetsBindingObserver {
  late final pesos = RepositorioMedidas(widget.db);
  late final hc = ServicoHealthConnect(widget.db);
  final atualizador = Atualizador();
  EstadoHc? _estadoHc;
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
    if (mounted) setState(() => _estadoHc = estado);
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
              'atualizar' => _procurarAtualizacao(silencioso: false),
              'codigo' => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => CodigoBarrasTela(db: widget.db))),
              _ => Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => const PrivacidadeTela())),
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'codigo', child: Text('Ler código de barras')),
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
    if (escolha == 'backup' && mounted) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => BackupTela(db: widget.db)));
      return;
    }
    if (escolha != 'instalar') return;
    await _ocupar(() => atualizador.instalar(v));
  }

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

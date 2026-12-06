import 'dart:async';
import 'dart:math' show max;

import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../backup/backup.dart';
import '../dados/banco.dart';
import '../dados/diario.dart';
import '../dados/metas.dart';
import '../dados/medidas.dart';
import '../dados/receitas.dart';
import '../dados/alimentos.dart';
import '../dados/treinos.dart';
import '../dominio/nutricao.dart';
import '../dominio/receitas.dart';
import '../saude/health_connect.dart';
import '../tema.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'comum.dart';
import 'backup_tela.dart';
import 'bloqueio.dart';
import 'dados_tela.dart';
import 'adicionar_alimento_tela.dart';
import 'diario_tela.dart';
import 'habitos_tela.dart';
import 'health_connect_tela.dart';
import 'meta_tela.dart';
import 'peso_tela.dart';
import 'preferencias_tela.dart';
import 'privacidade_tela.dart';
import 'receita_tela.dart';
import 'receitas_tela.dart';
import 'treino_tela.dart';

/// Barra inferior com as cinco abas (doc 03).
class PrincipalTela extends StatefulWidget {
  const PrincipalTela({super.key, required this.db});
  final Banco db;

  @override
  State<PrincipalTela> createState() => _PrincipalTelaState();
}

class _PrincipalTelaState extends State<PrincipalTela> with WidgetsBindingObserver {
  static const _alimentacao = 1, _treino = 2, _habitos = 3, _progresso = 4;
  final _dia = ValueNotifier(DateUtils.dateOnly(DateTime.now()));
  int _aba = 0;
  late final _hc = ServicoHealthConnect(widget.db);
  StreamSubscription<void>? _mudancas;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _trocar();
    // Registro salvo, editado ou excluído marca o vínculo como pendente; o
    // envio sai logo em seguida (doc 02, regra 4).
    _mudancas = widget.db
        .tableUpdates(TableUpdateQuery.onAllTables([widget.db.vinculosHc]))
        .listen((_) => _hc.enviarPendentes().then((_) {}, onError: (_) {}));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _mudancas?.cancel();
    _dia.dispose();
    super.dispose();
  }

  // Troca completa com o Health Connect ao abrir e ao voltar ao app (doc 02,
  // regra 4). Falha ou falta de permissão não bloqueia nada (regra 6).
  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) _trocar();
  }

  Future<void> _trocar() async {
    try {
      final r = await _hc.sincronizar();
      final partes = [
        if (r.medidas > 0) '${r.medidas} medida(s)',
        if (r.agua > 0) '${r.agua} registro(s) de água',
        if (r.sono > 0) '${r.sono} sono(s)',
      ];
      if (partes.isNotEmpty && mounted) avisar(context, 'Do Health Connect: ${partes.join(', ')}.');
    } catch (_) {
      // Sem Health Connect, o app funciona igual; o estado aparece em Ajustes.
    }
  }

  @override
  Widget build(BuildContext context) {
    // Barra de abas em cápsula de vidro, solta das bordas (doc 14, seção 6).
    // Com alto contraste ligado no Android, ela fica sólida e o conteúdo para acima dela.
    final vidro = !MediaQuery.highContrastOf(context);
    return Scaffold(
        // O conteúdo passa por baixo da barra. O Scaffold soma a altura dela
        // só ao `padding`; o botão flutuante e o aviso das telas internas usam
        // o `viewPadding`, que recebe a mesma altura para ficarem acima da barra.
        extendBody: vidro,
        body: Builder(builder: (context) {
          final mq = MediaQuery.of(context);
          return MediaQuery(
            data: mq.copyWith(
                viewPadding: mq.viewPadding.copyWith(bottom: max(mq.viewPadding.bottom, mq.padding.bottom))),
            // Recarregavel: "Tentar de novo" depois de um erro de leitura refaz a aba.
            child: IndexedStack(index: _aba, children: [
              Recarregavel(child: InicioTela(db: widget.db, dia: _dia, abrirAba: (i) => setState(() => _aba = i))),
              Recarregavel(child: AlimentacaoTela(db: widget.db, dia: _dia)),
              Recarregavel(child: TreinoTela(db: widget.db)),
              Recarregavel(child: HabitosTela(db: widget.db)),
              Recarregavel(child: PesoTela(db: widget.db)),
            ]),
          );
        }),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x1, 0, Espaco.x1, Espaco.x2),
            child: Vidro(
              capsula: true,
              // Folga para os rótulos das pontas não encostarem na curva.
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: Espaco.x1),
                child: LayoutBuilder(builder: (context, c) {
                  // Rótulos sem quebra no meio da palavra: com a fonte do sistema se
                  // couberem, senão em 100%, senão só os ícones (o nome segue no
                  // toque longo e no TalkBack). Em 360 dp com fonte 100% cabem.
                  final estilo = Theme.of(context).navigationBarTheme.labelTextStyle!.resolve({WidgetState.selected})!;
                  double largura(TextScaler escala) {
                    final p = TextPainter(textScaler: escala, textDirection: TextDirection.ltr);
                    var maior = 0.0;
                    for (final r in _rotulosAbas) {
                      maior = max(maior, (p..text = TextSpan(text: r, style: estilo)..layout()).width);
                    }
                    p.dispose();
                    return maior;
                  }
                  final porAba = c.maxWidth / _rotulosAbas.length;
                  final escala = MediaQuery.textScalerOf(context);
                  final barra = NavigationBar(
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    height: 64,
                    labelBehavior: largura(TextScaler.noScaling) <= porAba
                        ? NavigationDestinationLabelBehavior.alwaysShow
                        : NavigationDestinationLabelBehavior.alwaysHide,
                    selectedIndex: _aba,
                    onDestinationSelected: (i) => setState(() => _aba = i),
                    destinations: [
                      for (final (i, r) in _rotulosAbas.indexed)
                        NavigationDestination(icon: Icon(_iconesAbas[i]), selectedIcon: Icon(_iconesAbasEscolhida[i]), label: r),
                    ],
                  );
                  return largura(escala) <= porAba ? barra : MediaQuery.withNoTextScaling(child: barra);
                }),
              ),
            ),
          ),
        ),
      );
  }
}

const _rotulosAbas = ['Início', 'Dieta', 'Treino', 'Hábitos', 'Progresso'];
const _iconesAbas = [
  TablerIcons.home, TablerIcons.tools_kitchen_2, TablerIcons.barbell, TablerIcons.list_check, TablerIcons.chart_line, //
];
const _iconesAbasEscolhida = [
  TablerIcons.home_filled, TablerIcons.tools_kitchen_2, TablerIcons.barbell, TablerIcons.list_check, TablerIcons.chart_line, //
];

/// Início (doc 03): calorias e macros do dia contra a meta, refeições
/// registradas, treino, hábitos do dia e último peso. Cada cartão abre a aba do setor.
class InicioTela extends StatelessWidget {
  const InicioTela({super.key, required this.db, required this.dia, required this.abrirAba});
  final Banco db;
  final ValueNotifier<DateTime> dia;
  final void Function(int aba) abrirAba;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final metas = RepositorioMetas(db);
    return Scaffold(
      extendBodyBehindAppBar: !MediaQuery.highContrastOf(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        flexibleSpace: const Vidro(),
        // Mesmo topo das outras abas (revisão de UX, M1): título e, embaixo, o dia.
        title: const Text('Início'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Align(alignment: Alignment.centerLeft, child: SeletorDeDia(dia: dia)),
        ),
        actions: [
          IconButton(
            tooltip: 'Ajustes',
            icon: const Icon(TablerIcons.settings),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute<void>(
                builder: (_) => _AjustesTela(db: db))),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null, // as abas ficam montadas juntas: tags iguais quebram a navegação
        onPressed: () => adicionarAlimento(context, db, dia.value),
        icon: const Icon(TablerIcons.plus),
        label: const Text('Adicionar'),
      ),
      body: ValueListenableBuilder(
        valueListenable: dia,
        builder: (context, d, _) => StreamBuilder(
          stream: metas.observar(),
          builder: (context, ms) => StreamBuilder(
            stream: Diario(db).observarDia(dataLocal(d)),
            builder: (context, s) {
              if (estadoDeCarga([ms, s]) case final w?) return SafeArea(child: w);
              final refeicoes = s.data ?? const <RefeicaoDoDia>[];
              final total = refeicoes.fold(Macros.zero, (a, r) => a + r.total);
              final meta = metaDoDia(ms.data ?? const [], dataLocal(d));
              final registradas = refeicoes.where((r) => tiposRefeicao.contains(r.refeicao.tipo)).length;
              return ListView(
                padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2 + MediaQuery.paddingOf(context).top, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom), // folga das barras de vidro e do botão
                children: [
                  if (ms.hasData && meta == null)
                    CartaoVidro(
                      child: ListTile(
                        title: const Text('Defina a meta diária'),
                        subtitle: const Text('Com a meta, as barras mostram quanto falta de cada macro.'),
                        trailing: const Icon(TablerIcons.chevron_right),
                        onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                            builder: (_) => MetaTela(db: db))),
                      ),
                    ),
                  const SizedBox(height: Espaco.x2),
                  CartaoVidro(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => abrirAba(_PrincipalTelaState._alimentacao),
                      child: Padding(
                        padding: const EdgeInsets.all(Espaco.x4),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                          ResumoDoDia(total: total, meta: meta),
                          const SizedBox(height: Espaco.x2),
                          Text('Refeições: $registradas de ${tiposRefeicao.length}', style: t.bodyMedium),
                        ]),
                      ),
                    ),
                  ),
                  if (meta != null) _CartaoFecharDia(db: db, dia: d, meta: meta, consumido: total),
                  const SizedBox(height: Espaco.x3),
                  _CartaoTreino(db: db, dia: d, abrir: () => abrirAba(_PrincipalTelaState._treino)),
                  CartaoHabitos(db: db, dia: dataLocal(d), abrir: () => abrirAba(_PrincipalTelaState._habitos)),
                  const SizedBox(height: Espaco.x3),
                  StreamBuilder(
                    stream: RepositorioMedidas(db).observar(),
                    builder: (context, p) {
                      final ultimo = p.data?.firstOrNull;
                      return CartaoVidro(
                        child: ListTile(
                          title: const Text('Peso'),
                          subtitle: Text(ultimo == null
                              ? 'Nenhum registro'
                              : '${decimal(ultimo.valor)} kg · ${dataHora(ultimo.instante)}'),
                          trailing: const Icon(TablerIcons.chevron_right),
                          onTap: () => abrirAba(_PrincipalTelaState._progresso),
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Sugestões para fechar o dia (doc 08): até 5 alimentos com quantidade e
/// motivo. Tocar abre a folha de quantidade já com as gramas sugeridas.
class _CartaoFecharDia extends StatefulWidget {
  const _CartaoFecharDia({required this.db, required this.dia, required this.meta, required this.consumido});
  final Banco db;
  final DateTime dia;
  final Meta meta;
  final Macros consumido;

  @override
  State<_CartaoFecharDia> createState() => _CartaoFecharDiaState();
}

class _CartaoFecharDiaState extends State<_CartaoFecharDia> {
  String? _chave;
  Future<List<SugestaoAlimento>>? _futuro;

  Future<List<SugestaoAlimento>> get _sugestoes {
    final c = widget.consumido, hoje = dataLocal(widget.dia);
    final chave = [hoje, widget.meta.kcal, c.kcal, c.proteinaG, c.carboidratoG, c.gorduraG].join('|');
    if (chave != _chave) {
      _chave = chave;
      _futuro = RepositorioReceitas(widget.db)
          .sugestoesParaFecharODia(meta: widget.meta, consumido: c, hoje: hoje);
    }
    return _futuro!;
  }

  Future<void> _registrar(SugestaoAlimento s) async {
    final alimentos = RepositorioAlimentos(widget.db);
    final a = await alimentos.porId(s.alimento.id);
    if (a == null || !mounted) return;
    final porcoes = await alimentos.porcoesDe(a.id);
    if (!mounted) return;
    final r = await showModalBottomSheet<ResultadoFolha>(
      context: context,
      isScrollControlled: true,
      builder: (_) => FolhaQuantidade(
          alimentos: alimentos,
          alimento: a,
          porcoes: porcoes,
          inicial: (s.quantidade ?? s.gramas, porcoes.where((p) => p.id == s.porcao?.id).firstOrNull)),
    );
    if (r == null || r.excluir || !mounted) return;
    final diario = Diario(widget.db);
    final id = await diario.registrar(
      dataLocal: dataLocal(widget.dia),
      tipo: refeicaoPelaHora(DateTime.now()),
      alimento: a,
      quantidade: r.quantidade,
      porcao: r.porcao,
    );
    if (mounted) avisar(context, 'Registrado.', desfazer: () => diario.excluir([id]));
  }

  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: _sugestoes,
        builder: (context, s) {
          final l = s.data ?? const <SugestaoAlimento>[];
          if (l.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: Espaco.x3),
            child: CartaoVidro(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                ListTile(title: Text('Para fechar o dia', style: Theme.of(context).textTheme.titleMedium)),
                for (final x in l)
                  ListTile(
                    title: Text('${x.alimento.exibicao} · ${switch (x.porcao) {
                      final p? => '${quantidadeEmMedida(x.quantidade!, p.nome)} (${decimal(x.gramas, casas: 0)} g)',
                      null => '${decimal(x.gramas, casas: 0)} g',
                    }}'),
                    subtitle: Text('${resumoMacros(x.valores)}\n${x.motivo}'),
                    isThreeLine: true,
                    onTap: () => _registrar(x),
                  ),
              ]),
            ),
          );
        },
      );
}

/// Treino do dia no Início: em andamento, feito hoje ou nenhum.
class _CartaoTreino extends StatelessWidget {
  const _CartaoTreino({required this.db, required this.dia, required this.abrir});
  final Banco db;
  final DateTime dia;
  final VoidCallback abrir;

  @override
  Widget build(BuildContext context) {
    final treinos = Treinos(db);
    return StreamBuilder(
      stream: treinos.observarAberta(),
      builder: (context, aberta) => StreamBuilder(
        stream: treinos.observarHistorico(limite: 10),
        builder: (context, h) {
          final doDia = (h.data ?? const <SessaoResumo>[])
              .where((s) => s.sessao.dataLocal == dataLocal(dia))
              .map((s) => s.sessao.nome)
              .toList();
          final texto = aberta.data != null
              ? '${aberta.data!.nome} em andamento'
              : doDia.isEmpty
                  ? 'Nenhum treino neste dia'
                  : 'Feito: ${doDia.join(', ')}';
          return CartaoVidro(
            child: ListTile(
              title: const Text('Treino'),
              subtitle: Text(texto),
              trailing: const Icon(TablerIcons.chevron_right),
              onTap: aberta.data != null ? () => abrirSessao(context, db, aberta.data!.id) : abrir,
            ),
          );
        },
      ),
    );
  }
}

/// Ajustes (doc 03). Os demais itens entram com as funções deles.
class _AjustesTela extends StatelessWidget {
  const _AjustesTela({required this.db});
  final Banco db;

  void _abrir(BuildContext context, Widget tela) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => tela));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ajustes')),
        body: LaminaDeVidro(child: StreamBuilder(
          stream: RepositorioMetas(db).observar(),
          builder: (context, s) {
            final atual = metaDoDia(s.data ?? const [], dataLocal(DateTime.now()));
            // Grupos com título (revisão de UX, M8): a lista plana de dez itens
            // escondia o backup, que morava na aba Progresso.
            return ListView(children: [
              const _Grupo('Metas e dieta'),
              ListTile(
                leading: const Icon(TablerIcons.target),
                title: const Text('Meta diária'),
                subtitle: Text(atual == null
                    ? 'Não definida'
                    : '${formatarKcal(atual.kcal)} kcal · P ${formatarGramas(atual.proteinaG)} · '
                        'C ${formatarGramas(atual.carboidratoG)} · G ${formatarGramas(atual.gorduraG)} g'),
                onTap: () => _abrir(context, MetaTela(db: db, atual: atual)),
              ),
              ListTile(
                leading: const Icon(TablerIcons.heart),
                title: const Text('Preferências alimentares'),
                subtitle: const Text('Gosto, não quero ver e alergia'),
                onTap: () => _abrir(context, PreferenciasTela(db: db)),
              ),
              ListTile(
                leading: const Icon(TablerIcons.book),
                title: const Text('Minhas receitas'),
                onTap: () => _abrir(context, MinhasReceitasTela(db: db)),
              ),
              const _Grupo('Dados e privacidade'),
              StreamBuilder(
                stream: (db.select(db.appMeta)..where((m) => m.chave.equals(Backup.chaveUltimoBackup)))
                    .watchSingleOrNull(),
                builder: (context, u) => ListTile(
                  leading: const Icon(TablerIcons.database_export),
                  title: const Text('Backup'),
                  subtitle: Text(u.data == null
                      ? 'Nenhum backup feito neste aparelho'
                      : 'Último: ${dataHora(DateTime.parse(u.data!.valor))}'),
                  onTap: () => _abrir(context, BackupTela(db: db)),
                ),
              ),
              ListTile(
                leading: const Icon(TablerIcons.file_spreadsheet),
                title: const Text('Exportar CSV'),
                subtitle: const Text('Diário, séries ou medidas, para planilha'),
                onTap: () => _abrir(context, ExportarCsvTela(db: db)),
              ),
              ListTile(
                leading: const Icon(TablerIcons.heartbeat),
                title: const Text('Health Connect'),
                subtitle: const Text('O que é trocado e as permissões'),
                onTap: () => _abrir(context, HealthConnectTela(db: db)),
              ),
              AjusteBloqueio(db: db),
              ListTile(
                leading: const Icon(TablerIcons.shield_lock),
                title: const Text('Privacidade'),
                onTap: () => _abrir(context, const PrivacidadeTela()),
              ),
              ListTile(
                leading: Icon(TablerIcons.trash, color: Theme.of(context).colorScheme.error),
                title: Text('Apagar tudo', style: TextStyle(color: Theme.of(context).colorScheme.error)),
                subtitle: const Text('Todos os dados deste aparelho e a chave do banco'),
                onTap: () => _abrir(context, ApagarTudoTela(db: db)),
              ),
              const _Grupo('Aparência'),
              ListTile(
                leading: const Icon(TablerIcons.palette),
                title: const Text('Tema'),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: Espaco.x2),
                  child: ValueListenableBuilder(
                    valueListenable: modoTema,
                    builder: (context, modo, _) => SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: ThemeMode.system, label: Text('Sistema')),
                        ButtonSegment(value: ThemeMode.light, label: Text('Claro')),
                        ButtonSegment(value: ThemeMode.dark, label: Text('Escuro')),
                      ],
                      selected: {modo},
                      onSelectionChanged: (s) {
                        modoTema.value = s.first;
                        db.gravarMeta(chaveTema, nomesTema[s.first]!);
                      },
                    ),
                  ),
                ),
              ),
            ]);
          },
        )),
      );
}

/// Título de grupo em Ajustes.
class _Grupo extends StatelessWidget {
  const _Grupo(this.titulo);
  final String titulo;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x4, Espaco.x4, Espaco.x1),
        child: Semantics(
          header: true,
          child: Text(titulo,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.primary)),
        ),
      );
}

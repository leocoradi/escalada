import 'dart:async';

import 'package:flutter/semantics.dart' show SemanticsService;
import 'package:flutter/services.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/treinos.dart';
import '../dominio/nutricao.dart' show formatarInteiro;
import '../dominio/treino.dart';
import '../util/formato.dart';
import 'comum.dart';
import '../tema.dart';

/// Aba Treino (doc 03): treino em andamento ou "Iniciar treino", modelos e
/// histórico.
class TreinoTela extends StatelessWidget {
  const TreinoTela({super.key, required this.db});
  final Banco db;

  Future<void> _iniciar(BuildContext context, {ModeloTreino? modelo}) async {
    try {
      final id = await Treinos(db).iniciar(modelo: modelo);
      if (context.mounted) await abrirSessao(context, db, id);
    } on StateError catch (e) {
      if (context.mounted) avisar(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final treinos = Treinos(db);
    return RecolheAoRolar(builder: (context, recolhido) => Scaffold(
      extendBodyBehindAppBar: !MediaQuery.highContrastOf(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        flexibleSpace: const Vidro(),
        title: const Text('Treino'),
      ),
      floatingActionButton: StreamBuilder(
        stream: treinos.observarAberta(),
        builder: (context, s) => s.data != null
            ? BotaoFlutuante(
                recolhido: recolhido,
                icone: TablerIcons.player_play,
                rotulo: 'Continuar treino',
                aoTocar: () => abrirSessao(context, db, s.data!.id))
            : BotaoFlutuante(
                recolhido: recolhido,
                icone: TablerIcons.barbell,
                rotulo: 'Iniciar treino livre',
                aoTocar: () => _iniciar(context)),
      ),
      // Builder: o padding do topo com a barra de vidro só existe abaixo do Scaffold.
      body: Builder(builder: (context) => ListView(
        padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2 + MediaQuery.paddingOf(context).top, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom), // folga das barras de vidro e do botão
        children: [
          OutlinedButton.icon(
            onPressed: () => registrarAtividade(context, db),
            icon: const Icon(TablerIcons.run),
            label: const Text('Registrar esporte ou atividade'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
          ),
          const SizedBox(height: Espaco.x4),
          Row(children: [
            Expanded(child: Text('Modelos', style: t.titleLarge)),
            // Contornado (com fundo de vidro): texto pequeno não fica solto no mármore.
            OutlinedButton.icon(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => ModeloTela(db: db))),
              icon: const Icon(TablerIcons.plus),
              label: const Text('Novo modelo'),
            ),
          ]),
          StreamBuilder(
            stream: treinos.observarModelos(),
            builder: (context, s) {
              if (estadoDeCarga([s]) case final w?) return w;
              final l = s.data ?? const <ModeloTreino>[];
              if (s.hasData && l.isEmpty) {
                return const CartaoVidro(child: Padding(
                  padding: EdgeInsets.all(Espaco.x4),
                  child: Text('Crie um modelo com os exercícios que você repete (ex.: Treino A) '
                      'para começar com as séries prontas.'),
                ));
              }
              return CartaoVidro(child: Padding(padding: const EdgeInsets.symmetric(horizontal: Espaco.x4), child: Column(children: [
                for (final m in l)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    // O toque na linha inicia o treino; o ícone deixa isso visível.
                    leading: const Icon(TablerIcons.player_play),
                    title: Text(m.nome),
                    onTap: () => _iniciar(context, modelo: m),
                    trailing: IconButton(
                      tooltip: 'Editar ${m.nome}',
                      icon: const Icon(TablerIcons.edit),
                      onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(builder: (_) => ModeloTela(db: db, modelo: m))),
                    ),
                  ),
              ])));
            },
          ),
          const SizedBox(height: Espaco.x6),
          Text('Histórico', style: t.titleLarge),
          const SizedBox(height: Espaco.x2),
          StreamBuilder(
            stream: treinos.observarHistorico(),
            builder: (context, s) {
              if (estadoDeCarga([s]) case final w?) return w;
              final l = s.data ?? const <SessaoResumo>[];
              if (s.hasData && l.isEmpty) {
                return const CartaoVidro(child: Padding(
                  padding: EdgeInsets.all(Espaco.x4),
                  child: Text('Nenhum treino finalizado ainda.'),
                ));
              }
              return CartaoVidro(child: Padding(padding: const EdgeInsets.symmetric(horizontal: Espaco.x4), child: Column(children: [
                for (final h in l)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(h.sessao.nome),
                    subtitle: Text([
                      dataHora(h.sessao.inicio),
                      // Sessão só por tempo (ex.: 1 h de judô) não tem séries a contar.
                      if (h.temForca || h.cardio.isEmpty) '${h.seriesFeitas} séries',
                      if (h.volume > 0 || h.cardio.isEmpty) '${formatarInteiro(h.volume)} kg',
                      if (h.cardio.isNotEmpty) h.cardio,
                    ].join(' · ')),
                    trailing: IconButton(
                      tooltip: 'Excluir ${h.sessao.nome}',
                      icon: const Icon(TablerIcons.trash),
                      onPressed: () async {
                        await treinos.excluirSessao(h.sessao);
                        if (context.mounted) {
                          avisar(context, 'Excluído do histórico.',
                              desfazer: () => treinos.excluirSessao(h.sessao, restaurar: true));
                        }
                      },
                    ),
                  ),
              ])));
            },
          ),
        ],
      )),
    ));
  }
}

/// Esporte ou atividade já feita: escolhe a atividade e abre a folha com
/// duração, distância e início (doc 09, regra 12).
Future<void> registrarAtividade(BuildContext context, Banco db) async {
  final a = await Navigator.of(context)
      .push<Exercicio>(MaterialPageRoute(builder: (_) => EscolherExercicioTela(db: db, soAtividades: true)));
  if (a == null || !context.mounted) return;
  final salvou = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    builder: (_) => FolhaAtividade(treinos: Treinos(db), atividade: a),
  );
  if (salvou == true && context.mounted) avisar(context, '${a.nome} registrado.');
}

/// Duração (aceita "1h", "1h30", "45 min"), distância opcional e início.
class FolhaAtividade extends StatefulWidget {
  const FolhaAtividade({super.key, required this.treinos, required this.atividade});
  final Treinos treinos;
  final Exercicio atividade;

  @override
  State<FolhaAtividade> createState() => _FolhaAtividadeState();
}

class _FolhaAtividadeState extends State<FolhaAtividade> {
  final _duracao = TextEditingController(text: '1h');
  final _distancia = TextEditingController();
  // Início padrão: uma hora antes de agora, no minuto cheio de 5.
  DateTime _inicio = () {
    final h = DateTime.now().subtract(const Duration(hours: 1));
    return DateTime(h.year, h.month, h.day, h.hour, h.minute - h.minute % 5);
  }();
  String? _erroDuracao, _erroDistancia, _erro;

  @override
  void dispose() {
    _duracao.dispose();
    _distancia.dispose();
    super.dispose();
  }

  Future<void> _escolherInicio() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _inicio,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (d == null || !mounted) return;
    final h = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_inicio));
    setState(() => _inicio = DateTime(d.year, d.month, d.day, h?.hour ?? _inicio.hour, h?.minute ?? _inicio.minute));
  }

  Future<void> _salvar() async {
    final min = lerDuracao(_duracao.text);
    final km = _distancia.text.trim().isEmpty ? 0.0 : lerDecimal(_distancia.text);
    setState(() {
      // Número sozinho é hora, como nos hábitos: "60" passa de 24 h e cai aqui.
      _erroDuracao = min == null || min <= 0 || min > 24 * 60 ? 'Ex.: 1h, 1h30 ou 45 min, até 24 h.' : null;
      _erroDistancia = km == null || km < 0 ? 'Distância em km, ex.: 1,5.' : null;
      _erro = null;
    });
    if (_erroDuracao != null || _erroDistancia != null) return;
    try {
      await widget.treinos.registrarAtividade(
          atividade: widget.atividade,
          inicio: _inicio,
          duracaoS: (min! * 60).round(),
          distanciaM: (km! * 1000).roundToDouble());
      if (mounted) Navigator.pop(context, true);
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
        // Sobe junto com o teclado.
        padding: EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x4 + MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Registrar ${widget.atividade.nome}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: Espaco.x4),
            TextField(
              controller: _duracao,
              autofocus: true,
              decoration: InputDecoration(
                  labelText: 'Duração', helperText: 'Ex.: 1h, 1h30 ou 45 min', errorText: _erroDuracao),
            ),
            const SizedBox(height: Espaco.x2),
            TextField(
              controller: _distancia,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Distância (opcional)', suffixText: 'km', errorText: _erroDistancia),
              onSubmitted: (_) => _salvar(),
            ),
            const SizedBox(height: Espaco.x2),
            OutlinedButton.icon(
              onPressed: _escolherInicio,
              icon: const Icon(TablerIcons.calendar),
              label: Text('Início: ${dataHora(_inicio)}'),
              style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
            ),
            if (_erro != null)
              Padding(
                padding: const EdgeInsets.only(top: Espaco.x2),
                child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: Espaco.x4),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton(onPressed: _salvar, child: const Text('Salvar')),
            ),
          ],
        ),
      );
}

Future<void> abrirSessao(BuildContext context, Banco db, String sessaoId) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => SessaoTela(db: db, sessaoId: sessaoId)));

/// Sessão em andamento (doc 03, fluxo 3): séries com − e +, marcador de
/// feita, última execução como referência e cronômetro de descanso.
class SessaoTela extends StatefulWidget {
  const SessaoTela({super.key, required this.db, required this.sessaoId});
  final Banco db;
  final String sessaoId;

  @override
  State<SessaoTela> createState() => _SessaoTelaState();
}

class _SessaoTelaState extends State<SessaoTela> {
  late final treinos = Treinos(widget.db);
  late final _stream = treinos.observarSessao(widget.sessaoId);
  final _ultima = <String, String>{};
  SessaoTreino? _sessao;
  DateTime? _fimDescanso;
  bool _avisou10 = false;
  Timer? _relogio;

  @override
  void initState() {
    super.initState();
    (widget.db.select(widget.db.sessoesTreino)..where((s) => s.id.equals(widget.sessaoId)))
        .getSingle()
        .then((s) => mounted ? setState(() => _sessao = s) : null);
    // O relógio só redesenha; o tempo vem do instante guardado, então segue
    // certo se o app for para segundo plano.
    _relogio = Timer.periodic(const Duration(seconds: 1), (_) => _tique());
  }

  @override
  void dispose() {
    _relogio?.cancel();
    super.dispose();
  }

  void _tique() {
    if (!mounted) return;
    final fim = _fimDescanso;
    if (fim != null && !DateTime.now().isBefore(fim)) {
      _fimDescanso = null;
      // Aviso de fim do descanso (doc 06): vibração e som do sistema.
      HapticFeedback.vibrate();
      SystemSound.play(SystemSoundType.alert);
      _anunciar('Descanso terminado.');
    } else if (fim != null && !_avisou10 && fim.difference(DateTime.now()) <= const Duration(seconds: 10)) {
      _avisou10 = true;
      _anunciar('10 segundos de descanso.');
    }
    setState(() {});
  }

  // O relógio muda a cada segundo; o TalkBack fala só no início, aos 10 s e no
  // fim, em vez de ler cada segundo (revisão de UX, M11).
  void _anunciar(String texto) => SemanticsService.sendAnnouncement(View.of(context), texto, TextDirection.ltr);

  Future<void> _referencia(Exercicio e) async {
    if (_ultima.containsKey(e.id)) return;
    _ultima[e.id] = '';
    final s = await treinos.ultimaExecucao(e.id, exceto: widget.sessaoId);
    final r = resumoSeries(s.map(dadosDaSerie));
    if (mounted) setState(() => _ultima[e.id] = r.isEmpty ? '' : 'Última vez: $r');
  }

  Future<void> _salvar(Future<void> Function() f) async {
    try {
      await f();
    } on ArgumentError catch (e) {
      if (mounted) avisar(context, '${e.message}');
    }
  }

  Future<void> _marcar(Serie s, Exercicio e) async {
    HapticFeedback.lightImpact();
    await _salvar(() => treinos.atualizarSerie(s, concluida: !s.concluida));
    if (!s.concluida) {
      final segundos = e.descansoS ?? Treinos.descansoPadraoS;
      setState(() {
        _fimDescanso = DateTime.now().add(Duration(seconds: segundos));
        _avisou10 = segundos <= 10;
      });
      _anunciar('Descanso de ${duracaoFalada(segundos)}.');
    }
  }

  Future<void> _digitarCarga(Serie s) async {
    final v = await _pedirNumero(context, 'Carga (kg)', s.cargaKg);
    if (v == null) return;
    if (cargaPedeConfirmacao(v) && mounted) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          content: Text('${decimal(v)} kg está acima de 500 kg. Confirmar?'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Corrigir')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Confirmar')),
          ],
        ),
      );
      if (ok != true) return;
    }
    await _salvar(() => treinos.atualizarSerie(s, carga: v, limparCarga: v == 0));
  }

  Future<void> _excluir(BuildContext context, Serie s) async {
    await treinos.excluirSeries([s.id]);
    if (context.mounted) {
      avisar(context, 'Série excluída.', desfazer: () => treinos.restaurarSeries([s.id]));
    }
  }

  /// Duração em minutos (aceita "32,5") ou distância em km; 0 apaga.
  Future<void> _digitarCardio(Serie s, {required bool duracao}) async {
    final v = duracao
        ? await _pedirNumero(context, 'Duração (min)', s.duracaoS == null ? null : s.duracaoS! / 60)
        : await _pedirNumero(context, 'Distância (km)', s.distanciaM == null ? null : s.distanciaM! / 1000);
    if (v == null) return;
    await _salvar(() => duracao
        ? treinos.atualizarSerie(s, duracaoS: (v * 60).round())
        : treinos.atualizarSerie(s, distanciaM: (v * 1000).roundToDouble()));
  }

  Future<void> _adicionarExercicio() async {
    final e = await Navigator.of(context).push<Exercicio>(
        MaterialPageRoute(builder: (_) => EscolherExercicioTela(db: widget.db)));
    if (e != null) await treinos.adicionarSerie(widget.sessaoId, e.id);
  }

  Future<void> _finalizar() async {
    final r = await treinos.finalizar(widget.sessaoId);
    if (!mounted) return;
    final t = Theme.of(context).textTheme;
    await showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Treino finalizado'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (r.volume > 0 || r.cardio.isEmpty) Text('Volume: ${formatarInteiro(r.volume)} kg', style: t.bodyLarge),
          if (r.cardio.isNotEmpty) Text('Cardio: ${r.cardio}', style: t.bodyLarge),
          if (r.repsSemCarga > 0) Text('Peso corporal: ${r.repsSemCarga} repetições', style: t.bodyLarge),
          if (r.recordes.isNotEmpty) ...[
            const SizedBox(height: Espaco.x3),
            Text('Recordes', style: t.titleMedium),
            for (final MapEntry(:key, :value) in r.recordes.entries) Text('$key: ${value.join(', ')}'),
          ],
        ]),
        actions: [FilledButton(onPressed: () => Navigator.pop(c), child: const Text('Fechar'))],
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _descartar() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        content: const Text('Descartar este treino? As séries dele somem do histórico.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Voltar')),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(c).colorScheme.error, foregroundColor: Theme.of(c).colorScheme.onError),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Descartar'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await treinos.descartar(widget.sessaoId);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final inicio = _sessao?.inicio;
    final decorrido = inicio == null ? Duration.zero : DateTime.now().difference(inicio);
    final resta = _fimDescanso?.difference(DateTime.now());
    return Scaffold(
      appBar: AppBar(
        title: Text(_sessao?.nome ?? 'Treino'),
        actions: [
          Center(child: Text(_duracao(decorrido), style: t.bodyLarge)),
          PopupMenuButton<String>(
            tooltip: 'Mais opções',
            onSelected: (_) => _descartar(),
            itemBuilder: (_) => const [PopupMenuItem(value: 'descartar', child: Text('Descartar treino'))],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (resta != null)
            Material(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: ListTile(
                leading: const Icon(TablerIcons.stopwatch),
                title: Text('Descanso ${_duracao(resta, curta: true)}', style: t.bodyLarge),
                trailing: TextButton(
                    onPressed: () => setState(() => _fimDescanso = null), child: const Text('Pular')),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x2),
            child: Row(children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _adicionarExercicio,
                  icon: const Icon(TablerIcons.plus),
                  label: const Text('Exercício'),
                ),
              ),
              const SizedBox(width: Espaco.x3),
              Expanded(child: FilledButton(onPressed: _finalizar, child: const Text('Finalizar'))),
            ]),
          ),
        ]),
      ),
      body: StreamBuilder(
        stream: _stream,
        builder: (context, snap) {
          if (estadoDeCarga([snap]) case final w?) return w;
          final l = snap.data ?? const <ExercicioNaSessao>[];
          if (snap.hasData && l.isEmpty) {
            return const Padding(
              padding: EdgeInsets.all(Espaco.x4),
              child: CartaoVidro(
                child: Padding(
                  padding: EdgeInsets.all(Espaco.x6),
                  child: Text('Toque em "Exercício" para escolher o primeiro.', textAlign: TextAlign.center),
                ),
              ),
            );
          }
          // Busca uma vez por exercício a referência da última vez.
          for (final ex in l) {
            _referencia(ex.exercicio);
          }
          // Um cartão de vidro por exercício: o fundo marmorizado não leva texto pequeno.
          return ListView(
            padding: const EdgeInsets.fromLTRB(Espaco.x2, Espaco.x1, Espaco.x2, Espaco.x4),
            children: [
              for (final ex in l)
                Padding(
                  padding: const EdgeInsets.only(top: Espaco.x3),
                  child: CartaoVidro(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(Espaco.x2, Espaco.x3, Espaco.x2, 0),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(ex.exercicio.nome, style: t.titleMedium),
                if ((_ultima[ex.exercicio.id] ?? '').isNotEmpty)
                  Text(_ultima[ex.exercicio.id]!, style: t.bodySmall),
                if (ex.series.isNotEmpty && !porTempo(ex.exercicio.tipo)) _LinhaSerie.cabecalho(context),
                for (final (i, s) in ex.series.indexed)
                  if (porTempo(ex.exercicio.tipo))
                    _LinhaCardio(
                      numero: i + 1,
                      serie: s,
                      aoDigitarDuracao: () => _digitarCardio(s, duracao: true),
                      aoDigitarDistancia: () => _digitarCardio(s, duracao: false),
                      aoMarcar: () => _marcar(s, ex.exercicio),
                      aoExcluir: () => _excluir(context, s),
                    )
                  else
                    _LinhaSerie(
                  numero: i + 1,
                  serie: s,
                  aoMudarCarga: (passo) =>
                      _salvar(() => treinos.atualizarSerie(s, carga: ajustarCarga(s.cargaKg, passo))),
                  aoDigitarCarga: () => _digitarCarga(s),
                  aoMudarReps: (d) => _salvar(() => treinos.atualizarSerie(s,
                      reps: ((s.repeticoes ?? 0) + d).clamp(0, limites.repsMax))),
                  aoMarcar: () => _marcar(s, ex.exercicio),
                  aoTipo: (tipo) => _salvar(() => treinos.atualizarSerie(s, tipo: tipo)),
                  aoExcluir: () => _excluir(context, s),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => treinos.adicionarSerie(widget.sessaoId, ex.exercicio.id),
                    icon: const Icon(TablerIcons.plus),
                    label: const Text('Série'),
                  ),
                ),
                      ]),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Para o leitor de tela: 90 → "1 minuto e 30 segundos"; "01:30" soaria como hora.
String duracaoFalada(int segundos) {
  final m = segundos ~/ 60, s = segundos % 60;
  String n(int v, String um, String varios) => '$v ${v == 1 ? um : varios}';
  if (m == 0) return n(s, 'segundo', 'segundos');
  return s == 0 ? n(m, 'minuto', 'minutos') : '${n(m, 'minuto', 'minutos')} e ${n(s, 'segundo', 'segundos')}';
}

String _duracao(Duration d, {bool curta = false}) {
  String dois(int n) => n.toString().padLeft(2, '0');
  final s = d.inSeconds.clamp(0, 359999);
  final m = dois(s ~/ 60 % 60), seg = dois(s % 60);
  return curta ? '${dois(s ~/ 60)}:$seg' : '${dois(s ~/ 3600)}:$m:$seg';
}

class _LinhaSerie extends StatelessWidget {
  const _LinhaSerie({
    required this.numero,
    required this.serie,
    required this.aoMudarCarga,
    required this.aoDigitarCarga,
    required this.aoMudarReps,
    required this.aoMarcar,
    required this.aoTipo,
    required this.aoExcluir,
  });
  final int numero;
  final Serie serie;
  final void Function(double passo) aoMudarCarga;
  final VoidCallback aoDigitarCarga, aoMarcar, aoExcluir;
  final void Function(int delta) aoMudarReps;
  final void Function(String tipo) aoTipo;

  static const _passo = 2.5;
  static const _larguraNumero = 36.0, _larguraCarga = 64.0, _larguraReps = 28.0;
  static const _rotuloTipo = {'aquecimento': 'A', 'trabalho': '', 'falha': 'F'};

  static bool _cabeEmUmaLinha(double largura, double escala) =>
      largura >= _larguraNumero + 5 * 48 + (_larguraCarga + _larguraReps) * escala;

  /// Rótulos das colunas acima das séries, alinhados com a mesma conta da linha.
  /// Fora da leitura de tela: cada botão e número da linha já diz o que é.
  static Widget cabecalho(BuildContext context) {
    final estilo = Theme.of(context).textTheme.labelMedium;
    final escala = MediaQuery.textScalerOf(context).scale(16) / 16;
    Widget rotulo(String texto, double largura) =>
        SizedBox(width: largura, child: Text(texto, style: estilo, textAlign: TextAlign.center, maxLines: 1));
    return ExcludeSemantics(
      child: LayoutBuilder(builder: (context, c) {
        final umaLinha = _cabeEmUmaLinha(c.maxWidth, escala);
        return Padding(
          padding: const EdgeInsets.only(top: Espaco.x2),
          child: Row(children: [
            rotulo('Série', _larguraNumero),
            rotulo('Carga', 96 + _larguraCarga * escala),
            if (umaLinha) ...[const Spacer(), rotulo('Reps', 96 + _larguraReps * escala), const SizedBox(width: 48)],
          ]),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cargaTexto = serie.cargaKg == null ? '—' : decimal(serie.cargaKg!, casas: serie.cargaKg! % 1 == 0 ? 0 : 1);
    final reps = serie.repeticoes?.toString() ?? '—';
    // Caixas do texto crescem com a fonte do sistema, para "82,5 kg" não quebrar.
    final escala = MediaQuery.textScalerOf(context).scale(16) / 16;
    final celulaNumero = PopupMenuButton<String>(
      tooltip: 'Série $numero, ${serie.tipo}. Mudar tipo ou excluir',
      onSelected: (v) => v == 'excluir' ? aoExcluir() : aoTipo(v),
      itemBuilder: (_) => [
        for (final tipo in tiposSerie) PopupMenuItem(value: tipo, child: Text('Série de $tipo')),
        const PopupMenuItem(value: 'excluir', child: Text('Excluir série')),
      ],
      child: SizedBox(
        width: _larguraNumero,
        height: 48,
        child: Center(child: Text('$numero${_rotuloTipo[serie.tipo]}', style: t.bodyLarge)),
      ),
    );
    final carga = [
      IconButton(tooltip: 'Menos $_passo kg', icon: const Icon(TablerIcons.minus), onPressed: () => aoMudarCarga(-_passo)),
      InkWell(
        onTap: aoDigitarCarga,
        child: Semantics(
          label: 'Carga $cargaTexto quilos. Toque para digitar',
          child: ExcludeSemantics(
              child: SizedBox(
                  width: _larguraCarga * escala, height: 48, child: Center(child: Text('$cargaTexto kg', style: t.bodyLarge)))),
        ),
      ),
      IconButton(tooltip: 'Mais $_passo kg', icon: const Icon(TablerIcons.plus), onPressed: () => aoMudarCarga(_passo)),
    ];
    final repeticoes = [
      IconButton(tooltip: 'Uma repetição a menos', icon: const Icon(TablerIcons.minus), onPressed: () => aoMudarReps(-1)),
      Semantics(
        label: '$reps repetições',
        child: ExcludeSemantics(
            child: SizedBox(width: _larguraReps * escala, child: Center(child: Text(reps, style: t.bodyLarge)))),
      ),
      IconButton(tooltip: 'Uma repetição a mais', icon: const Icon(TablerIcons.plus), onPressed: () => aoMudarReps(1)),
    ];
    final feita = IconButton(
      tooltip: serie.concluida ? 'Feita. Toque para desmarcar' : 'Marcar como feita',
      isSelected: serie.concluida,
      icon: const Icon(TablerIcons.circle),
      selectedIcon: const Icon(TablerIcons.circle_check_filled),
      onPressed: aoMarcar,
    );
    // Numa linha: número, cinco botões de 48 e os dois textos. Em tela
    // estreita (360 dp) ou fonte grande não cabe: as repetições descem para
    // uma segunda linha, na coluna da carga.
    return LayoutBuilder(builder: (context, c) {
      if (_cabeEmUmaLinha(c.maxWidth, escala)) {
        return Row(children: [celulaNumero, ...carga, const Spacer(), ...repeticoes, feita]);
      }
      return Column(children: [
        Row(children: [celulaNumero, ...carga, const Spacer(), feita]),
        Row(children: [
          const SizedBox(width: _larguraNumero),
          ...repeticoes,
          const SizedBox(width: Espaco.x1),
          Flexible(child: Text('repetições', style: t.bodySmall, overflow: TextOverflow.ellipsis)),
        ]),
      ]);
    });
  }
}

/// Série de cardio ou atividade: duração e distância digitadas, sem carga nem repetições.
class _LinhaCardio extends StatelessWidget {
  const _LinhaCardio({
    required this.numero,
    required this.serie,
    required this.aoDigitarDuracao,
    required this.aoDigitarDistancia,
    required this.aoMarcar,
    required this.aoExcluir,
  });
  final int numero;
  final Serie serie;
  final VoidCallback aoDigitarDuracao, aoDigitarDistancia, aoMarcar, aoExcluir;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final tempo = serie.duracaoS == null ? '— min' : formatarTempo(serie.duracaoS!);
    final distancia = serie.distanciaM == null ? '— km' : formatarDistancia(serie.distanciaM!);
    Widget campo(String texto, String rotulo, VoidCallback aoTocar) => Expanded(
          child: InkWell(
            onTap: aoTocar,
            child: Semantics(
              label: '$rotulo $texto. Toque para digitar',
              button: true,
              child: ExcludeSemantics(child: SizedBox(height: 48, child: Center(child: Text(texto, style: t.bodyLarge)))),
            ),
          ),
        );
    return Row(children: [
      PopupMenuButton<String>(
        tooltip: 'Série $numero. Excluir',
        onSelected: (_) => aoExcluir(),
        itemBuilder: (_) => const [PopupMenuItem(value: 'excluir', child: Text('Excluir série'))],
        child: SizedBox(width: 36, height: 48, child: Center(child: Text('$numero', style: t.bodyLarge))),
      ),
      campo(tempo, 'Duração', aoDigitarDuracao),
      campo(distancia, 'Distância', aoDigitarDistancia),
      IconButton(
        tooltip: serie.concluida ? 'Feita. Toque para desmarcar' : 'Marcar como feita',
        isSelected: serie.concluida,
        icon: const Icon(TablerIcons.circle),
        selectedIcon: const Icon(TablerIcons.circle_check_filled),
        onPressed: aoMarcar,
      ),
    ]);
  }
}

Future<double?> _pedirNumero(BuildContext context, String rotulo, double? atual) {
  final c = TextEditingController(text: atual == null ? '' : decimal(atual, casas: atual % 1 == 0 ? 0 : 1));
  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      content: TextField(
        controller: c,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(labelText: rotulo),
        onSubmitted: (v) => Navigator.pop(ctx, lerDecimal(v)),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
        FilledButton(onPressed: () => Navigator.pop(ctx, lerDecimal(c.text)), child: const Text('OK')),
      ],
    ),
  ).whenComplete(c.dispose);
}

/// Escolher exercício: busca, filtro por músculo e equipamento, exercício novo.
/// Com [soAtividades], só esportes e atividades por tempo, sem os filtros.
class EscolherExercicioTela extends StatefulWidget {
  const EscolherExercicioTela({super.key, required this.db, this.soAtividades = false});
  final Banco db;
  final bool soAtividades;

  @override
  State<EscolherExercicioTela> createState() => _EscolherExercicioTelaState();
}

class _EscolherExercicioTelaState extends State<EscolherExercicioTela> {
  static const musculos = [
    'abdômen', 'adutores', 'abdutores', 'antebraços', 'bíceps', 'dorsais', 'glúteos', 'lombar',
    'meio das costas', 'ombros', 'panturrilhas', 'peitoral', 'pescoço', 'posteriores da coxa',
    'quadríceps', 'trapézio', 'tríceps',
  ];
  static const equipamentos = [
    'barra', 'barra W', 'halter', 'cabo', 'máquina', 'kettlebell', 'peso corporal', 'elástico',
    'medicine ball', 'bola suíça', 'rolo de espuma', 'outro',
  ];
  late final treinos = Treinos(widget.db);
  final _busca = TextEditingController();
  String? _musculo, _equipamento;
  late final String? _tipo = widget.soAtividades ? 'atividade' : null;
  late Future<List<Exercicio>> _resultado = treinos.buscar('', tipo: _tipo);

  @override
  void dispose() {
    _busca.dispose();
    super.dispose();
  }

  void _buscar() {
    final r = treinos.buscar(_busca.text, musculo: _musculo, equipamento: _equipamento, tipo: _tipo);
    setState(() {
      _resultado = r;
    });
  }

  Future<void> _novo() async {
    final e = await showDialog<Exercicio>(
        context: context, builder: (_) => _DialogoExercicio(treinos: treinos, tipoFixo: _tipo));
    if (e != null && mounted) Navigator.of(context).pop(e);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text(widget.soAtividades ? 'Escolher atividade' : 'Escolher exercício'),
          actions: [
            IconButton(
                tooltip: widget.soAtividades ? 'Cadastrar atividade' : 'Cadastrar exercício',
                icon: const Icon(TablerIcons.square_plus),
                onPressed: _novo),
          ],
        ),
        body: LaminaDeVidro(child: Column(children: [
          Padding(
            padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, widget.soAtividades ? Espaco.x2 : 0),
            child: TextField(
              controller: _busca,
              onChanged: (_) => _buscar(),
              decoration: InputDecoration(
                  labelText: widget.soAtividades ? 'Buscar atividade' : 'Buscar (nome, músculo, equipamento)',
                  prefixIcon: const Icon(TablerIcons.search)),
            ),
          ),
          if (!widget.soAtividades) Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x2),
            child: Row(children: [
              Expanded(
                child: DropdownButtonFormField<String?>(
                  initialValue: _musculo,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Músculo'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Todos')),
                    for (final m in musculos) DropdownMenuItem(value: m, child: Text(m)),
                  ],
                  onChanged: (v) {
                    _musculo = v;
                    _buscar();
                  },
                ),
              ),
              const SizedBox(width: Espaco.x3),
              Expanded(
                child: DropdownButtonFormField<String?>(
                  initialValue: _equipamento,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Equipamento'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('Todos')),
                    for (final e in equipamentos) DropdownMenuItem(value: e, child: Text(e)),
                  ],
                  onChanged: (v) {
                    _equipamento = v;
                    _buscar();
                  },
                ),
              ),
            ]),
          ),
          Expanded(
            child: FutureBuilder(
              future: _resultado,
              builder: (context, s) {
                if (s.hasError) return FalhaAoLer(erro: s.error!);
                final l = s.data ?? const <Exercicio>[];
                if (s.hasData && l.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(Espaco.x6),
                    child: Text('Nada encontrado. Cadastre pelo botão no topo.', textAlign: TextAlign.center),
                  );
                }
                return ListView.builder(
                  itemCount: l.length,
                  itemBuilder: (_, i) {
                    final e = l[i];
                    final detalhe = [
                      if (e.nomeOriginal != null && e.nomeOriginal != e.nome) e.nomeOriginal!,
                      if (e.musculosPrimarios.isNotEmpty) e.musculosPrimarios.replaceAll(',', ', '),
                      ?e.equipamento,
                    ].join(' · ');
                    return ListTile(
                      title: Text(e.nome),
                      subtitle: detalhe.isEmpty ? null : Text(detalhe),
                      onTap: () => Navigator.of(context).pop(e),
                      trailing: PopupMenuButton<String>(
                        tooltip: 'Opções de ${e.nome}',
                        onSelected: (v) async {
                          if (v == 'ocultar') {
                            await treinos.ajustarExercicio(e, oculto: true);
                          } else if (v == 'descanso') {
                            final atual = e.descansoS ?? Treinos.descansoPadraoS;
                            final d = await showDialog<int>(
                              context: context,
                              builder: (c) => SimpleDialog(
                                title: Text('Descanso de ${e.nome}'),
                                children: [
                                  RadioGroup<int>(
                                    groupValue: atual,
                                    onChanged: (v) => Navigator.pop(c, v),
                                    child: Column(children: [
                                      for (final seg in const [60, 90, 120, 180, 240, 300])
                                        RadioListTile<int>(
                                          value: seg,
                                          title: Text(seg < 120 ? '$seg s' : '${seg ~/ 60} min'),
                                        ),
                                    ]),
                                  ),
                                ],
                              ),
                            );
                            if (d != null) await treinos.ajustarExercicio(e, descansoS: d);
                          } else {
                            final n = await showDialog<String>(
                                context: context, builder: (_) => _DialogoTexto(titulo: 'Nome', inicial: e.nome));
                            if (n != null) await treinos.ajustarExercicio(e, nome: n);
                          }
                          _buscar();
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(value: 'renomear', child: Text('Renomear')),
                          if (!porTempo(e.tipo)) const PopupMenuItem(value: 'descanso', child: Text('Tempo de descanso')),
                          const PopupMenuItem(value: 'ocultar', child: Text('Ocultar da lista')),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ])),
      );
}

class _DialogoTexto extends StatefulWidget {
  const _DialogoTexto({required this.titulo, required this.inicial});
  final String titulo, inicial;
  @override
  State<_DialogoTexto> createState() => _DialogoTextoState();
}

class _DialogoTextoState extends State<_DialogoTexto> {
  late final _c = TextEditingController(text: widget.inicial);
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        content: TextField(
            controller: _c, autofocus: true, decoration: InputDecoration(labelText: widget.titulo)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () => _c.text.trim().isEmpty ? null : Navigator.pop(context, _c.text.trim()),
            child: const Text('Salvar'),
          ),
        ],
      );
}

/// Cadastro de exercício próprio (doc 06): nome, tipo, músculo e equipamento.
/// Com [tipoFixo] ('atividade'), só o nome.
class _DialogoExercicio extends StatefulWidget {
  const _DialogoExercicio({required this.treinos, this.tipoFixo});
  final Treinos treinos;
  final String? tipoFixo;
  @override
  State<_DialogoExercicio> createState() => _DialogoExercicioState();
}

class _DialogoExercicioState extends State<_DialogoExercicio> {
  final _nome = TextEditingController();
  late String _tipo = widget.tipoFixo ?? 'forca';
  String? _musculo, _equipamento, _erro;

  @override
  void dispose() {
    _nome.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.tipoFixo == null ? 'Novo exercício' : 'Nova atividade'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(
                controller: _nome,
                autofocus: true,
                decoration: InputDecoration(labelText: 'Nome', errorText: _erro)),
            if (widget.tipoFixo == null) ...[
              const SizedBox(height: Espaco.x3),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'forca', label: Text('Força')),
                  ButtonSegment(value: 'cardio', label: Text('Cardio')),
                  ButtonSegment(value: 'mobilidade', label: Text('Mobilidade')),
                ],
                selected: {_tipo},
                onSelectionChanged: (s) => setState(() => _tipo = s.single),
              ),
              const SizedBox(height: Espaco.x3),
              DropdownButtonFormField<String?>(
                initialValue: _musculo,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Músculo principal'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Nenhum')),
                  for (final m in _EscolherExercicioTelaState.musculos) DropdownMenuItem(value: m, child: Text(m)),
                ],
                onChanged: (v) => _musculo = v,
              ),
              const SizedBox(height: Espaco.x3),
              DropdownButtonFormField<String?>(
                initialValue: _equipamento,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Equipamento'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Nenhum')),
                  for (final e in _EscolherExercicioTelaState.equipamentos) DropdownMenuItem(value: e, child: Text(e)),
                ],
                onChanged: (v) => _equipamento = v,
              ),
            ],
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () async {
              try {
                final e = await widget.treinos.criarExercicio(
                    nome: _nome.text, tipo: _tipo, musculos: [?_musculo], equipamento: _equipamento);
                if (context.mounted) Navigator.pop(context, e);
              } on ArgumentError catch (e) {
                setState(() => _erro = '${e.message}');
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      );
}

/// Criar ou editar modelo: nome e exercícios com séries, repetições e carga alvo.
class ModeloTela extends StatefulWidget {
  const ModeloTela({super.key, required this.db, this.modelo});
  final Banco db;
  final ModeloTreino? modelo;

  @override
  State<ModeloTela> createState() => _ModeloTelaState();
}

class _Item {
  _Item(this.exercicio, {this.series = 3, this.reps, this.carga});
  final Exercicio exercicio;
  int series;
  int? reps;
  double? carga;
}

class _ModeloTelaState extends State<ModeloTela> {
  late final treinos = Treinos(widget.db);
  late final _nome = TextEditingController(text: widget.modelo?.nome ?? '');
  final _itens = <_Item>[];
  String? _erro;

  @override
  void initState() {
    super.initState();
    final m = widget.modelo;
    if (m != null) {
      treinos.itensDo(m.id).then((l) {
        if (mounted) {
          setState(() => _itens.addAll([
                for (final (i, e) in l) _Item(e, series: i.seriesPlanejadas, reps: i.repsAlvo, carga: i.cargaAlvo),
              ]));
        }
      });
    }
  }

  @override
  void dispose() {
    _nome.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    try {
      await treinos.salvarModelo(
        id: widget.modelo?.id,
        nome: _nome.text,
        itens: [for (final i in _itens) (exercicioId: i.exercicio.id, series: i.series, reps: i.reps, carga: i.carga)],
      );
      if (mounted) Navigator.of(context).pop();
    } on ArgumentError catch (e) {
      setState(() => _erro = '${e.message}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.modelo == null ? 'Novo modelo' : 'Editar modelo'),
        actions: [
          if (widget.modelo != null)
            IconButton(
              tooltip: 'Excluir modelo',
              icon: const Icon(TablerIcons.trash),
              onPressed: () async {
                await treinos.excluirModelo(widget.modelo!.id);
                if (context.mounted) Navigator.of(context).pop();
              },
            ),
        ],
      ),
      body: LaminaComAcao(
          rotulo: 'Salvar modelo',
          aoSalvar: _salvar,
          erro: _erro,
          campos: ListView(
        padding: const EdgeInsets.all(Espaco.x4),
        children: [
          TextField(controller: _nome, decoration: const InputDecoration(labelText: 'Nome (ex.: Treino A)')),
          const SizedBox(height: Espaco.x4),
          for (final (n, i) in _itens.indexed)
            CartaoVidro(
              margin: const EdgeInsets.only(bottom: Espaco.x2),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x2, Espaco.x2),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(i.exercicio.nome, style: t.titleMedium)),
                    IconButton(
                      tooltip: 'Tirar ${i.exercicio.nome}',
                      icon: const Icon(TablerIcons.trash),
                      onPressed: () => setState(() => _itens.removeAt(n)),
                    ),
                  ]),
                  Row(children: [
                    Expanded(child: _CampoInt(rotulo: 'Séries', valor: i.series, aoMudar: (v) => i.series = v ?? 3)),
                    const SizedBox(width: Espaco.x2),
                    Expanded(child: _CampoInt(rotulo: 'Repetições', valor: i.reps, aoMudar: (v) => i.reps = v)),
                    const SizedBox(width: Espaco.x2),
                    Expanded(
                      child: TextFormField(
                        initialValue: i.carga == null ? '' : decimal(i.carga!),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Carga kg'),
                        onChanged: (v) => i.carga = lerDecimal(v),
                      ),
                    ),
                  ]),
                ]),
              ),
            ),
          if (_itens.isEmpty) const Text('Adicione os exercícios na ordem em que você faz.'),
          const SizedBox(height: Espaco.x2),
          OutlinedButton.icon(
            onPressed: () async {
              final e = await Navigator.of(context).push<Exercicio>(
                  MaterialPageRoute(builder: (_) => EscolherExercicioTela(db: widget.db)));
              if (e != null) setState(() => _itens.add(_Item(e)));
            },
            icon: const Icon(TablerIcons.plus),
            label: const Text('Adicionar exercício'),
          ),
        ],
      )),
    );
  }
}

class _CampoInt extends StatelessWidget {
  const _CampoInt({required this.rotulo, required this.valor, required this.aoMudar});
  final String rotulo;
  final int? valor;
  final void Function(int?) aoMudar;

  @override
  Widget build(BuildContext context) => TextFormField(
        initialValue: valor?.toString() ?? '',
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: rotulo),
        onChanged: (v) => aoMudar(int.tryParse(v.trim())),
      );
}

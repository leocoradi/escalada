import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../dados/habitos.dart';
import '../dominio/habitos.dart';
import '../dominio/nutricao.dart';
import '../util/formato.dart';
import '../util/ids.dart';
import 'comum.dart';
import 'progresso_graficos.dart';
import '../tema.dart';

/// Ícones que o usuário escolhe para um hábito; a chave vai para o banco.
const iconesHabito = <String, IconData>{
  'agua': TablerIcons.droplet,
  'sono': TablerIcons.moon,
  'passos': TablerIcons.walk,
  'dieta': TablerIcons.salad,
  'meta': TablerIcons.target,
  'treino': TablerIcons.barbell,
  'corrida': TablerIcons.run,
  'yoga': TablerIcons.yoga,
  'fruta': TablerIcons.apple,
  'folha': TablerIcons.leaf,
  'cafe': TablerIcons.coffee,
  'livro': TablerIcons.book,
  'remedio': TablerIcons.pill,
  'coracao': TablerIcons.heart,
  'sol': TablerIcons.sun,
  'check': TablerIcons.check,
};

const _iconeDoModelo = {
  'agua': 'agua', 'sono': 'sono', 'passos': 'passos', //
  'dieta_registrada': 'dieta', 'dentro_meta': 'meta', 'treino': 'treino',
};

IconData iconeDe(Habito h) => iconesHabito[h.icone] ?? TablerIcons.check;

const _letras = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
const _nomesDias = ['segunda', 'terça', 'quarta', 'quinta', 'sexta', 'sábado', 'domingo'];
const _meses = [
  'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', //
  'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
];

String _valor(Habito h, double v, {bool unidade = true}) => switch (h.tipo) {
      'duracao' => formatarDuracao(v),
      'sim_nao' => v >= 1 ? 'feito' : 'não feito',
      _ => [
          v == v.roundToDouble() ? formatarInteiro(v) : decimal(v),
          if (unidade && (h.unidade?.isNotEmpty ?? false)) h.unidade,
        ].join(' '),
    };

/// "1.250 / 2.000 ml", "Feito" ou "2 de 3 na semana".
String progressoHabito(SituacaoHabito s, String dia) {
  final h = s.habito;
  final partes = <String>[if (s.automatico) 'Automático'];
  if (h.tipo == 'sim_nao') {
    partes.add(s.valor(dia) >= 1 ? 'Feito' : (dia == s.hoje ? 'Ainda não' : 'Não feito'));
  } else {
    final meta = s.meta(dia);
    final teto = s.dados.noMaximo ? 'no máximo ' : '';
    partes.add(meta == null ? _valor(h, s.valor(dia)) : '${_valor(h, s.valor(dia), unidade: false)} / $teto${_valor(h, meta)}');
  }
  if (s.dados.semanal) {
    final seg = segundaDe(dia);
    final feitos = [for (var i = 0; i < 7; i++) somarDias(seg, i)]
        .where((d) => s.estado(d) == EstadoDia.cumprido)
        .length;
    partes.add('$feitos de ${h.vezesSemana} na semana');
  }
  return partes.join(' · ');
}

String textoSequencia(SituacaoHabito s) {
  String n(int x) => s.dados.semanal ? '$x ${x == 1 ? 'semana' : 'semanas'}' : '$x ${x == 1 ? 'dia' : 'dias'}';
  return 'Sequência: ${n(s.seq.atual)} · melhor ${n(s.seq.melhor)}';
}

/// Símbolo e texto de cada estado: a cor nunca é a única pista (doc 13).
(IconData?, String) _simbolo(EstadoDia e) => switch (e) {
      EstadoDia.cumprido => (TablerIcons.circle_check_filled, 'cumprido'),
      EstadoDia.naoCumprido => (TablerIcons.circle_x, 'não cumprido'),
      EstadoDia.naoProgramado => (TablerIcons.minus, 'não programado'),
      EstadoDia.aberto => (TablerIcons.circle_dashed, 'em aberto'),
      EstadoDia.fora => (null, 'fora do período'),
    };

class _IconeEstado extends StatelessWidget {
  const _IconeEstado(this.estado, {this.tamanho = 20});
  final EstadoDia estado;
  final double tamanho;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    final (icone, _) = _simbolo(estado);
    return Icon(icone ?? TablerIcons.point,
        size: tamanho,
        color: switch (estado) {
          EstadoDia.cumprido => cores.primary,
          EstadoDia.naoCumprido => cores.error,
          EstadoDia.fora => cores.outlineVariant,
          _ => cores.onSurfaceVariant,
        });
  }
}

/// Semana (segunda a domingo) do [dia] em pontos com letra e símbolo.
class SemanaHabito extends StatelessWidget {
  const SemanaHabito({super.key, required this.s, required this.dia});
  final SituacaoHabito s;
  final String dia;

  @override
  Widget build(BuildContext context) {
    final seg = segundaDe(dia);
    final t = Theme.of(context).textTheme;
    return Row(children: [
      for (var i = 0; i < 7; i++)
        Expanded(
          child: Semantics(
            label: '${_nomesDias[i]}: ${_simbolo(s.estado(somarDias(seg, i))).$2}',
            excludeSemantics: true,
            child: Column(children: [
              Text(_letras[i], style: t.labelSmall),
              _IconeEstado(s.estado(somarDias(seg, i)), tamanho: 18),
            ]),
          ),
        ),
    ]);
  }
}

Future<void> registrarHabito(BuildContext context, Banco db, Habito h, String dia, {double? valor}) async {
  final v = valor ?? await showDialog<double>(context: context, builder: (_) => _DialogoValor(h));
  if (v == null || !context.mounted) return;
  final repo = RepositorioHabitos(db);
  final id = await repo.registrar(h, dataLocal: dia, valor: v);
  if (context.mounted) {
    avisar(context, '${h.nome}: +${_valor(h, v)}.', desfazer: () => repo.excluirRegistros([id]));
  }
}

/// Toque rápido do Início e da aba (doc 03, fluxo 7): marca o sim/não, soma
/// 250 ml de água (segurar abre o valor) ou abre o valor. Automático não tem
/// botão: o estado vem no subtítulo.
class AcaoRapidaHabito extends StatelessWidget {
  const AcaoRapidaHabito({super.key, required this.db, required this.s, required this.dia});
  final Banco db;
  final SituacaoHabito s;
  final String dia;

  @override
  Widget build(BuildContext context) {
    final h = s.habito;
    // Automático não tem botão: o estado vem no subtítulo (revisão de UX, M3).
    if (s.automatico) return const SizedBox.shrink();
    if (dia.compareTo(s.hoje) > 0 || dia.compareTo(s.dados.inicio) < 0) return const SizedBox.shrink();
    // Um só controle (revisão de UX, M3): círculo de 48 dp com check para sim/não
    // e anel de progresso com + para quantidade e duração.
    if (h.tipo == 'sim_nao') {
      final feito = s.valor(dia) >= 1;
      return _BotaoHabito(
        progresso: feito ? 1 : 0,
        feito: feito,
        icone: TablerIcons.check,
        rotulo: feito ? 'Desmarcar ${h.nome}' : 'Marcar ${h.nome}',
        aoTocar: () async {
          final repo = RepositorioHabitos(db);
          final ids = await repo.marcar(h, dia, !feito);
          if (context.mounted && ids.isNotEmpty) {
            avisar(context, !feito ? '${h.nome}: feito.' : '${h.nome}: desmarcado.',
                desfazer: () => !feito ? repo.excluirRegistros(ids) : repo.restaurar(ids));
          }
        },
      );
    }
    final meta = s.meta(dia);
    final agua = h.modelo == 'agua' && h.unidade == 'ml';
    return _BotaoHabito(
      progresso: meta == null || meta <= 0 ? 0 : s.valor(dia) / meta,
      feito: s.estado(dia) == EstadoDia.cumprido,
      icone: TablerIcons.plus,
      // shortcut: água soma 250 ml fixos no toque (o doc 13 pede valores
      // editáveis); tocar e segurar abre o valor exato.
      rotulo: agua ? 'Somar 250 ml em ${h.nome}' : 'Registrar ${h.nome}',
      aoTocar: () => registrarHabito(context, db, h, dia, valor: agua ? 250 : null),
      aoSegurar: agua ? () => registrarHabito(context, db, h, dia) : null,
    );
  }
}

class _BotaoHabito extends StatelessWidget {
  const _BotaoHabito(
      {required this.progresso,
      required this.feito,
      required this.icone,
      required this.rotulo,
      required this.aoTocar,
      this.aoSegurar});
  final double progresso;
  final IconData icone;
  final bool feito;
  final String rotulo;
  final VoidCallback aoTocar;
  final VoidCallback? aoSegurar;

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: rotulo,
      excludeSemantics: true,
      child: Tooltip(
        message: rotulo,
        child: SizedBox.square(
          dimension: 48,
          child: InkResponse(
            radius: 24,
            onTap: () {
              HapticFeedback.lightImpact();
              aoTocar();
            },
            onLongPress: aoSegurar,
            child: Stack(alignment: Alignment.center, children: [
              SizedBox.square(
                dimension: 40,
                child: CircularProgressIndicator(
                  value: progresso.clamp(0, 1),
                  strokeWidth: 3,
                  color: cores.primary,
                  backgroundColor: cores.surfaceContainerHighest,
                ),
              ),
              if (feito)
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(color: cores.primary, shape: BoxShape.circle),
                  child: Icon(TablerIcons.check, size: 20, color: cores.onPrimary),
                )
              else
                Icon(icone, size: 20),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Valor exato de quantidade ou duração. Duração aceita "7:30", "7,5" ou
/// "45 min", ou a hora de dormir e de acordar (doc 13, Sono).
class _DialogoValor extends StatefulWidget {
  const _DialogoValor(this.h);
  final Habito h;

  @override
  State<_DialogoValor> createState() => _DialogoValorState();
}

class _DialogoValorState extends State<_DialogoValor> {
  final _texto = TextEditingController();
  String? _erro;

  bool get _duracao => widget.h.tipo == 'duracao';

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  Future<void> _pelasHoras() async {
    final dormiu = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 23, minute: 0), helpText: 'Hora de dormir');
    if (dormiu == null || !mounted) return;
    final acordou = await showTimePicker(
        context: context, initialTime: const TimeOfDay(hour: 7, minute: 0), helpText: 'Hora de acordar');
    if (acordou == null) return;
    final min = (acordou.hour * 60 + acordou.minute - dormiu.hour * 60 - dormiu.minute) % (24 * 60);
    setState(() => _texto.text = '${min ~/ 60}:${(min % 60).toString().padLeft(2, '0')}');
  }

  void _ok() {
    final v = _duracao ? lerDuracao(_texto.text) : lerDecimal(_texto.text);
    if (v == null || v <= 0 || (_duracao && v > 24 * 60)) {
      setState(() => _erro = _duracao ? 'Ex.: 7:30, 7,5 ou 45 min, até 24 h.' : 'Informe um número maior que zero.');
      return;
    }
    Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.h.nome),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(
            controller: _texto,
            autofocus: true,
            keyboardType: _duracao ? TextInputType.datetime : const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: _duracao ? 'Duração (h:mm)' : 'Quantidade${widget.h.unidade == null ? '' : ' (${widget.h.unidade})'}',
              errorText: _erro,
            ),
            onSubmitted: (_) => _ok(),
          ),
          if (_duracao) ...[
            const SizedBox(height: Espaco.x2),
            TextButton(onPressed: _pelasHoras, child: const Text('Pela hora de dormir e de acordar')),
          ],
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          FilledButton(onPressed: _ok, child: const Text('Somar')),
        ],
      );
}

/// Hábitos programados para o dia do Início, com registro rápido.
class CartaoHabitos extends StatelessWidget {
  const CartaoHabitos({super.key, required this.db, required this.dia, required this.abrir});
  final Banco db;
  final String dia;
  final VoidCallback abrir;

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: RepositorioHabitos(db).observar(dataLocal(DateTime.now())),
        builder: (context, snap) {
          // No Início: espera em silêncio; erro aparece dentro do cartão.
          if (snap.hasError) return Card(child: FalhaAoLer(erro: snap.error!));
          final l = [
            for (final s in snap.data ?? const <SituacaoHabito>[])
              if (s.habito.arquivadoEm == null &&
                  s.estado(dia) != EstadoDia.naoProgramado &&
                  dia.compareTo(s.dados.inicio) >= 0)
                s
          ];
          if (l.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: Espaco.x3),
            child: CartaoVidro(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                ListTile(
                  title: Text('Hábitos', style: Theme.of(context).textTheme.titleMedium),
                  trailing: const Icon(TablerIcons.chevron_right),
                  onTap: abrir,
                ),
                for (final s in l)
                  ListTile(
                    leading: Icon(iconeDe(s.habito)),
                    title: Text(s.habito.nome),
                    subtitle: Text(progressoHabito(s, dia)),
                    trailing: AcaoRapidaHabito(db: db, s: s, dia: dia),
                    onLongPress: s.automatico || s.habito.tipo == 'sim_nao' || dia.compareTo(s.hoje) > 0
                        ? null
                        : () => registrarHabito(context, db, s.habito, dia),
                  ),
              ]),
            ),
          );
        },
      );
}

/// Aba Hábitos (doc 13, Exibição): lista com sequência e semana; criar do
/// zero ou por modelo; arquivados no fim.
class HabitosTela extends StatelessWidget {
  const HabitosTela({super.key, required this.db});
  final Banco db;

  Future<void> _criar(BuildContext context, String? modelo) => Navigator.of(context)
      .push(MaterialPageRoute<void>(builder: (_) => HabitoTela(db: db, modelo: modelo)));

  Future<void> _novo(BuildContext context) async {
    final escolha = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: ListView(shrinkWrap: true, children: [
          ListTile(title: Text('Novo hábito', style: Theme.of(c).textTheme.titleMedium)),
          ListTile(
            leading: const Icon(TablerIcons.pencil),
            title: const Text('Do zero'),
            onTap: () => Navigator.pop(c, ''),
          ),
          for (final m in modelosHabito)
            ListTile(
              leading: Icon(iconesHabito[_iconeDoModelo[m.modelo]]),
              title: Text(m.nome),
              subtitle: Text(m.fonte == 'automatico' ? 'Automático, pelos dados do app' : 'Modelo'),
              onTap: () => Navigator.pop(c, m.modelo),
            ),
        ]),
      ),
    );
    if (escolha == null || !context.mounted) return;
    await _criar(context, escolha.isEmpty ? null : escolha);
  }

  @override
  Widget build(BuildContext context) {
    final hoje = dataLocal(DateTime.now());
    final t = Theme.of(context).textTheme;
    return RecolheAoRolar(builder: (context, recolhido) => Scaffold(
      extendBodyBehindAppBar: !MediaQuery.highContrastOf(context),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
        flexibleSpace: const Vidro(),
        title: const Text('Hábitos'),
      ),
      floatingActionButton: BotaoFlutuante(recolhido: recolhido, icone: TablerIcons.plus, rotulo: 'Novo hábito', aoTocar: () => _novo(context)),
      body: StreamBuilder(
        stream: RepositorioHabitos(db).observar(hoje),
        builder: (context, snap) {
          if (estadoDeCarga([snap]) case final w?) return SafeArea(child: w);
          final todos = snap.data ?? const <SituacaoHabito>[];
          final ativos = [for (final s in todos) if (s.habito.arquivadoEm == null) s];
          final arquivados = [for (final s in todos) if (s.habito.arquivadoEm != null) s];
          return ListView(
            padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2 + MediaQuery.paddingOf(context).top, Espaco.x4, Espaco.folgaBotao + MediaQuery.paddingOf(context).bottom),
            children: [
              // Sem hábito, os modelos já tocáveis (revisão de UX, A5).
              if (snap.hasData && ativos.isEmpty)
                CartaoVidro(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x4, Espaco.x4, Espaco.x2),
                      child: Text('Comece por um modelo ou crie do zero pelo botão abaixo. Você define a meta.'),
                    ),
                    for (final m in modelosHabito)
                      ListTile(
                        leading: Icon(iconesHabito[_iconeDoModelo[m.modelo]]),
                        title: Text(m.nome),
                        subtitle: Text(m.fonte == 'automatico' ? 'Automático, pelos dados do app' : 'Você marca'),
                        trailing: const Icon(TablerIcons.plus),
                        onTap: () => _criar(context, m.modelo),
                      ),
                  ]),
                ),
              for (final s in ativos)
                CartaoVidro(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                        builder: (_) => HabitoDetalheTela(db: db, habitoId: s.habito.id))),
                    // Direita menor pela folga do botão do fim: o ícone dele fica a
                    // 16 da borda, como o da esquerda.
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(
                          Espaco.x4, Espaco.x3, Espaco.x4 - Espaco.recuoIcone, Espaco.x3),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Row(children: [
                          Icon(iconeDe(s.habito)),
                          const SizedBox(width: Espaco.x3),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(s.habito.nome, style: t.titleMedium),
                              Text(progressoHabito(s, hoje), style: t.bodyMedium),
                              // Sequência zerada em hábito novo é ruído (revisão de UX, M3).
                              if (s.seq.melhor > 0) Text(textoSequencia(s), style: t.bodySmall),
                            ]),
                          ),
                          AcaoRapidaHabito(db: db, s: s, dia: hoje),
                        ]),
                        const SizedBox(height: Espaco.x2),
                        // A semana começa na coluna do texto e termina na borda do conteúdo.
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: Espaco.x6 + Espaco.x3, end: Espaco.recuoIcone),
                          child: SemanaHabito(s: s, dia: hoje),
                        ),
                      ]),
                    ),
                  ),
                ),
              if (arquivados.isNotEmpty) ...[
                Padding(padding: const EdgeInsets.fromLTRB(Espaco.x2, Espaco.x6, Espaco.x2, Espaco.x1), child: Text('Arquivados', style: t.titleSmall)),
                for (final s in arquivados)
                  ListTile(
                    leading: Icon(iconeDe(s.habito)),
                    title: Text(s.habito.nome),
                    subtitle: Text('Melhor sequência: ${s.seq.melhor}'),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(
                        builder: (_) => HabitoDetalheTela(db: db, habitoId: s.habito.id))),
                    trailing: TextButton(
                      onPressed: () => RepositorioHabitos(db).arquivar(s.habito.id, false),
                      child: const Text('Reativar'),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    ));
  }
}

/// Detalhe (doc 13): calendário do mês, taxa de cumprimento, sequências e
/// os registros do dia escolhido no calendário.
class HabitoDetalheTela extends StatefulWidget {
  const HabitoDetalheTela({super.key, required this.db, required this.habitoId});
  final Banco db;
  final String habitoId;

  @override
  State<HabitoDetalheTela> createState() => _HabitoDetalheTelaState();
}

class _HabitoDetalheTelaState extends State<HabitoDetalheTela> {
  late final repo = RepositorioHabitos(widget.db);
  final hoje = dataLocal(DateTime.now());
  late String _dia = hoje;
  late String _mes = '${hoje.substring(0, 7)}-01';
  late final _stream = repo.observar(hoje);

  Future<void> _menu(String acao, SituacaoHabito s) async {
    final h = s.habito;
    switch (acao) {
      case 'editar':
        await Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => HabitoTela(db: widget.db, editar: h)));
      case 'arquivar':
        await repo.arquivar(h.id, h.arquivadoEm == null);
      case 'excluir':
        final ok = await showDialog<bool>(
          context: context,
          builder: (c) => AlertDialog(
            content: Text('Excluir "${h.nome}" e todos os registros dele? Para guardar o histórico, use Arquivar.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Voltar')),
              FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: Theme.of(c).colorScheme.error, foregroundColor: Theme.of(c).colorScheme.onError),
                onPressed: () => Navigator.pop(c, true),
                child: const Text('Excluir'),
              ),
            ],
          ),
        );
        if (ok != true) return;
        await repo.excluir(h.id);
        if (mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder(
        stream: _stream,
        builder: (context, snap) {
          final s = snap.data?.where((x) => x.habito.id == widget.habitoId).firstOrNull;
          if (s == null) return Scaffold(appBar: AppBar(), body: estadoDeCarga([snap]));
          final h = s.habito;
          final t = Theme.of(context).textTheme;
          final ano = int.parse(_mes.substring(0, 4)), mes = int.parse(_mes.substring(5, 7));
          final ultimo = somarDias('${DateTime.utc(ano, mes + 1).toIso8601String().substring(0, 7)}-01', -1);
          final tx = taxa(s.dados, s.dias, hoje, _mes, ultimo.compareTo(hoje) < 0 ? ultimo : hoje);
          final unidade = s.dados.semanal ? 'semanas' : 'dias programados';
          return Scaffold(
            appBar: AppBar(
              title: Text(h.nome),
              actions: [
                PopupMenuButton<String>(
                  onSelected: (a) => _menu(a, s),
                  itemBuilder: (_) => [
                    const PopupMenuItem(value: 'editar', child: Text('Editar')),
                    PopupMenuItem(value: 'arquivar', child: Text(h.arquivadoEm == null ? 'Arquivar' : 'Reativar')),
                    const PopupMenuItem(value: 'excluir', child: Text('Excluir')),
                  ],
                ),
              ],
            ),
            body: LaminaDeVidro(child: ListView(
              padding: EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x8 + MediaQuery.paddingOf(context).bottom),
              children: [
                Text(textoSequencia(s), style: t.titleMedium),
                if (s.automatico)
                  Padding(
                    padding: const EdgeInsets.only(top: Espaco.x1),
                    child: Text(switch (h.modelo) {
                      'dieta_registrada' => 'Automático: cumpre no dia com pelo menos um alimento registrado.',
                      'dentro_meta' => 'Automático: cumpre no dia registrado com as calorias dentro da tolerância da meta.',
                      _ => 'Automático: cumpre no dia com treino finalizado.',
                    }),
                  ),
                const SizedBox(height: Espaco.x4),
                Row(children: [
                  IconButton(
                    tooltip: 'Mês anterior',
                    icon: const Icon(TablerIcons.chevron_left),
                    onPressed: () => setState(() => _mes = '${somarDias(_mes, -1).substring(0, 7)}-01'),
                  ),
                  Expanded(child: Text('${_meses[mes - 1]} de $ano', style: t.titleSmall, textAlign: TextAlign.center)),
                  IconButton(
                    tooltip: 'Próximo mês',
                    icon: const Icon(TablerIcons.chevron_right),
                    onPressed: ultimo.compareTo(hoje) >= 0
                        ? null
                        : () => setState(() => _mes = '${somarDias(ultimo, 1).substring(0, 7)}-01'),
                  ),
                ]),
                Text(
                  tx.programados == 0
                      ? 'Ainda não há ${s.dados.semanal ? 'semanas fechadas' : 'dias fechados'} neste mês.'
                      : 'Cumprido em ${tx.cumpridos} de ${tx.programados} $unidade '
                          '(${formatarPct(tx.cumpridos.toDouble(), tx.programados.toDouble())}).',
                  style: t.bodyMedium,
                ),
                const SizedBox(height: Espaco.x2),
                _Calendario(s: s, mes: _mes, ultimo: ultimo, selecionado: _dia, escolher: (d) => setState(() => _dia = d)),
                if (h.tipo != 'sim_nao') ...[
                  const SizedBox(height: Espaco.x4),
                  _graficoDoMes(context, s, ultimo.compareTo(hoje) < 0 ? ultimo : hoje),
                ],
                const SizedBox(height: Espaco.x4),
                Row(children: [
                  Expanded(
                    child: Text('${diaCurto(DateTime.parse(_dia))} · ${progressoHabito(s, _dia)}', style: t.titleSmall),
                  ),
                  AcaoRapidaHabito(db: widget.db, s: s, dia: _dia),
                ]),
                if (!s.automatico && h.tipo != 'sim_nao')
                  StreamBuilder(
                    stream: repo.observarDoDia(h.id, _dia),
                    builder: (context, r) => Column(children: [
                      for (final x in r.data ?? const <RegistroHabito>[])
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(_valor(h, x.valor)),
                          subtitle: Text(dataHora(x.instante)),
                          trailing: IconButton(
                            tooltip: 'Excluir registro',
                            icon: const Icon(TablerIcons.trash),
                            onPressed: () async {
                              await repo.excluirRegistros([x.id]);
                              if (context.mounted) {
                                avisar(context, 'Registro excluído.', desfazer: () => repo.restaurar([x.id]));
                              }
                            },
                          ),
                        ),
                    ]),
                  ),
              ],
            )),
          );
        },
      );

  /// Valor de cada dia do mês com a linha da meta (doc 13, "Detalhe do
  /// hábito"). Duração vai em horas no eixo.
  Widget _graficoDoMes(BuildContext context, SituacaoHabito s, String fim) {
    final h = s.habito;
    final horas = h.tipo == 'duracao';
    final dias = [for (var d = _mes; d.compareTo(fim) <= 0; d = somarDias(d, 1)) d];
    final meta = s.meta(fim);
    final feitos = dias.where((d) => s.valor(d) > 0).length;
    return CartaoGrafico(
      titulo: 'Por dia',
      resumo: [
        'Registro em $feitos de ${dias.length} ${dias.length == 1 ? 'dia' : 'dias'} do mês.',
        if (meta != null) 'Linha tracejada: meta de ${_valor(h, meta)}.',
      ].join(' '),
      grafico: barrasProgresso(
        context,
        [for (final d in dias) ('${int.parse(d.substring(8))}', horas ? s.valor(d) / 60 : s.valor(d))],
        unidade: horas ? 'horas' : (h.unidade ?? ''),
        meta: meta == null ? null : (horas ? meta / 60 : meta),
      ),
      colunas: const ['Dia', 'Valor'],
      linhas: [
        for (final d in dias.reversed) [diaCurto(DateTime.parse(d)), _valor(h, s.valor(d))],
      ],
    );
  }
}

class _Calendario extends StatelessWidget {
  const _Calendario(
      {required this.s, required this.mes, required this.ultimo, required this.selecionado, required this.escolher});
  final SituacaoHabito s;
  final String mes, ultimo, selecionado;
  final ValueChanged<String> escolher;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cores = Theme.of(context).colorScheme;
    final vazios = diaDaSemana(mes) - 1;
    final dias = int.parse(ultimo.substring(8));
    return Column(children: [
      Row(children: [
        for (final l in _letras) Expanded(child: Text(l, style: t.labelSmall, textAlign: TextAlign.center)),
      ]),
      GridView.count(
        crossAxisCount: 7,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          for (var i = 0; i < vazios; i++) const SizedBox.shrink(),
          for (var n = 1; n <= dias; n++)
            Builder(builder: (context) {
              final d = somarDias(mes, n - 1);
              final e = s.estado(d);
              final escolhido = d == selecionado;
              return Semantics(
                label: '$n de ${_meses[int.parse(mes.substring(5, 7)) - 1]}: ${_simbolo(e).$2}',
                selected: escolhido,
                button: true,
                excludeSemantics: true,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: d.compareTo(s.hoje) > 0 ? null : () => escolher(d),
                  child: Container(
                    decoration: escolhido
                        ? BoxDecoration(shape: BoxShape.circle, border: Border.all(color: cores.primary, width: 2))
                        : null,
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text('$n', style: t.labelMedium),
                      _IconeEstado(e, tamanho: 16),
                    ]),
                  ),
                ),
              );
            }),
        ],
      ),
    ]);
  }
}

/// Criar ou editar hábito (doc 13, Configuração). O modelo só preenche
/// tipo, unidade, fonte e ícone; a meta fica para o usuário.
class HabitoTela extends StatefulWidget {
  const HabitoTela({super.key, required this.db, this.editar, this.modelo});
  final Banco db;
  final Habito? editar;
  final String? modelo;

  @override
  State<HabitoTela> createState() => _HabitoTelaState();
}

class _HabitoTelaState extends State<HabitoTela> {
  late final _m = modelosHabito.where((m) => m.modelo == (widget.editar?.modelo ?? widget.modelo)).firstOrNull;
  late final _nome = TextEditingController(text: widget.editar?.nome ?? _m?.nome);
  late final _unidade = TextEditingController(text: widget.editar?.unidade ?? _m?.unidade);
  late final _meta = TextEditingController(text: _textoMeta(widget.editar));
  late final _vezes = TextEditingController(text: widget.editar?.vezesSemana?.toString());
  late String _tipo = widget.editar?.tipo ?? _m?.tipo ?? 'sim_nao';
  late String _direcao = widget.editar?.direcao ?? 'no_minimo';
  late String _frequencia = widget.editar?.frequencia ?? _m?.frequencia ?? 'diaria';
  late final Set<int> _dias = widget.editar == null ? <int>{} : {...dadosDe(widget.editar!).diasSemana};
  late String _icone = widget.editar?.icone ?? _iconeDoModelo[_m?.modelo] ?? 'check';
  String? _erro;

  bool get _automatico => (widget.editar?.fonte ?? _m?.fonte) == 'automatico';

  static String? _textoMeta(Habito? h) {
    final m = h?.meta;
    if (m == null) return null;
    if (h!.tipo == 'duracao') return '${m.round() ~/ 60}:${(m.round() % 60).toString().padLeft(2, '0')}';
    return m == m.roundToDouble() ? m.round().toString() : decimal(m);
  }

  @override
  void dispose() {
    for (final c in [_nome, _unidade, _meta, _vezes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _salvar() async {
    final meta = _tipo == 'duracao' ? lerDuracao(_meta.text) : lerDecimal(_meta.text);
    if (_tipo != 'sim_nao' && meta == null) {
      setState(() => _erro = _tipo == 'duracao' ? 'Meta: ex.: 7:30 ou 7,5.' : 'Informe a meta.');
      return;
    }
    try {
      await RepositorioHabitos(widget.db).salvar(
        id: widget.editar?.id,
        nome: _nome.text,
        icone: _icone,
        tipo: _tipo,
        unidade: _unidade.text,
        meta: meta,
        direcao: _direcao,
        frequencia: _frequencia,
        diasSemana: _dias,
        vezesSemana: int.tryParse(_vezes.text.trim()),
        fonte: _m?.fonte ?? 'manual',
        modelo: _m?.modelo,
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
        title: Text(widget.editar == null ? 'Novo hábito' : 'Editar hábito'),
      ),
      body: LaminaComAcao(
          rotulo: 'Salvar hábito',
          aoSalvar: _salvar,
          erro: _erro,
          campos: ListView(padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, Espaco.x4), children: [
        TextField(controller: _nome, decoration: const InputDecoration(labelText: 'Nome')),
        const SizedBox(height: Espaco.x4),
        Text('Ícone', style: t.titleSmall),
        Wrap(spacing: 4, children: [
          for (final MapEntry(key: k, value: icone) in iconesHabito.entries)
            IconButton(
              tooltip: k,
              isSelected: _icone == k,
              style: IconButton.styleFrom(
                  side: _icone == k ? BorderSide(color: Theme.of(context).colorScheme.primary, width: 2) : null),
              icon: Icon(icone),
              onPressed: () => setState(() => _icone = k),
            ),
        ]),
        const SizedBox(height: Espaco.x4),
        if (_automatico)
          const Text('Sim/não automático: o app marca o dia pelos dados que você já registra.')
        else ...[
          Text('Tipo', style: t.titleSmall),
          const SizedBox(height: Espaco.x1),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'sim_nao', label: Text('Sim/não')),
              ButtonSegment(value: 'quantidade', label: Text('Quantidade')),
              ButtonSegment(value: 'duracao', label: Text('Duração')),
            ],
            selected: {_tipo},
            // O tipo não muda na edição: os registros antigos são do tipo original.
            onSelectionChanged: widget.editar != null ? null : (s) => setState(() => _tipo = s.first),
          ),
          if (_tipo != 'sim_nao') ...[
            const SizedBox(height: Espaco.x3),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _meta,
                  keyboardType: _tipo == 'duracao'
                      ? TextInputType.datetime
                      : const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(labelText: _tipo == 'duracao' ? 'Meta (h:mm)' : 'Meta'),
                ),
              ),
              if (_tipo == 'quantidade') ...[
                const SizedBox(width: Espaco.x3),
                Expanded(
                  child: TextField(
                      controller: _unidade, decoration: const InputDecoration(labelText: 'Unidade (ex.: ml, copos)')),
                ),
              ],
            ]),
            const SizedBox(height: Espaco.x3),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'no_minimo', label: Text('Pelo menos')),
                ButtonSegment(value: 'no_maximo', label: Text('No máximo')),
              ],
              selected: {_direcao},
              onSelectionChanged: (s) => setState(() => _direcao = s.first),
            ),
          ],
        ],
        const SizedBox(height: Espaco.x4),
        Text('Frequência', style: t.titleSmall),
        const SizedBox(height: Espaco.x1),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'diaria', label: Text('Todo dia')),
            ButtonSegment(value: 'dias_semana', label: Text('Dias')),
            ButtonSegment(value: 'vezes_semana', label: Text('Vezes/semana')),
          ],
          selected: {_frequencia},
          onSelectionChanged: (s) => setState(() => _frequencia = s.first),
        ),
        if (_frequencia == 'dias_semana')
          Wrap(spacing: 4, children: [
            for (var d = 1; d <= 7; d++)
              FilterChip(
                label: Text(_letras[d - 1]),
                tooltip: _nomesDias[d - 1],
                selected: _dias.contains(d),
                onSelected: (v) => setState(() => v ? _dias.add(d) : _dias.remove(d)),
              ),
          ]),
        if (_frequencia == 'vezes_semana')
          TextField(
            controller: _vezes,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Vezes por semana (1 a 7)'),
          ),
      ])),
    );
  }
}

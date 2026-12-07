import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:health/health.dart' show HealthDataAccess, HealthDataType;
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../saude/health_connect.dart';
import 'comum.dart';
import '../tema.dart';

/// Ajustes > Health Connect (doc 06, "Conectar e ver estado"): estado de
/// cada tipo, pedir permissões, desligar a escrita de refeições e trocar agora.
class HealthConnectTela extends StatefulWidget {
  const HealthConnectTela({super.key, required this.db});
  final Banco db;

  @override
  State<HealthConnectTela> createState() => _HealthConnectTelaState();
}

class _HealthConnectTelaState extends State<HealthConnectTela> {
  late final hc = ServicoHealthConnect(widget.db);
  EstadoHc? _estado;
  Map<HealthDataType, bool> _permissoes = const {};
  bool _refeicoes = true, _ocupado = false;
  int _erros = 0;

  @override
  void initState() {
    super.initState();
    _ler();
  }

  Future<void> _ler() async {
    EstadoHc estado;
    var permissoes = const <HealthDataType, bool>{};
    try {
      estado = await hc.estado();
      if (estado == EstadoHc.conectado || estado == EstadoHc.semPermissao) permissoes = await hc.permissoes();
    } catch (_) {
      estado = EstadoHc.indisponivel;
    }
    final refeicoes = await hc.escreveRefeicoes();
    final erros = await (widget.db.select(widget.db.vinculosHc)..where((v) => v.estado.equals('erro'))).get();
    if (!mounted) return;
    setState(() {
      _estado = estado;
      _permissoes = permissoes;
      _refeicoes = refeicoes;
      _erros = erros.length;
    });
  }

  Future<void> _ocupar(Future<void> Function() f) async {
    setState(() => _ocupado = true);
    try {
      await f();
    } catch (e) {
      if (mounted) avisar(context, 'Health Connect: $e');
    } finally {
      await _ler();
      if (mounted) setState(() => _ocupado = false);
    }
  }

  static String _direcao(HealthDataAccess a) => switch (a) {
        HealthDataAccess.READ => 'o app lê',
        HealthDataAccess.WRITE => 'o app grava',
        _ => 'o app grava e lê',
      };

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cores = Theme.of(context).colorScheme;
    final texto = switch (_estado) {
      null => 'Verificando…',
      EstadoHc.conectado => 'Conectado. A troca roda ao abrir o app e logo depois de cada registro.',
      EstadoHc.semPermissao => 'Nenhuma permissão concedida.',
      EstadoHc.precisaInstalar => 'O Health Connect precisa ser instalado ou atualizado. No Android 13 ou anterior '
          'ele é um app da Play Store: toque em Instalar, abra o Health Connect uma vez e volte para esta tela.',
      EstadoHc.indisponivel => 'Este aparelho não oferece o Health Connect. No Android 14 ou mais novo ele vem no '
          'sistema (procure "Health Connect" nas Configurações); no 13 ou anterior, instale pela Play Store. '
          'Sem ele o app funciona igual: peso, água e sono você registra aqui mesmo.',
    };
    // Revisão de UX, B3: sem conexão, a tela mostra o que seria trocado.
    final semConexao = _estado == EstadoHc.indisponivel || _estado == EstadoHc.precisaInstalar;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Connect'),
        bottom: _ocupado
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4), child: LinearProgressIndicator(semanticsLabel: 'Processando'))
            : null,
      ),
      body: LaminaDeVidro(child: ListView(padding: const EdgeInsets.symmetric(vertical: Espaco.x2), children: [
        Padding(padding: const EdgeInsets.fromLTRB(Espaco.x4, 0, Espaco.x4, Espaco.x2), child: Text(texto, style: t.bodyLarge)),
        if (semConexao) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, 0),
            child: Text('O que seria trocado', style: t.titleMedium),
          ),
          for (final tipo in tiposHc)
            ListTile(
              leading: const Icon(TablerIcons.arrows_exchange),
              title: Text(tipo.rotulo),
              subtitle: Text(_direcao(tipo.acesso)),
            ),
        ],
        if (_estado == EstadoHc.conectado || _estado == EstadoHc.semPermissao) ...[
          for (final tipo in tiposHc)
            ListTile(
              leading: Icon(
                _permissoes[tipo.tipo] == true ? TablerIcons.circle_check_filled : TablerIcons.circle_x,
                color: _permissoes[tipo.tipo] == true ? cores.primary : cores.onSurfaceVariant,
              ),
              title: Text(tipo.rotulo),
              subtitle: Text('${_direcao(tipo.acesso)} · ${_permissoes[tipo.tipo] == true ? 'permitido' : 'sem permissão'}'),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(Espaco.x4, Espaco.x2, Espaco.x4, 0),
            child: Text(
              'Passos e sono só aparecem se outro app gravar no Health Connect. Água, passos e sono entram nos '
              'hábitos com o modelo correspondente. A leitura alcança os últimos 30 dias.',
              style: t.bodySmall,
            ),
          ),
          SwitchListTile(
            title: const Text('Enviar refeições'),
            subtitle: const Text('Calorias e macros de cada refeição do diário'),
            value: _refeicoes,
            onChanged: _ocupado ? null : (v) => _ocupar(() => hc.definirRefeicoes(v)),
          ),
          if (_erros > 0)
            ListTile(
              leading: Icon(TablerIcons.alert_triangle, color: cores.error),
              title: Text('$_erros registro(s) com erro de envio'),
              subtitle: const Text('Vão de novo na próxima troca.'),
            ),
        ],
        Padding(
          padding: const EdgeInsets.all(Espaco.x4),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            if (_estado == EstadoHc.precisaInstalar)
              FilledButton(onPressed: _ocupado ? null : () => _ocupar(hc.instalar), child: const Text('Instalar')),
            if (_estado == EstadoHc.conectado || _estado == EstadoHc.semPermissao)
              FilledButton.tonal(
                onPressed: _ocupado
                    ? null
                    : () => _ocupar(() async {
                          await hc.pedirPermissao();
                          await hc.sincronizar();
                        }),
                child: const Text('Permissões'),
              ),
            if (_estado == EstadoHc.conectado)
              FilledButton(
                onPressed: _ocupado
                    ? null
                    : () => _ocupar(() async {
                          final r = await hc.sincronizar();
                          if (context.mounted) {
                            avisar(context,
                                'Troca feita. Importados: ${r.medidas} medida(s), ${r.agua} água, ${r.sono} sono.');
                          }
                        }),
                child: const Text('Trocar agora'),
              ),
          ]),
        ),
      ])),
    );
  }
}

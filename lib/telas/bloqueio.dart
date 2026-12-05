import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:material_ui/material_ui.dart';

import '../dados/banco.dart';
import '../tema.dart';
import 'comum.dart';

/// Bloqueio do app (doc 05, "Autenticação"): minutos fora do app até pedir
/// a digital, o rosto ou a senha do aparelho de novo; null = desligado.
/// Guardado em app_meta como texto ('5') ou 'desligado'.
final minutosBloqueio = ValueNotifier<int?>(null);
const chaveBloqueio = 'bloqueio_min';
const opcoesBloqueio = [1, 5, 15];

int? bloqueioDe(String? valor) => switch (int.tryParse(valor ?? '')) {
      final m? when opcoesBloqueio.contains(m) => m,
      _ => null,
    };

/// Volta travado quem ficou fora do app [minutos] ou mais.
bool deveTravar(int? minutos, DateTime? saiu, DateTime agora) =>
    minutos != null && saiu != null && !agora.difference(saiu).isNegative && agora.difference(saiu).inMinutes >= minutos;

/// Pede a digital, o rosto ou a senha do aparelho. Sem bloqueio de tela
/// configurado no Android, lança [LocalAuthException] (noCredentialsSet).
Future<bool> autenticarNoAparelho() => LocalAuthentication().authenticate(
      localizedReason: 'Desbloquear o Escalada',
      authMessages: const [
        AndroidAuthMessages(
          signInTitle: 'Escalada',
          signInHint: 'Use a digital, o rosto ou a senha do aparelho',
          cancelButton: 'Cancelar',
        ),
      ],
      persistAcrossBackgrounding: true,
    );

/// Cobre o app enquanto travado. Fica acima do Navigator (no `builder` do
/// MaterialApp): as telas abertas e o que estava sendo digitado continuam
/// lá depois do desbloqueio.
class TravaDoApp extends StatefulWidget {
  const TravaDoApp({super.key, required this.child, this.autenticar = autenticarNoAparelho, this.agora = DateTime.now});
  final Widget child;
  final Future<bool> Function() autenticar;
  final DateTime Function() agora;

  @override
  State<TravaDoApp> createState() => _TravaDoAppState();
}

class _TravaDoAppState extends State<TravaDoApp> with WidgetsBindingObserver {
  late bool _travado = minutosBloqueio.value != null;
  bool _autenticando = false;
  DateTime? _saiu;
  String? _erro;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_travado) WidgetsBinding.instance.addPostFrameCallback((_) => _desbloquear());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState estado) {
    // A tela de senha do sistema tira o app de primeiro plano; isso não conta.
    if (_autenticando) return;
    if (estado == AppLifecycleState.hidden || estado == AppLifecycleState.paused) {
      _saiu ??= widget.agora();
    } else if (estado == AppLifecycleState.resumed) {
      final saiu = _saiu;
      _saiu = null;
      if (!_travado && deveTravar(minutosBloqueio.value, saiu, widget.agora())) {
        setState(() => _travado = true);
        _desbloquear();
      }
    }
  }

  Future<void> _desbloquear() async {
    if (_autenticando) return;
    setState(() {
      _autenticando = true;
      _erro = null;
    });
    try {
      final ok = await widget.autenticar();
      if (mounted) setState(() => _travado = !ok);
    } on LocalAuthException catch (e) {
      if (!mounted) return;
      setState(() {
        // Sem bloqueio de tela no aparelho não há como conferir; travar para
        // sempre perderia o acesso aos dados. O aparelho já está sem proteção.
        if (e.code == LocalAuthExceptionCode.noCredentialsSet) {
          _travado = false;
        } else if (e.code != LocalAuthExceptionCode.userCanceled && e.code != LocalAuthExceptionCode.systemCanceled) {
          _erro = switch (e.code) {
            LocalAuthExceptionCode.temporaryLockout ||
            LocalAuthExceptionCode.biometricLockout =>
              'Muitas tentativas. Espere um pouco ou use a senha do aparelho.',
            _ => 'Não foi possível conferir: ${e.code.name}.',
          };
        }
      });
    } finally {
      if (mounted) setState(() => _autenticando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cobertura = _travado ? _cobertura(context) : null;
    return Stack(children: [
      // Offstage mantém as telas montadas sem desenhar nem expor ao leitor de tela.
      Offstage(offstage: _travado, child: TickerMode(enabled: !_travado, child: widget.child)),
      ?cobertura,
    ]);
  }

  Widget _cobertura(BuildContext context) {
    final t = Theme.of(context);
    // O mesmo fundo das telas, para o vidro do botão aparecer também aqui.
    return Positioned.fill(
      child: FundoEscalada(
        child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(Espaco.x6),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(TablerIcons.lock, size: 48, color: t.colorScheme.primary),
              const SizedBox(height: Espaco.x4),
              Text('Escalada bloqueado', style: t.textTheme.titleLarge),
              if (_erro != null) ...[
                const SizedBox(height: Espaco.x2),
                Text(_erro!, textAlign: TextAlign.center, style: TextStyle(color: t.colorScheme.error)),
              ],
              const SizedBox(height: Espaco.x6),
              FilledButton(onPressed: _autenticando ? null : _desbloquear, child: const Text('Desbloquear')),
            ]),
          ),
        ),
      ),
      ),
    );
  }
}

/// Linha de Ajustes: liga, desliga e escolhe depois de quanto tempo fora do
/// app ele pede de novo. Para ligar, confere antes se a pessoa consegue
/// desbloquear (e se o aparelho tem bloqueio de tela).
class AjusteBloqueio extends StatelessWidget {
  const AjusteBloqueio({super.key, required this.db, this.autenticar = autenticarNoAparelho});
  final Banco db;
  final Future<bool> Function() autenticar;

  Future<void> _trocar(BuildContext context, int? minutos) async {
    if (minutosBloqueio.value == null && minutos != null) {
      try {
        if (!await autenticar()) return;
      } on LocalAuthException catch (e) {
        if (context.mounted) {
          avisar(
              context,
              e.code == LocalAuthExceptionCode.noCredentialsSet
                  ? 'Configure um bloqueio de tela no Android para usar.'
                  : 'Não foi possível conferir: ${e.code.name}.');
        }
        return;
      }
    }
    minutosBloqueio.value = minutos;
    await db.gravarMeta(chaveBloqueio, minutos?.toString() ?? 'desligado');
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
        valueListenable: minutosBloqueio,
        builder: (context, minutos, _) => Column(children: [
          SwitchListTile(
            secondary: const Icon(TablerIcons.lock),
            title: const Text('Bloquear o app'),
            subtitle: const Text('Pede a digital, o rosto ou a senha do aparelho ao abrir'),
            value: minutos != null,
            onChanged: (ligar) => _trocar(context, ligar ? 5 : null),
          ),
          if (minutos != null)
            ListTile(
              title: const Text('Pedir de novo depois de ficar fora por'),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: Espaco.x2),
                child: SegmentedButton<int>(
                  showSelectedIcon: false,
                  segments: [for (final m in opcoesBloqueio) ButtonSegment(value: m, label: Text('$m min'))],
                  selected: {minutos},
                  onSelectionChanged: (s) => _trocar(context, s.first),
                ),
              ),
            ),
        ]),
      );
}

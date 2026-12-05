import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/dados/treinos.dart';
import 'package:escalada/telas/diario_tela.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:escalada/telas/treino_tela.dart';
import 'package:escalada/tema.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'apoio/exemplo.dart';

/// Nada transborda na tela estreita comum (360 dp) com a fonte do sistema em
/// 100% e 130%, com dados de exemplo e as fontes de verdade (doc 03,
/// acessibilidade 3). Um transbordo do Flutter falha o teste sozinho.
void main() {
  late Banco db;
  final hoje = DateUtils.dateOnly(DateTime.now());
  setUpAll(carregarFontes);

  for (final escala in [1.0, 1.3]) {
    Future<void> abrir(WidgetTester tester, Widget Function() tela, {Future<void> Function()? preparar}) async {
      tester.view
        ..physicalSize = const Size(360, 800)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      db = Banco(NativeDatabase.memory());
      await tester.runAsync(() async {
        await semear(db, hoje);
        await preparar?.call();
      });
      await tester.pumpWidget(MaterialApp(
        theme: temaEscuro(),
        locale: const Locale('pt', 'BR'),
        supportedLocales: const [Locale('pt', 'BR')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        builder: (c, filho) =>
            MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(escala)), child: filho!),
        home: Builder(builder: (_) => tela()),
      ));
      await assentar(tester);
    }

    Future<void> fechar(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));
      await tester.runAsync(db.close);
    }

    testWidgets('abas, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => PrincipalTela(db: db));
      for (final aba in ['Dieta', 'Treino', 'Hábitos', 'Progresso']) {
        await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(aba)));
        await assentar(tester);
      }
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text('Dieta')));
      await assentar(tester);
      await tester.tap(find.widgetWithText(Tab, 'Receitas'));
      await assentar(tester);
      await fechar(tester);
    });

    testWidgets('busca de alimento, fonte ${escala * 100}%', (tester) async {
      await abrir(tester, () => DiarioTela(db: db, dia: ValueNotifier(hoje)));
      await tester.tap(find.text('Adicionar'));
      await assentar(tester);
      await tester.enterText(find.widgetWithText(TextField, 'Buscar alimento'), 'frango');
      await assentar(tester);
      await fechar(tester);
    });

    testWidgets('sessão de treino, fonte ${escala * 100}%', (tester) async {
      late String sessao;
      await abrir(tester, () => SessaoTela(db: db, sessaoId: sessao), preparar: () async {
        final treinos = Treinos(db);
        final a = (await treinos.observarModelos().first).firstWhere((m) => m.nome == 'Treino A');
        sessao = await treinos.iniciar(modelo: a);
      });
      await fechar(tester);
    });
  }
}

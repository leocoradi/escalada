import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double contraste(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

/// Barra de abas de vidro (doc 14, seção 6).
void main() {
  test('rótulo da aba passa de 4,5:1 sobre o pior fundo, nos dois temas', () {
    for (final tema in [temaEscuro(), temaClaro()]) {
      final c = tema.colorScheme;
      for (final fundo in [const Color(0xFF000000), const Color(0xFFFFFFFF)]) {
        final vidro = Color.alphaBlend(c.surfaceContainer.withValues(alpha: alfaVidro), fundo);
        for (final texto in [c.onSurface, c.onSurfaceVariant]) {
          expect(contraste(texto, vidro), greaterThanOrEqualTo(4.5), reason: '${c.brightness} $fundo $texto');
        }
      }
    }
  });

  Future<Banco> abrir(WidgetTester tester, {bool altoContraste = false}) async {
    final db = Banco(NativeDatabase.memory());
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        FakeAccessibilityFeatures(highContrast: altoContraste);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await tester.pumpWidget(MaterialApp(
        theme: temaEscuro(),
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        supportedLocales: const [Locale('pt', 'BR')],
        locale: const Locale('pt', 'BR'),
        home: PrincipalTela(db: db),
    ));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();
    return db;
  }

  Future<void> fechar(WidgetTester tester, Banco db) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(db.close);
  }

  testWidgets('conteúdo passa por baixo do vidro e o botão Adicionar fica acima da barra', (tester) async {
    final db = await abrir(tester);
    expect(find.byType(BackdropFilter), findsOneWidget);
    final barra = tester.getRect(find.byType(NavigationBar));
    final botao = tester.getRect(find.widgetWithText(FloatingActionButton, 'Adicionar'));
    expect(botao.bottom, lessThanOrEqualTo(barra.top));
    expect(tester.getRect(find.byType(IndexedStack)).bottom, greaterThan(barra.top));
    await fechar(tester, db);
  });

  testWidgets('com alto contraste a barra fica sólida', (tester) async {
    final db = await abrir(tester, altoContraste: true);
    expect(find.byType(BackdropFilter), findsNothing);
    expect(tester.getRect(find.byType(IndexedStack)).bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(NavigationBar)).top));
    await fechar(tester, db);
  });
}

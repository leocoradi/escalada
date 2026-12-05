import 'package:drift/native.dart';
import 'package:escalada/dados/banco.dart';
import 'package:escalada/tema.dart';
import 'package:escalada/telas/inicio_tela.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart' show FontLoader, rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double contraste(Color a, Color b) {
  final (x, y) = (a.computeLuminance(), b.computeLuminance());
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

/// Barras de vidro: cápsula das abas e topo das abas (doc 14, seção 6).
void main() {
  // Fundos onde o texto pode cair: a base do tema e o ponto mais claro (no
  // escuro) ou mais escuro (no claro) do fundo, com os dois brilhos somados.
  List<Color> fundos(ColorScheme c) {
    final (quente, frio) = brilhosDoFundo(c);
    return [c.surface, Color.alphaBlend(frio, Color.alphaBlend(quente, c.surface))];
  }

  test('texto passa de 4,5:1 no fundo, nos cartões, nas folhas e no botão principal, nos dois temas', () {
    for (final tema in [temaEscuro(), temaClaro()]) {
      final c = tema.colorScheme;
      final textos = {'onSurface': c.onSurface, 'onSurfaceVariant': c.onSurfaceVariant, 'primary': c.primary};
      for (final f in fundos(c)) {
        final cartao = Color.alphaBlend(corPainel(c), f);
        // O reflexo do alto do cartão passa por cima do texto.
        for (final sob in [f, cartao, Color.alphaBlend(Colors.white.withValues(alpha: reflexoPainel), cartao)]) {
          textos.forEach((n, t) => expect(contraste(t, sob), greaterThanOrEqualTo(4.5), reason: '${c.brightness} $n sobre $sob'));
        }
      }
      // Seleções tonais e o fundo do "Quero" (texto na cor padrão da tela).
      for (final (t, f) in [
        (c.onSecondaryContainer, c.secondaryContainer),
        (c.onPrimaryContainer, c.primaryContainer),
        (c.onSurface, c.primaryContainer),
      ]) {
        expect(contraste(t, f), greaterThanOrEqualTo(4.5), reason: '${c.brightness} $t sobre $f');
      }
      // Folha e botão flutuante podem cair sobre qualquer coisa: preto e branco
      // puros. Folha e diálogo vêm sempre com a película escura (black54) por baixo.
      for (final f in [const Color(0xFF000000), const Color(0xFFFFFFFF)]) {
        final folha = Color.alphaBlend(corFolha(c), Color.alphaBlend(const Color(0x8A000000), f));
        for (final t in [c.onSurface, c.onSurfaceVariant]) {
          expect(contraste(t, folha), greaterThanOrEqualTo(4.5), reason: '${c.brightness} folha sobre $f');
        }
        final tinta = Color.alphaBlend(tema.floatingActionButtonTheme.backgroundColor!, f);
        for (final botao in [tinta, Color.alphaBlend(Colors.white.withValues(alpha: reflexoBotao), tinta)]) {
          expect(contraste(c.onPrimary, botao), greaterThanOrEqualTo(4.5), reason: '${c.brightness} botão sobre $f');
        }
      }
    }
  });

  // Sob as barras passam o fundo, cartões e botões do acento; o texto que
  // passa por baixo vira mancha no desfoque de 24 e não conta como fundo.
  test('rótulo das barras passa de 4,5:1 sobre o que rola por baixo, nos dois temas', () {
    for (final tema in [temaEscuro(), temaClaro()]) {
      final c = tema.colorScheme;
      for (final f in fundos(c)) {
        for (final sob in [f, Color.alphaBlend(corPainel(c), f), c.primary]) {
          final vidro = Color.alphaBlend(c.surfaceContainer.withValues(alpha: alfaVidro), sob);
          // Na cápsula, o reflexo do alto soma ao vidro.
          for (final (texto, fundo) in [
            for (final t in [c.onSurface, c.onSurfaceVariant]) ...[
              (t, vidro),
              (t, Color.alphaBlend(Colors.white.withValues(alpha: reflexoPainel), vidro)),
            ]
          ]) {
            expect(contraste(texto, fundo), greaterThanOrEqualTo(4.5), reason: '${c.brightness} $sob $texto');
          }
        }
      }
    }
  });

  Future<Banco> abrir(WidgetTester tester, {bool altoContraste = false, double largura = 412}) async {
    final db = Banco(NativeDatabase.memory());
    tester.view.physicalSize = Size(largura, 915);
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
    expect(find.byType(BackdropFilter), findsWidgets);
    final barra = tester.getRect(find.byType(NavigationBar));
    final botao = tester.getRect(find.widgetWithText(FloatingActionButton, 'Adicionar'));
    expect(botao.bottom, lessThanOrEqualTo(barra.top));
    expect(tester.getRect(find.byType(IndexedStack)).bottom, greaterThan(barra.bottom)); // cápsula solta da borda
    expect(barra.left, greaterThan(0));
    // No topo, a lista começa atrás da barra de vidro, e o primeiro cartão logo abaixo dela.
    final topo = tester.getRect(find.byType(AppBar).first);
    expect(tester.getRect(find.byType(ListView).first).top, lessThan(topo.bottom));
    expect(tester.getRect(find.byType(Card).first).top, greaterThanOrEqualTo(topo.bottom));
    await fechar(tester, db);
  });

  testWidgets('os cinco rótulos cabem na cápsula em tela de 360 dp', (tester) async {
    // Com a Inter de verdade: a fonte padrão do teste tem outra largura.
    await tester.runAsync(() => (FontLoader('Inter')..addFont(rootBundle.load('assets/fonts/Inter.ttf'))).load());
    final db = await abrir(tester, largura: 360);
    expect(tester.takeException(), isNull);
    for (final r in ['Início', 'Dieta', 'Treino', 'Hábitos', 'Progresso']) {
      final texto = tester.renderObject<RenderParagraph>(find.descendant(of: find.byType(NavigationBar), matching: find.text(r)));
      expect(texto.getMaxIntrinsicWidth(double.infinity), lessThanOrEqualTo(texto.size.width + .5), reason: r); // sem quebra nem corte
    }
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

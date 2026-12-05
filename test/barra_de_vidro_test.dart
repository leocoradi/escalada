import 'dart:ui' show Canvas, ImageByteFormat, PictureRecorder;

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

/// O que se vê através do [vidro] com [atras] por trás: a matriz de cor
/// (com o corte em 0 e 255 que a GPU faz), a tinta e o reflexo do alto. O
/// desfoque só tira médias, então não cria cor fora das que estão atrás.
Color atraves(ReceitaVidro vidro, Color atras) {
  final m = vidro.matriz;
  final rgb = [atras.r * 255, atras.g * 255, atras.b * 255];
  int canal(int i) => (m[i * 5] * rgb[0] + m[i * 5 + 1] * rgb[1] + m[i * 5 + 2] * rgb[2] + m[i * 5 + 4]).round().clamp(0, 255);
  final tinto = Color.alphaBlend(vidro.tinta, Color.fromARGB(255, canal(0), canal(1), canal(2)));
  return Color.alphaBlend(Colors.white.withValues(alpha: vidro.reflexo), tinto);
}

/// Pinta o fundo de verdade e devolve o pixel mais claro (no escuro) ou mais
/// escuro (no claro): é onde o texto fica com menos contraste.
Future<Color> pontoMaisDificil(ColorScheme c, Size tela) async {
  final gravador = PictureRecorder();
  PintorFundo(c, await marmoreDoFundo()).paint(Canvas(gravador), tela);
  final imagem = await gravador.endRecording().toImage(tela.width.toInt(), tela.height.toInt());
  final bytes = (await imagem.toByteData(format: ImageByteFormat.rawRgba))!;
  imagem.dispose();
  final escuro = c.brightness == Brightness.dark;
  var pior = c.surface;
  var luz = pior.computeLuminance();
  for (var i = 0; i < bytes.lengthInBytes; i += 4) {
    final cor = Color.fromARGB(255, bytes.getUint8(i), bytes.getUint8(i + 1), bytes.getUint8(i + 2));
    final l = cor.computeLuminance();
    if (escuro ? l > luz : l < luz) (pior, luz) = (cor, l);
  }
  return pior;
}

/// Vidro, fundo e barras (doc 14, seção 6).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final temas = [temaEscuro(), temaClaro()];
  // Fundos onde o texto pode cair: a base do tema e o ponto mais difícil do
  // fundo pintado, num celular médio, em 360 dp e em 320 dp.
  final fundos = <Brightness, List<Color>>{};
  setUpAll(() async {
    for (final tema in temas) {
      final c = tema.colorScheme;
      fundos[c.brightness] = [
        c.surface,
        for (final tela in const [Size(412, 915), Size(360, 800), Size(320, 640)]) await pontoMaisDificil(c, tela),
      ];
    }
  });

  // Texto pequeno nunca fica direto no fundo (test/texto_sobre_vidro_test.dart):
  // lá só ficam títulos grandes, que pedem 3:1. No vidro, 4,5:1.
  test('título passa de 3:1 no fundo; texto passa de 4,5:1 nos cartões, campos, folhas e botão, nos dois temas', () {
    for (final tema in temas) {
      final c = tema.colorScheme;
      final textos = {'onSurface': c.onSurface, 'onSurfaceVariant': c.onSurfaceVariant, 'primary': c.primary};
      for (final f in fundos[c.brightness]!) {
        expect(contraste(c.onSurface, f), greaterThanOrEqualTo(3), reason: '${c.brightness} título sobre $f');
        for (final sob in [atraves(vidroCartao(c), f), Color.alphaBlend(corPainel(c), f)]) {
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
        for (final botao in [tinta, Color.alphaBlend(Colors.white.withValues(alpha: reflexoBotao(c)), tinta)]) {
          expect(contraste(c.onPrimary, botao), greaterThanOrEqualTo(4.5), reason: '${c.brightness} botão sobre $f');
        }
      }
    }
  });

  // Sob as barras passam o fundo, os cartões, o texto, os botões do acento e
  // as barras dos macros. O desfoque (sigma 20) mistura cada um com o que está
  // em volta: o texto cobre no máximo 35% da área, um botão de 48 dp que cobre
  // o rótulo chega a 75% e uma barra de macro de 8 dp, a 25%. O "Hoje" do topo
  // é da cor do acento.
  test('rótulo das barras passa de 4,5:1 sobre o que rola por baixo, nos dois temas', () {
    for (final tema in temas) {
      final c = tema.colorScheme;
      final macros = tema.extension<CoresMacros>()!;
      for (final f in fundos[c.brightness]!) {
        final cartao = atraves(vidroCartao(c), f);
        for (final sob in [
          f,
          cartao,
          Color.alphaBlend(c.onSurface.withValues(alpha: .35), cartao),
          Color.alphaBlend(c.primary.withValues(alpha: .75), cartao),
          for (final m in [macros.proteina, macros.carboidrato, macros.gordura])
            Color.alphaBlend(m.withValues(alpha: .25), cartao),
        ]) {
          final vidro = atraves(vidroBarra(c), sob);
          for (final texto in [c.onSurface, c.onSurfaceVariant, c.primary]) {
            expect(contraste(texto, vidro), greaterThanOrEqualTo(4.5), reason: '${c.brightness} $sob $texto');
          }
        }
      }
    }
  });

  test('a matriz do vidro sem saturação nem compressão é a identidade', () {
    final m = const ReceitaVidro(desfoque: 0, saturacao: 1, tinta: Color(0x00000000)).matriz;
    expect(m, [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0]);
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

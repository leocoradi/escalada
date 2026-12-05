import 'dart:ui' as ui show Image, instantiateImageCodec;
import 'dart:ui' show ImageFilter;

import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';

/// Paleta (tokens primitivos): as cores do manual da marca v1.1
/// (brand/manual, seção VII). As telas não usam estas cores: usam os papéis
/// do `ColorScheme` (tokens semânticos, doc 14 seção 7), definidos abaixo em
/// [temaEscuro] e [temaClaro].
///
/// O destaque é o louro (bege dourado), por pedido do usuário em 05/12/2026
/// depois de testar o amarelo. O tema escuro é o principal; o claro troca o
/// louro pelo bronze para manter o contraste (manual, seção VII).
abstract final class Cores {
  // Escuro, do fundo para cima: fundo, superfície, superfície elevada.
  static const basalto = Color(0xFF13161B);
  static const grafite = Color(0xFF1E2227);
  static const pedra = Color(0xFF2A2F35);
  static const linha = Color(0xFF343A41);
  static const marmore = Color(0xFFD8D7D2);
  static const veio = Color(0xFF9AA0A8);
  static const louro = Color(0xFFB4A482);
  /// Louro a 20% sobre o grafite: seleção tonal no escuro.
  static const louroTonal = Color(0xFF3B362B);
  // Claro.
  static const calcario = Color(0xFFF2F1ED);
  static const bronze = Color(0xFF6E5E3C);
  static const bronzeTonal = Color(0xFFE2DAC6);
  static const erroEscuro = Color(0xFFD9826F);
  static const erroClaro = Color(0xFF9A3B2A); // suposição: sem par claro no manual
}

/// Escala de espaço (o `theme.space` do Styled System): múltiplos de 4 dp.
/// Toda margem, recuo e vão das telas sai daqui; nome = múltiplo de 4.
abstract final class Espaco {
  static const x1 = 4.0;
  static const x2 = 8.0;
  static const x3 = 12.0;
  static const x4 = 16.0;
  static const x6 = 24.0;
  static const x8 = 32.0;
  /// Fim das listas com botão flutuante: o último item rola para cima dele.
  static const folgaBotao = 96.0;
  /// Folga do ícone de 24 dentro da caixa de toque de 48 de um IconButton.
  static const recuoIcone = 12.0;
}

/// Escala de tipo (`theme.fontSizes` e `theme.lineHeights`), em sp, com a
/// altura de linha de cada degrau. Cinzel só em títulos curtos; Inter em todo
/// o resto, com algarismos tabulares onde há números. As telas usam os
/// estilos do `TextTheme`, nunca estes números.
abstract final class Tipo {
  static const legenda = (12.0, 16.0); // labelMedium, bodySmall
  static const corpo = (14.0, 20.0); // bodyMedium
  static const corpoGrande = (16.0, 24.0); // bodyLarge, titleMedium
  static const secao = (20.0, 28.0); // titleLarge
  static const titulo = (28.0, 36.0); // headlineMedium
  static const numero = (32.0, 40.0); // displaySmall
}

/// Escala de raio (`theme.radii`): campos, cartões e cápsula das abas,
/// folhas e diálogos. Botões usam a cápsula do Material.
abstract final class Raio {
  static const campo = 12.0;
  static const cartao = 20.0;
  static const folha = 28.0;
}

/// Cores fixas dos macros, iguais em barras, gráficos e legendas.
/// Usar sempre com padrão ou rótulo junto: a cor nunca é a única pista.
class CoresMacros extends ThemeExtension<CoresMacros> {
  const CoresMacros({
    required this.proteina,
    required this.carboidrato,
    required this.gordura,
    required this.calorias,
  });
  final Color proteina, carboidrato, gordura, calorias;

  static const escuro = CoresMacros(
      proteina: Color(0xFFC98B6B),
      carboidrato: Color(0xFF9DAF7C),
      gordura: Color(0xFF7FA3B8),
      calorias: Cores.louro);
  static const claro = CoresMacros(
      proteina: Color(0xFF9A5A3C),
      carboidrato: Color(0xFF5F7340),
      gordura: Color(0xFF3F6A82),
      calorias: Cores.bronze);

  @override
  CoresMacros copyWith() => this;
  @override
  CoresMacros lerp(CoresMacros? other, double t) => t < .5 ? this : (other ?? this);
}

// Papéis do ColorScheme usados como tokens semânticos (doc 14, seção 7):
// surface = fundo; surfaceContainerLow = superfície (cartões, campos);
// surfaceContainer = barras de vidro; surfaceContainerHigh = superfície
// elevada (folhas, diálogos); primary = destaque; secondaryContainer =
// seleção tonal; onSurface e onSurfaceVariant = texto e texto secundário;
// outlineVariant = linha.
ThemeData temaEscuro() => _tema(
      const ColorScheme(
        brightness: Brightness.dark,
        primary: Cores.louro,
        onPrimary: Cores.grafite,
        // Fundo do "Quero" nas cartas de receita.
        primaryContainer: Cores.louroTonal,
        onPrimaryContainer: Cores.marmore,
        secondary: Cores.veio,
        onSecondary: Cores.basalto,
        secondaryContainer: Cores.louroTonal,
        onSecondaryContainer: Cores.marmore,
        error: Cores.erroEscuro,
        onError: Cores.basalto,
        surface: Cores.basalto,
        onSurface: Cores.marmore,
        onSurfaceVariant: Cores.veio,
        surfaceContainerLowest: Cores.basalto,
        surfaceContainerLow: Cores.grafite,
        surfaceContainer: Cores.grafite,
        surfaceContainerHigh: Cores.pedra,
        surfaceContainerHighest: Cores.pedra,
        outline: Cores.veio,
        outlineVariant: Cores.linha,
      ),
      CoresMacros.escuro,
    );

ThemeData temaClaro() => _tema(
      const ColorScheme(
        brightness: Brightness.light,
        primary: Cores.bronze,
        onPrimary: Cores.calcario,
        primaryContainer: Cores.bronzeTonal,
        onPrimaryContainer: Cores.grafite,
        secondary: Cores.pedra,
        onSecondary: Cores.calcario,
        secondaryContainer: Cores.bronzeTonal,
        onSecondaryContainer: Cores.grafite,
        error: Cores.erroClaro,
        onError: Cores.calcario,
        surface: Cores.calcario,
        onSurface: Cores.grafite,
        onSurfaceVariant: Color(0xFF4A5058),
        surfaceContainerLowest: Color(0xFFFFFFFF),
        surfaceContainerLow: Color(0xFFFFFFFF),
        surfaceContainer: Color(0xFFE7E5DF),
        surfaceContainerHigh: Color(0xFFE7E5DF),
        surfaceContainerHighest: Color(0xFFD9D7D0),
        outline: Color(0xFF6B7178),
        outlineVariant: Color(0xFFCFCCC4),
      ),
      CoresMacros.claro,
    );

/// Tema escolhido em Ajustes (doc 03): sistema, claro ou escuro. Guardado
/// em app_meta e lido ao abrir o app.
final modoTema = ValueNotifier(ThemeMode.system);
const chaveTema = 'tema';
const nomesTema = {ThemeMode.system: 'sistema', ThemeMode.light: 'claro', ThemeMode.dark: 'escuro'};
ThemeMode temaDe(String? nome) =>
    nomesTema.entries.firstWhere((e) => e.value == nome, orElse: () => const MapEntry(ThemeMode.system, '')).key;

/// Pesos de luminância (Rec. 709) da matriz de saturação do vidro.
const _pesos = [0.2126, 0.7152, 0.0722];

/// Receita de um vidro (doc 14, seção 6): o desfoque e a matriz de cor
/// aplicados ao que fica atrás, a tinta translúcida por cima e o reflexo
/// branco que desce do alto, por baixo do conteúdo. A matriz satura o que
/// passa por baixo ([saturacao] acima de 1 aviva as cores, como no vidro do
/// iOS) e, nas barras, comprime o brilho para a faixa `piso` a
/// `piso + 255 × escala`: é o que mantém o rótulo acima de 4,5:1 seja o que
/// for que role por baixo (test/barra_de_vidro_test.dart).
class ReceitaVidro {
  const ReceitaVidro(
      {required this.desfoque, required this.saturacao, this.escala = 1, this.piso = 0, required this.tinta, this.reflexo = 0});
  final double desfoque, saturacao, escala, piso, reflexo;
  final Color tinta;

  /// Matriz 4 × 5 do `ColorFilter.matrix`, com o deslocamento em 0 a 255.
  List<double> get matriz => [
        for (var i = 0; i < 3; i++) ...[
          for (var j = 0; j < 3; j++) escala * ((1 - saturacao) * _pesos[j] + (i == j ? saturacao : 0)),
          0,
          piso,
        ],
        0, 0, 0, 1, 0, //
      ];

  ImageFilter get filtro => ImageFilter.compose(
      outer: ColorFilter.matrix(matriz), inner: ImageFilter.blur(sigmaX: desfoque, sigmaY: desfoque));

  /// Tinta com o reflexo do alto: degradê do topo até um terço da altura.
  Gradient get tintaComReflexo => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const [0, .35],
      colors: [Color.alphaBlend(Colors.white.withValues(alpha: reflexo), tinta), tinta]);
}

/// Barras que flutuam (cápsula das abas e topo das abas): desfoque forte e o
/// brilho do que passa por baixo comprimido para o rótulo ficar legível.
ReceitaVidro vidroBarra(ColorScheme c) => c.brightness == Brightness.dark
    ? ReceitaVidro(desfoque: 20, saturacao: 1.8, escala: .4, piso: 8, tinta: c.surfaceContainer.withValues(alpha: .3))
    : ReceitaVidro(desfoque: 20, saturacao: 1.6, escala: .32, piso: 172, tinta: c.surfaceContainer.withValues(alpha: .3));

/// Cartões: atrás deles só passa o fundo, já limitado pelo teste de
/// contraste, então o brilho fica inteiro e só a saturação sobe.
ReceitaVidro vidroCartao(ColorScheme c) => c.brightness == Brightness.dark
    ? ReceitaVidro(desfoque: 12, saturacao: 1.6, escala: .36, piso: 8, tinta: c.surfaceContainerLow.withValues(alpha: .4), reflexo: .05)
    : ReceitaVidro(desfoque: 12, saturacao: 1.4, escala: .6, piso: 100, tinta: c.surfaceContainerLowest.withValues(alpha: .4), reflexo: .35);

/// Sombra que o vidro projeta no fundo, pintada só do lado de fora da forma
/// (por dentro ela escureceria o que se vê através do vidro).
Color sombraVidro(ColorScheme c) =>
    c.brightness == Brightness.dark ? Colors.black.withValues(alpha: .5) : Cores.grafite.withValues(alpha: .16);

/// Campos e botão contornado: a superfície a 86%, sem desfoque, porque
/// recebem texto digitado. Folhas e diálogos quase opacos (94%) porque têm
/// formulário. Contraste conferido em test/barra_de_vidro_test.dart.
Color corPainel(ColorScheme c) => c.surfaceContainerLow.withValues(alpha: .86);
Color corFolha(ColorScheme c) => c.surfaceContainerHigh.withValues(alpha: .94);

/// No claro o botão é bronze e o reflexo clarearia o fundo do rótulo claro.
double reflexoBotao(ColorScheme c) => c.brightness == Brightness.dark ? .18 : 0;

/// Fio da aresta: a cor do canto iluminado (alto à esquerda) e a do canto
/// oposto, onde a luz sai do vidro tingida. No escuro, branco que passa a
/// louro; no claro, branco que passa a uma sombra grafite leve.
(Color, Color) arestaVidro(ColorScheme c) => c.brightness == Brightness.dark
    ? (Colors.white.withValues(alpha: .55), Cores.louro.withValues(alpha: .45))
    : (Colors.white, Cores.grafite.withValues(alpha: .18));

/// Borda de vidro com raio fixo: fio em degradê na aresta, um segundo fio
/// mais fraco por dentro no alto (a espessura do vidro) e, com [reflexo]
/// acima de zero, o brilho que desce do alto. Pinta por cima do conteúdo
/// (é assim que o Material pinta a borda), por isso o reflexo só entra no
/// botão flutuante; os cartões levam o reflexo por baixo ([CartaoVidro]).
class BordaDeVidro extends RoundedRectangleBorder {
  const BordaDeVidro({super.borderRadius, required this.aresta, this.reflexo = 0});
  final (Color, Color) aresta;
  final double reflexo;

  @override
  BordaDeVidro copyWith({BorderSide? side, BorderRadiusGeometry? borderRadius}) =>
      BordaDeVidro(borderRadius: borderRadius ?? this.borderRadius, aresta: aresta, reflexo: reflexo);

  @override
  BordaDeVidro scale(double t) => copyWith(borderRadius: borderRadius * t);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (rect.isEmpty) return;
    final forma = borderRadius.resolve(textDirection).toRRect(rect);
    final (luz, sombra) = aresta;
    if (reflexo > 0) {
      canvas.drawRRect(
          forma,
          Paint()
            ..shader = LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0, .5],
                colors: [Colors.white.withValues(alpha: reflexo), Colors.white.withValues(alpha: 0)]).createShader(rect));
    }
    canvas.drawRRect(
        forma.deflate(.75),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..shader = LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: const [0, .45, 1],
              colors: [luz, luz.withValues(alpha: 0), sombra]).createShader(rect));
    // Brilho difuso por dentro da aresta: a luz que a borda do vidro curva
    // (a refração do Liquid Glass, sem shader). Recortado na forma.
    canvas
      ..save()
      ..clipRRect(forma)
      ..drawRRect(
          forma,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 8
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4)
            ..shader = LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0, .4, 1],
                colors: [luz.withValues(alpha: luz.a * .3), luz.withValues(alpha: 0), sombra.withValues(alpha: sombra.a * .4)])
                .createShader(rect))
      ..restore();
    // Fio de dentro: a luz que entra pela aresta de cima e some antes do meio.
    canvas.drawRRect(
        forma.deflate(2.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0, .3],
              colors: [luz.withValues(alpha: luz.a * .4), luz.withValues(alpha: 0)]).createShader(rect));
  }

  @override
  bool operator ==(Object other) =>
      other is BordaDeVidro && other.borderRadius == borderRadius && other.aresta == aresta && other.reflexo == reflexo;
  @override
  int get hashCode => Object.hash(borderRadius, aresta, reflexo);
}

BordaDeVidro bordaVidro(ColorScheme c, double raio, {double reflexo = 0}) =>
    BordaDeVidro(borderRadius: BorderRadius.all(Radius.circular(raio)), aresta: arestaVidro(c), reflexo: reflexo);

/// Sombra pintada só fora da forma arredondada [raio]: o vidro flutua sobre o
/// fundo sem escurecer o que aparece através dele.
class SombraDeFora extends CustomPainter {
  const SombraDeFora(this.raio, this.cor);
  final BorderRadius raio;
  final Color cor;

  @override
  void paint(Canvas canvas, Size size) {
    final forma = raio.toRRect(Offset.zero & size);
    canvas
      ..save()
      ..clipPath(Path()
        ..fillType = PathFillType.evenOdd
        ..addRect((Offset.zero & size).inflate(40))
        ..addRRect(forma))
      ..drawRRect(forma.shift(const Offset(0, 6)), Paint()..color = cor..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10))
      ..restore();
  }

  @override
  bool shouldRepaint(SombraDeFora old) => old.raio != raio || old.cor != cor;
}

/// Manchas de luz do fundo: cor (no pico), centro em fração da tela e raio
/// em fração da largura. Louro no alto à esquerda e embaixo, um azul frio
/// (a cor da gordura no manual) à direita. O texto pequeno nunca fica direto
/// sobre o fundo (fica em vidro), então as manchas podem ser fortes; os
/// títulos grandes que ficam sobre ele passam de 3:1 no ponto mais difícil
/// (test/barra_de_vidro_test.dart).
List<(Color, Offset, double)> manchasDoFundo(ColorScheme c) {
  final escuro = c.brightness == Brightness.dark;
  const azul = Color(0xFF7FA3B8);
  return [
    (Cores.louro.withValues(alpha: escuro ? .45 : .4), const Offset(.05, .1), 1.0),
    (azul.withValues(alpha: escuro ? .35 : .3), const Offset(1, .5), .9),
    (Cores.louro.withValues(alpha: escuro ? .35 : .35), const Offset(.1, .95), .8),
  ];
}

/// Cor do mármore: a textura (assets/fundo/marmore.png, gerada por
/// tool/marmore/gerar_marmore.py) só tem alfa, e o tema dá a cor. No escuro,
/// veios de mármore claro sobre o basalto; no claro, veios grafite.
Color corDoMarmore(ColorScheme c) =>
    c.brightness == Brightness.dark ? Cores.marmore.withValues(alpha: .26) : Cores.grafite.withValues(alpha: .22);

/// Textura do mármore, carregada uma vez e dividida por todas as rotas.
Future<ui.Image> marmoreDoFundo() => _marmore ??= rootBundle
    .load('assets/fundo/marmore.png')
    .then((dados) => ui.instantiateImageCodec(dados.buffer.asUint8List()))
    .then((codec) => codec.getNextFrame())
    .then((quadro) => quadro.image);
Future<ui.Image>? _marmore;

/// Pinta o fundo: a cor de base, as manchas e o mármore por cima. Público
/// para o teste de contraste pintar o fundo de verdade e achar o ponto mais
/// difícil.
class PintorFundo extends CustomPainter {
  const PintorFundo(this.cores, this.marmore);
  final ColorScheme cores;
  final ui.Image? marmore;

  @override
  void paint(Canvas canvas, Size size) {
    final tela = Offset.zero & size;
    canvas.drawRect(tela, Paint()..color = cores.surface);
    for (final (cor, centro, raio) in manchasDoFundo(cores)) {
      final area = Rect.fromCircle(center: Offset(centro.dx * size.width, centro.dy * size.height), radius: raio * size.width);
      canvas.drawRect(
          area,
          Paint()
            ..shader = RadialGradient(
                stops: const [0, .45, 1],
                colors: [cor, cor.withValues(alpha: cor.a * .5), cor.withValues(alpha: 0)]).createShader(area));
    }
    if (marmore != null) {
      paintImage(
          canvas: canvas,
          rect: tela,
          image: marmore!,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.medium,
          colorFilter: ColorFilter.mode(corDoMarmore(cores), BlendMode.srcIn));
    }
  }

  @override
  bool shouldRepaint(PintorFundo old) => old.cores != cores || old.marmore != marmore;
}

/// Fundo marmorizado atrás de toda tela (entra pela transição de página do
/// tema). Sem ele o vidro fica igual a uma superfície lisa. Pintado numa
/// camada própria: a rolagem não o repinta. O `BackdropGroup` deixa os
/// cartões da página dividirem uma só captura do fundo para o desfoque. Com
/// alto contraste ligado no Android, fica só a cor de base.
class FundoEscalada extends StatefulWidget {
  const FundoEscalada({super.key, required this.child});
  final Widget child;

  @override
  State<FundoEscalada> createState() => _FundoEscaladaState();
}

class _FundoEscaladaState extends State<FundoEscalada> {
  final _grupo = BackdropKey();
  ui.Image? _imagem;

  @override
  void initState() {
    super.initState();
    marmoreDoFundo().then((i) {
      if (mounted) setState(() => _imagem = i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    if (MediaQuery.highContrastOf(context)) return ColoredBox(color: c.surface, child: widget.child);
    return CustomPaint(
        painter: PintorFundo(c, _imagem),
        isComplex: true,
        child: RepaintBoundary(child: BackdropGroup(backdropKey: _grupo, child: widget.child)));
  }
}

/// A transição padrão da plataforma, com o fundo por baixo da página: cada
/// rota fica opaca e as telas (Scaffold transparente) mostram o fundo.
class _TransicaoComFundo extends PageTransitionsBuilder {
  const _TransicaoComFundo();
  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation, Widget child) =>
      const PageTransitionsTheme().buildTransitions(route, context, animation, secondaryAnimation, FundoEscalada(child: child));
}

ThemeData _tema(ColorScheme cores, CoresMacros macros) {
  const tabular = [FontFeature.tabularFigures()];
  final base = ThemeData(colorScheme: cores, fontFamily: 'Inter');
  final t = base.textTheme;
  const botao = Size(64, 48);
  final painel = corPainel(cores), folha = corFolha(cores);
  TextStyle tam((double, double) d) => TextStyle(fontSize: d.$1, height: d.$2 / d.$1);
  const cinzel = TextStyle(fontFamily: 'Cinzel', fontWeight: FontWeight.w600);
  return base.copyWith(
    extensions: [macros],
    // Telas transparentes sobre o FundoEscalada; barras do topo também.
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent, surfaceTintColor: Colors.transparent, scrolledUnderElevation: 0),
    pageTransitionsTheme: PageTransitionsTheme(builders: {
      for (final p in TargetPlatform.values) p: const _TransicaoComFundo(),
    }),
    textTheme: t.copyWith(
      headlineMedium: t.headlineMedium!.merge(tam(Tipo.titulo)).merge(cinzel), // título da tela
      titleLarge: t.titleLarge!.merge(tam(Tipo.secao)).merge(cinzel), // título de seção
      // Título de folha e diálogo: nome de alimento ou receita, longo demais para
      // versalete (revisão de UX, M7). Cinzel fica nas telas e no logotipo.
      headlineSmall: t.headlineSmall!.merge(tam(Tipo.secao)).copyWith(fontWeight: FontWeight.w600),
      displaySmall: t.displaySmall!.merge(tam(Tipo.numero)).copyWith(fontWeight: FontWeight.w600, fontFeatures: tabular),
      titleMedium: t.titleMedium!.merge(tam(Tipo.corpoGrande)),
      bodyLarge: t.bodyLarge!.merge(tam(Tipo.corpoGrande)).copyWith(fontFeatures: tabular),
      bodyMedium: t.bodyMedium!.merge(tam(Tipo.corpo)).copyWith(fontFeatures: tabular),
      bodySmall: t.bodySmall!.merge(tam(Tipo.legenda)),
      labelMedium: t.labelMedium!.merge(tam(Tipo.legenda)).copyWith(fontWeight: FontWeight.w500, letterSpacing: .8),
    ),
    // Raios da escala `Raio`; botões em cápsula (doc 14, seção 6).
    // Cor transparente: a tinta e o desfoque vêm do CartaoVidro por trás.
    cardTheme: CardThemeData(
        elevation: 0, margin: EdgeInsets.zero, color: Colors.transparent, shape: bordaVidro(cores, Raio.cartao)),
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: painel,
        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(Raio.campo)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: botao)),
    outlinedButtonTheme:
        OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: botao, backgroundColor: painel)),
    // Botão principal em vidro tingido do acento, com reflexo forte (brilho
    // de verniz) e o fio na aresta; raio 28 vira cápsula na altura de 56.
    // Segmentos com fundo de vidro: o texto não fica solto no mármore.
    segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
            backgroundColor: WidgetStateProperty.resolveWith(
                (s) => s.contains(WidgetState.selected) ? cores.secondaryContainer : painel))),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cores.primary.withValues(alpha: .94),
        foregroundColor: cores.onPrimary,
        shape: bordaVidro(cores, Raio.folha, reflexo: reflexoBotao(cores))),
    // Lente da aba escolhida cheia do acento, ícone na cor sobre o acento. Rótulo sem espaçamento extra: os
    // cinco cabem na cápsula de vidro em tela de 360 dp (test/barra_de_vidro_test.dart).
    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: cores.primary,
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
          color: s.contains(WidgetState.selected) ? cores.onPrimary : cores.onSurfaceVariant)),
      labelTextStyle: WidgetStateProperty.resolveWith((s) => t.labelMedium!.copyWith(
          letterSpacing: 0,
          color: s.contains(WidgetState.selected) ? cores.onSurface : cores.onSurfaceVariant)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        backgroundColor: folha,
        modalBackgroundColor: folha,
        shape: BordaDeVidro(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(Raio.folha)), aresta: arestaVidro(cores))),
    dialogTheme: DialogThemeData(
        backgroundColor: folha,
        shape: bordaVidro(cores, Raio.folha)),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

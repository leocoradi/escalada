import 'package:material_ui/material_ui.dart';

/// Paleta amarelo e preto (pedido do usuário em 05/12/2026, no lugar do
/// grafite, mármore e louro do manual v1.1; o ícone continua o do manual).
/// O tema escuro é o principal: preto com acento amarelo. O claro inverte o
/// papel: creme com acento preto, e o amarelo fica no fundo e nas seleções.
abstract final class Cores {
  static const breu = Color(0xFF0A0A0B);
  static const carvao = Color(0xFF141416);
  static const grafite = Color(0xFF1D1D20);
  static const chumbo = Color(0xFF2A2A2E);
  static const linha = Color(0xFF3A3A3F);
  static const neve = Color(0xFFF7F6F2);
  static const cinza = Color(0xFFCFCBBF);
  static const amarelo = Color(0xFFFFD60A);
  static const ambar = Color(0xFFFF9F0A);
  /// Amarelo misturado ao preto: seleção tonal no escuro.
  static const mel = Color(0xFF3F3510);
  /// Amarelo claro das seleções no tema claro.
  static const gema = Color(0xFFFFE14D);
  static const creme = Color(0xFFFFFBEB);
  static const tinta = Color(0xFF121212);
  static const erroEscuro = Color(0xFFFF7B6B);
  static const erroClaro = Color(0xFFB3261E);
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
      proteina: Color(0xFFFF8F66),
      carboidrato: Color(0xFF8FD694),
      gordura: Color(0xFF6FB7FF),
      calorias: Cores.amarelo);
  static const claro = CoresMacros(
      proteina: Color(0xFFB3461F),
      carboidrato: Color(0xFF2E7D3A),
      gordura: Color(0xFF1F5F9E),
      calorias: Cores.tinta);

  @override
  CoresMacros copyWith() => this;
  @override
  CoresMacros lerp(CoresMacros? other, double t) => t < .5 ? this : (other ?? this);
}

ThemeData temaEscuro() => _tema(
      const ColorScheme(
        brightness: Brightness.dark,
        primary: Cores.amarelo,
        onPrimary: Cores.tinta,
        // Fundo do "Quero" nas cartas de receita.
        primaryContainer: Cores.mel,
        onPrimaryContainer: Cores.neve,
        secondary: Cores.cinza,
        onSecondary: Cores.breu,
        // Seleção tonal (segmentos, botão tonal).
        secondaryContainer: Cores.mel,
        onSecondaryContainer: Cores.neve,
        error: Cores.erroEscuro,
        onError: Cores.breu,
        surface: Cores.breu,
        onSurface: Cores.neve,
        onSurfaceVariant: Cores.cinza,
        surfaceContainerLowest: Cores.breu,
        surfaceContainerLow: Cores.carvao,
        surfaceContainer: Cores.grafite,
        surfaceContainerHigh: Cores.chumbo,
        surfaceContainerHighest: Cores.chumbo,
        outline: Color(0xFF8E8B82),
        outlineVariant: Cores.linha,
      ),
      CoresMacros.escuro,
    );

ThemeData temaClaro() => _tema(
      const ColorScheme(
        brightness: Brightness.light,
        primary: Cores.tinta,
        onPrimary: Cores.amarelo,
        primaryContainer: Cores.gema,
        onPrimaryContainer: Cores.tinta,
        secondary: Color(0xFF3A3830),
        onSecondary: Cores.creme,
        secondaryContainer: Cores.gema,
        onSecondaryContainer: Cores.tinta,
        error: Cores.erroClaro,
        onError: Cores.creme,
        surface: Cores.creme,
        onSurface: Cores.tinta,
        onSurfaceVariant: Color(0xFF4A473D),
        surfaceContainerLowest: Color(0xFFFFFFFF),
        surfaceContainerLow: Color(0xFFFBF5E0),
        surfaceContainer: Color(0xFFF6EFD6),
        surfaceContainerHigh: Color(0xFFEFE7CB),
        surfaceContainerHighest: Color(0xFFE8DFC0),
        outline: Color(0xFF6E6A5C),
        outlineVariant: Color(0xFFD9D1B5),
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

/// Escala do manual (seção VIII), em sp: Cinzel só em títulos curtos; Inter
/// em todo o resto, com algarismos tabulares onde há números.
/// Opacidade das barras de vidro (doc 14, seção 6): o menor valor que mantém
/// o rótulo acima de 4,5:1 sobre o fundo, um cartão ou um botão do acento por
/// baixo (test/barra_de_vidro_test.dart).
const alfaVidro = 0.85;

/// Vidro do conteúdo (doc 14, seção 6). Painel: cartões, campos e botão
/// contornado; folha: folhas inferiores e diálogos, quase opacas porque têm
/// formulário. Contraste conferido em test/barra_de_vidro_test.dart.
Color corPainel(ColorScheme c) => c.brightness == Brightness.dark
    ? c.surfaceContainerHigh.withValues(alpha: .42)
    : c.surfaceContainerLowest.withValues(alpha: .62);
Color corFolha(ColorScheme c) => c.surfaceContainerHigh.withValues(alpha: .94);

/// Reflexo branco que desce do alto do vidro, até a metade da altura:
/// cartões e cápsula das abas (painel) e botão flutuante (botão). Contados no
/// contraste de test/barra_de_vidro_test.dart.
const reflexoPainel = 0.06;
const reflexoBotao = 0.18;

/// Fio da aresta: a cor do canto iluminado (alto à esquerda) e a do canto
/// oposto. No escuro, branco que passa a amarelo; no claro, branco que passa
/// a uma sombra preta leve.
(Color, Color) arestaVidro(ColorScheme c) => c.brightness == Brightness.dark
    ? (Colors.white.withValues(alpha: .42), Cores.amarelo.withValues(alpha: .38))
    : (Colors.white, Cores.tinta.withValues(alpha: .16));

/// Borda de vidro com raio fixo: fio em degradê na aresta e, com [reflexo]
/// acima de zero, o brilho que desce do alto. Pinta por cima do conteúdo
/// (é assim que o Material pinta a borda), por isso o reflexo é fraco.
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
    final (luz, sombra) = aresta;
    canvas.drawRRect(
        forma.deflate(.5),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..shader = LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [luz, luz.withValues(alpha: 0), sombra]).createShader(rect));
  }

  @override
  bool operator ==(Object other) =>
      other is BordaDeVidro && other.borderRadius == borderRadius && other.aresta == aresta && other.reflexo == reflexo;
  @override
  int get hashCode => Object.hash(borderRadius, aresta, reflexo);
}

BordaDeVidro bordaVidro(ColorScheme c, double raio, {double reflexo = 0}) =>
    BordaDeVidro(borderRadius: BorderRadius.all(Radius.circular(raio)), aresta: arestaVidro(c), reflexo: reflexo);

/// Brilhos do fundo: amarelo no alto à esquerda e âmbar embaixo à direita
/// sobre o preto; no claro, amarelo forte sobre o creme e uma sombra preta.
(Color, Color) brilhosDoFundo(ColorScheme c) => c.brightness == Brightness.dark
    ? (Cores.amarelo.withValues(alpha: .28), Cores.ambar.withValues(alpha: .16))
    : (Cores.amarelo.withValues(alpha: .45), Cores.tinta.withValues(alpha: .06));

/// Fundo com profundidade atrás de toda tela (entra pela transição de página
/// do tema). Sem ele o vidro fica igual a uma superfície lisa. Com alto
/// contraste ligado no Android, fica só a cor de base.
class FundoEscalada extends StatelessWidget {
  const FundoEscalada({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    if (MediaQuery.highContrastOf(context)) return ColoredBox(color: c.surface, child: child);
    final (quente, frio) = brilhosDoFundo(c);
    RadialGradient brilho(Alignment centro, Color cor) =>
        RadialGradient(center: centro, radius: 1.2, colors: [cor, cor.withValues(alpha: 0)]);
    return ColoredBox(
      color: c.surface,
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: brilho(const Alignment(-1, -.35), quente)),
        child: DecoratedBox(
            decoration: BoxDecoration(gradient: brilho(const Alignment(1, .65), frio)), child: child),
      ),
    );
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
  TextStyle cinzel(double tamanho) => TextStyle(
      fontFamily: 'Cinzel', fontSize: tamanho, fontWeight: FontWeight.w600);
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
      headlineMedium: t.headlineMedium!.merge(cinzel(28)), // título da tela
      titleLarge: t.titleLarge!.merge(cinzel(20)), // título de seção
      displaySmall: t.displaySmall!.copyWith(
          fontSize: 32, fontWeight: FontWeight.w600, fontFeatures: tabular),
      bodyLarge: t.bodyLarge!.copyWith(fontSize: 16, fontFeatures: tabular),
      bodyMedium: t.bodyMedium!.copyWith(fontFeatures: tabular),
      labelMedium: t.labelMedium!.copyWith(
          fontSize: 12, fontWeight: FontWeight.w500, letterSpacing: .8),
    ),
    // Escala de raio do vidro: 12 em campos, 20 em cartões, 28 em folhas e
    // diálogos; botões em cápsula (doc 14, seção 6).
    cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: painel,
        shape: bordaVidro(cores, 20, reflexo: reflexoPainel)),
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: painel,
        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: botao)),
    outlinedButtonTheme:
        OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: botao, backgroundColor: painel)),
    // Botão principal em vidro tingido do acento, com reflexo forte (brilho
    // de verniz) e o fio na aresta; raio 28 vira cápsula na altura de 56.
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cores.primary.withValues(alpha: .94),
        foregroundColor: cores.onPrimary,
        shape: bordaVidro(cores, 28, reflexo: reflexoBotao)),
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
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)), aresta: arestaVidro(cores))),
    dialogTheme: DialogThemeData(
        backgroundColor: folha,
        shape: bordaVidro(cores, 28)),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

import 'package:material_ui/material_ui.dart';

/// Cores do manual da marca v1.1 (brand/manual). O tema escuro é o principal;
/// o claro troca o louro pelo bronze para manter o contraste (manual, seção VII).
abstract final class Cores {
  static const basalto = Color(0xFF13161B);
  static const grafite = Color(0xFF1E2227);
  static const pedra = Color(0xFF2A2F35);
  static const linha = Color(0xFF343A41);
  static const marmore = Color(0xFFD8D7D2);
  static const veio = Color(0xFF9AA0A8);
  static const louro = Color(0xFFB4A482);
  static const bronze = Color(0xFF6E5E3C);
  static const calcario = Color(0xFFF2F1ED);
  static const erroEscuro = Color(0xFFD9826F);
  static const erroClaro = Color(0xFF9A3B2A); // suposição: sem par claro no manual
}

/// Cores fixas dos macros, iguais em barras, gráficos e legendas (manual, VII).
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

ThemeData temaEscuro() => _tema(
      const ColorScheme(
        brightness: Brightness.dark,
        primary: Cores.louro,
        onPrimary: Cores.grafite,
        secondary: Cores.veio,
        onSecondary: Cores.basalto,
        // Seleção tonal (segmentos, botão tonal): louro misturado ao grafite.
        secondaryContainer: Color(0xFF3B362B),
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
        secondary: Cores.pedra,
        onSecondary: Cores.calcario,
        secondaryContainer: Color(0xFFE2DAC6),
        onSecondaryContainer: Cores.grafite,
        error: Cores.erroClaro,
        onError: Cores.calcario,
        surface: Cores.calcario,
        onSurface: Cores.grafite,
        onSurfaceVariant: Color(0xFF4A5058),
        surfaceContainerLowest: Color(0xFFFFFFFF),
        surfaceContainerLow: Color(0xFFEAE8E2),
        surfaceContainer: Color(0xFFE7E5DF),
        surfaceContainerHigh: Color(0xFFE1DFD8),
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

/// Escala do manual (seção VIII), em sp: Cinzel só em títulos curtos; Inter
/// em todo o resto, com algarismos tabulares onde há números.
/// Opacidade das barras de vidro (doc 14, seção 6): o menor valor que mantém
/// o rótulo acima de 4,5:1 sobre o fundo, um cartão ou um botão louro por
/// baixo (test/barra_de_vidro_test.dart).
const alfaVidro = 0.85;

/// Vidro do conteúdo (doc 14, seção 6). Painel: cartões, campos e botão
/// contornado; folha: folhas inferiores e diálogos, quase opacas porque têm
/// formulário. Contraste conferido em test/barra_de_vidro_test.dart.
Color corPainel(ColorScheme c) => c.brightness == Brightness.dark
    ? c.surfaceContainerHigh.withValues(alpha: .42)
    : c.surfaceContainerLowest.withValues(alpha: .62);
Color corFolha(ColorScheme c) => c.surfaceContainerHigh.withValues(alpha: .94);

/// Fio da borda do vidro: claro no escuro, como o reflexo na aresta.
BorderSide fioVidro(ColorScheme c) => BorderSide(
    color: c.brightness == Brightness.dark ? const Color(0x1FFFFFFF) : c.outlineVariant.withValues(alpha: .7));

/// Brilhos do fundo: o louro (bronze no claro) no alto à esquerda e um tom
/// frio embaixo à direita, sobre a cor de base do tema.
(Color, Color) brilhosDoFundo(ColorScheme c) => c.brightness == Brightness.dark
    ? (Cores.louro.withValues(alpha: .13), Cores.veio.withValues(alpha: .08))
    : (Cores.bronze.withValues(alpha: .08), const Color(0xFF3F6A82).withValues(alpha: .06));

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
  final painel = corPainel(cores), folha = corFolha(cores), fio = fioVidro(cores);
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
        shape: RoundedRectangleBorder(borderRadius: const BorderRadius.all(Radius.circular(20)), side: fio)),
    inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: painel,
        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: botao)),
    outlinedButtonTheme:
        OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: botao, backgroundColor: painel)),
    // Botão principal em vidro tingido de louro, com o fio claro na aresta.
    floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: cores.primary.withValues(alpha: .94),
        shape: StadiumBorder(side: BorderSide(color: Colors.white.withValues(alpha: .3)))),
    // Lente da aba escolhida com o acento. Rótulo sem espaçamento extra: os
    // cinco cabem na cápsula de vidro em tela de 360 dp (test/barra_de_vidro_test.dart).
    navigationBarTheme: NavigationBarThemeData(
      indicatorColor: cores.primary.withValues(alpha: .22),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
          color: s.contains(WidgetState.selected) ? cores.primary : cores.onSurfaceVariant)),
      labelTextStyle: WidgetStateProperty.resolveWith((s) => t.labelMedium!.copyWith(
          letterSpacing: 0,
          color: s.contains(WidgetState.selected) ? cores.onSurface : cores.onSurfaceVariant)),
    ),
    bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        backgroundColor: folha,
        modalBackgroundColor: folha,
        shape: RoundedRectangleBorder(borderRadius: const BorderRadius.vertical(top: Radius.circular(28)), side: fio)),
    dialogTheme: DialogThemeData(
        backgroundColor: folha,
        shape: RoundedRectangleBorder(borderRadius: const BorderRadius.all(Radius.circular(28)), side: fio)),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

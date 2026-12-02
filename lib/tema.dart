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

/// Escala do manual (seção VIII), em sp: Cinzel só em títulos curtos; Inter
/// em todo o resto, com algarismos tabulares onde há números.
/// Opacidade da barra de abas de vidro (doc 14, seção 6). Com 0,92, o rótulo
/// da aba fica acima de 4,5:1 mesmo com preto ou branco puro por baixo; com
/// 0,8 o rótulo cinza do tema escuro caía para 3,2:1 sobre branco (teste em
/// test/barra_de_vidro_test.dart).
const alfaVidro = 0.92;

ThemeData _tema(ColorScheme cores, CoresMacros macros) {
  const tabular = [FontFeature.tabularFigures()];
  final base = ThemeData(colorScheme: cores, fontFamily: 'Inter');
  final t = base.textTheme;
  const botao = Size(64, 48);
  const raio10 = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10)));
  TextStyle cinzel(double tamanho) => TextStyle(
      fontFamily: 'Cinzel', fontSize: tamanho, fontWeight: FontWeight.w600);
  return base.copyWith(
    extensions: [macros],
    scaffoldBackgroundColor: cores.surface,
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
    // Um raio só para cards, campos, folhas e botões (doc 03).
    cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)))),
    inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)))),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(minimumSize: botao, shape: raio10)),
    // O contornado tinha a cápsula padrão ao lado do cheio de raio 10 ("Agora não" e "Quero").
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(minimumSize: botao, shape: raio10)),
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
    bottomSheetTheme: const BottomSheetThemeData(
        showDragHandle: true,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)))),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

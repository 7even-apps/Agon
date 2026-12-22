import 'package:flutter/material.dart';

/// Cores da marca, como estão no README da raiz.
abstract final class AgonColors {
  static const black = Color(0xFF0F0F0F);
  static const blackSurface = Color(0xFF1C1C1C);
  static const cream = Color(0xFFF2EDE4);
  static const creamSurface = Color(0xFFFBF8F2);
  static const ink = Color(0xFF141414);
  static const orange = Color(0xFFF26B1D);
  static const orangeDark = Color(0xFFB4480B);
  static const gray = Color(0xFF8A8580);
  static const green = Color(0xFF3FB56B);
}

abstract final class AgonFonts {
  static const display = 'Oswald';
  static const body = 'Inter';
}

@immutable
class AgonPalette extends ThemeExtension<AgonPalette> {
  const AgonPalette({
    required this.background,
    required this.surface,
    required this.foreground,
    required this.mutedForeground,
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.border,
    required this.success,
    required this.error,
  });

  final Color background;
  final Color surface;
  final Color foreground;
  final Color mutedForeground;

  /// Laranja dos botões. O texto sobre ele é escuro: branco sobre o laranja
  /// não passa no contraste.
  final Color primary;
  final Color onPrimary;

  /// Destaque em texto e ícones: laranja escuro no claro, laranja no escuro.
  final Color accent;
  final Color border;

  /// Recorde e meta batida.
  final Color success;
  final Color error;

  static const AgonPalette light = AgonPalette(
    background: AgonColors.cream,
    surface: AgonColors.creamSurface,
    foreground: AgonColors.ink,
    mutedForeground: Color(0xFF66615C),
    primary: AgonColors.orange,
    onPrimary: AgonColors.black,
    accent: AgonColors.orangeDark,
    border: Color(0x1F141414),
    success: Color(0xFF2A8A4E),
    error: Color(0xFFB3261E),
  );

  static const AgonPalette dark = AgonPalette(
    background: AgonColors.black,
    surface: AgonColors.blackSurface,
    foreground: AgonColors.cream,
    mutedForeground: AgonColors.gray,
    primary: AgonColors.orange,
    onPrimary: AgonColors.black,
    accent: AgonColors.orange,
    border: Color(0x1FF2EDE4),
    success: AgonColors.green,
    error: Color(0xFFF2B8B5),
  );

  @override
  AgonPalette copyWith({
    Color? background,
    Color? surface,
    Color? foreground,
    Color? mutedForeground,
    Color? primary,
    Color? onPrimary,
    Color? accent,
    Color? border,
    Color? success,
    Color? error,
  }) {
    return AgonPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      foreground: foreground ?? this.foreground,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      border: border ?? this.border,
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  AgonPalette lerp(ThemeExtension<AgonPalette>? other, double t) {
    if (other is! AgonPalette) return this;
    return AgonPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      border: Color.lerp(border, other.border, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}

extension AgonPaletteContext on BuildContext {
  AgonPalette get palette =>
      Theme.of(this).extension<AgonPalette>() ?? AgonPalette.light;
}

abstract final class AgonTheme {
  static ThemeData light() => _build(AgonPalette.light, Brightness.light);

  static ThemeData dark() => _build(AgonPalette.dark, Brightness.dark);

  /// Oswald, para títulos e números (cargas, séries, tempos).
  static TextStyle display(double size, {double weight = 600}) => TextStyle(
    fontFamily: AgonFonts.display,
    fontSize: size,
    fontVariations: [FontVariation('wght', weight)],
    height: 1.1,
  );

  static ThemeData _build(AgonPalette p, Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AgonFonts.body,
    );
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AgonColors.orange,
          brightness: brightness,
        ).copyWith(
          primary: p.primary,
          onPrimary: p.onPrimary,
          surface: p.surface,
          onSurface: p.foreground,
          error: p.error,
          outline: p.border,
        );
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: p.background,
      extensions: [p],
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.foreground,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: display(
          22,
        ).copyWith(color: p.foreground, letterSpacing: 0.5),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: p.primary,
          foregroundColor: p.onPrimary,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: AgonFonts.body,
            fontSize: 16,
            fontVariations: [FontVariation('wght', 600)],
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: p.foreground,
          backgroundColor: p.surface,
          minimumSize: const Size.fromHeight(52),
          side: BorderSide(color: p.border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: AgonFonts.body,
            fontSize: 16,
            fontVariations: [FontVariation('wght', 600)],
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: p.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.border),
        ),
      ),
      dividerTheme: DividerThemeData(color: p.border),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: p.accent),
    );
  }
}

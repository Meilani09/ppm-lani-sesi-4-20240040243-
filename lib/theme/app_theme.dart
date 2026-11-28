import 'package:flutter/material.dart';

/// Palet warna cerah & interaktif (indigo, teal, coral, amber).
class AppColors {
  AppColors._();

  // Light
  static const Color lightBackground = Color(0xFFF6F4FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color indigo = Color(0xFF5B5BD6);
  static const Color violet = Color(0xFF8E54E9);
  static const Color teal = Color(0xFF0F9D8A);
  static const Color coral = Color(0xFFFF6B6B);
  static const Color ink = Color(0xFF1F1B3A);
  static const Color lavenderLine = Color(0xFFE3DEFF);

  // Dark
  static const Color darkBackground = Color(0xFF0F1020);
  static const Color darkSurface = Color(0xFF1A1B33);
  static const Color periwinkle = Color(0xFF9A9BFF);
  static const Color mint = Color(0xFF2DD4BF);
  static const Color salmon = Color(0xFFFF8A8A);
  static const Color mist = Color(0xFFEDEBFF);
  static const Color darkLine = Color(0xFF34365C);
}

class AppTheme {
  AppTheme._();

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.indigo,
    onPrimary: Colors.white,
    secondary: AppColors.teal,
    onSecondary: Colors.white,
    tertiary: AppColors.coral,
    onTertiary: Colors.white,
    error: Color(0xFFD92D20),
    onError: Colors.white,
    surface: AppColors.lightSurface,
    onSurface: AppColors.ink,
    outline: AppColors.lavenderLine,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.periwinkle,
    onPrimary: AppColors.darkBackground,
    secondary: AppColors.mint,
    onSecondary: AppColors.darkBackground,
    tertiary: AppColors.salmon,
    onTertiary: AppColors.darkBackground,
    error: Color(0xFFFF7A70),
    onError: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    onSurface: AppColors.mist,
    outline: AppColors.darkLine,
  );

  static ThemeData get light =>
      _build(_lightScheme, scaffold: AppColors.lightBackground);

  static ThemeData get dark =>
      _build(_darkScheme, scaffold: AppColors.darkBackground);

  /// Gradient header (AppBar & tombol utama), menyesuaikan mode terang/gelap.
  static LinearGradient headerGradient(Brightness brightness) {
    return brightness == Brightness.dark
        ? const LinearGradient(
            colors: [Color(0xFF2B2B7A), Color(0xFF5B2A86)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )
        : const LinearGradient(
            colors: [AppColors.indigo, AppColors.violet],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          );
  }

  static ThemeData _build(ColorScheme scheme, {required Color scaffold}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 2,
        shadowColor: scheme.primary.withAlpha(60),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outline),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.secondary,
        contentTextStyle: TextStyle(
          color: scheme.onSecondary,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: scheme.tertiary,
        textColor: scheme.onTertiary,
      ),
      dividerTheme: DividerThemeData(color: scheme.outline),
    );
  }
}

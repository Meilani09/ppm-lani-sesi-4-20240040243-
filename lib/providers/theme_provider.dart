import 'package:flutter/material.dart';

// ---------------------------------------------------------------------------
// STATE: ThemeProvider (Light / Dark)
// ---------------------------------------------------------------------------
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDark => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}

// ---------------------------------------------------------------------------
// TEMA: palet warna & ThemeData
// ---------------------------------------------------------------------------
/// Palet warna "Indigo Sunset": indigo-violet yang segar, aksen teal & coral.
class AppColors {
  AppColors._();

  // Light mode
  static const Color indigo = Color(0xFF5B4BDB);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color teal = Color(0xFF0F766E);
  static const Color coral = Color(0xFFF2545B);
  static const Color ink = Color(0xFF1F1B3A);
  static const Color mist = Color(0xFFF5F3FF);
  static const Color lavender = Color(0xFFDDD6FE);
  static const Color danger = Color(0xFFD92D20);

  // Dark mode
  static const Color darkBackground = Color(0xFF0F0D1F);
  static const Color darkSurface = Color(0xFF1A1733);
  static const Color periwinkle = Color(0xFFA5B4FC);
  static const Color aqua = Color(0xFF5EEAD4);
  static const Color salmon = Color(0xFFFF8A75);
  static const Color moon = Color(0xFFECEAFF);
  static const Color darkOutline = Color(0xFF3B3566);
}

class AppGradients {
  AppGradients._();

  /// Gradasi utama (AppBar). Menyesuaikan Light / Dark mode.
  static LinearGradient brand(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      // Light: gradasi lavender lembut (teks hitam terbaca jelas).
      // Dark: gradasi indigo-ungu pekat (teks putih terbaca jelas).
      colors: isDark
          ? const [Color(0xFF3730A3), Color(0xFF6D28D9)]
          : const [Color(0xFFE0E7FF), Color(0xFFEDE9FE)],
    );
  }
}

/// Latar bergradasi untuk `AppBar.flexibleSpace`.
class GradientAppBarBackground extends StatelessWidget {
  const GradientAppBarBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(gradient: AppGradients.brand(context)),
    );
  }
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
    error: AppColors.danger,
    onError: Colors.white,
    surface: Colors.white,
    onSurface: AppColors.ink,
    outline: AppColors.lavender,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.periwinkle,
    onPrimary: Color(0xFF1B1647),
    secondary: AppColors.aqua,
    onSecondary: Color(0xFF042F2E),
    tertiary: AppColors.salmon,
    onTertiary: Color(0xFF3B0F08),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF3B0A06),
    surface: AppColors.darkSurface,
    onSurface: AppColors.moon,
    outline: AppColors.darkOutline,
  );

  static ThemeData get light => _build(_lightScheme, scaffold: AppColors.mist);

  static ThemeData get dark =>
      _build(_darkScheme, scaffold: AppColors.darkBackground);

  static ThemeData _build(ColorScheme scheme, {required Color scaffold}) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffold,
      appBarTheme: AppBarTheme(
        // Latar digantikan gradasi (flexibleSpace) di tiap layar.
        backgroundColor: Colors.transparent,
        // Light mode: judul & ikon hitam. Dark mode: putih.
        foregroundColor:
            scheme.brightness == Brightness.dark ? Colors.white : Colors.black87,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 3,
        shadowColor: scheme.primary.withAlpha(70),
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
          elevation: 2,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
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
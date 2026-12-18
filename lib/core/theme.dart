import 'package:material_ui/material_ui.dart';

const _gold = Color(0xFFE5C07B);
const _parchment = Color(0xFFF3EEDD);

/// One dark "midnight" theme for the whole app.
/// The argument is ignored so older calls like buildTheme(Brightness.light) still work.
ThemeData buildTheme([Brightness? brightness]) {
  final colors = ColorScheme.fromSeed(
    seedColor: const Color(0xFF5B3FA8),
    brightness: Brightness.dark,
  ).copyWith(
    primary: _gold,
    onPrimary: const Color(0xFF1B1440),
    primaryContainer: const Color(0x33E5C07B),
    onPrimaryContainer: _gold,
    surface: const Color(0xFF14103A),
    onSurface: _parchment,
    error: const Color(0xFFE5484D),
    onError: Colors.white,
    errorContainer: const Color(0xFF5A1A22),
    onErrorContainer: const Color(0xFFFFDAD6),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colors,
    // Transparent so the animated background shows through every screen.
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      foregroundColor: _parchment,
      titleTextStyle: TextStyle(
        color: _parchment,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0x1AFFFFFF),
      elevation: 0,
      margin: const EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0x22FFFFFF)),
      ),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Color(0xE60B0A24),
      indicatorColor: Color(0x33E5C07B),
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0x1AFFFFFF),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}

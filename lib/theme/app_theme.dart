import 'package:flutter/material.dart';

abstract final class AppTheme {
  // ─── Paleta anos 2000: vinho + preto quente ───────────────────────────────
  static const Color background = Color(0xFF0E0909);
  static const Color surface = Color(0xFF1A1111);
  static const Color surfaceElevated = Color(0xFF231818);
  static const Color wine = Color(0xFF8B1A2A);
  static const Color wineDark = Color(0xFF6A1420);
  static const Color wineLight = Color(0xFFA52535);
  static const Color textPrimary = Color(0xFFE8DCDA);
  static const Color textSecondary = Color(0xFF9A8880);
  static const Color border = Color(0xFF3A2525);
  static const Color divider = Color(0xFF2A1A1A);
  static const Color starColor = Color(0xFFC5922A);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          surface: surface,
          primary: wine,
          secondary: starColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: wine,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
          iconTheme: IconThemeData(color: Colors.white),
          actionsIconTheme: IconThemeData(color: Colors.white),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: surface,
          selectedItemColor: wine,
          unselectedItemColor: textSecondary,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle:
              TextStyle(fontWeight: FontWeight.w700, fontSize: 11),
          unselectedLabelStyle: TextStyle(fontSize: 11),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceElevated,
          hintStyle: const TextStyle(color: textSecondary, fontSize: 13),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: wine, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: wineLight),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(3),
            borderSide: const BorderSide(color: wineLight, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          labelStyle: const TextStyle(color: textSecondary, fontSize: 13),
          prefixIconColor: textSecondary,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: wine,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13,
              letterSpacing: 1,
            ),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: wineLight,
            textStyle: const TextStyle(fontSize: 12),
          ),
        ),
        dividerTheme: const DividerThemeData(
          color: divider,
          thickness: 1,
          space: 1,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: textPrimary, fontSize: 13),
          bodySmall: TextStyle(color: textSecondary, fontSize: 12),
        ),
        useMaterial3: true,
      );
}

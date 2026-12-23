import 'package:flutter/material.dart';

abstract final class BlackGoldTheme {
  static const black = Color(0xFF090909);
  static const panel = Color(0xFF171513);
  static const gold = Color(0xFFD6B15E);
  static const mutedGold = Color(0xFF92743B);
  static const ivory = Color(0xFFF2EEE5);
  static const secondaryText = Color(0xFFB7B0A3);
  static const danger = Color(0xFFE16B62);

  static ThemeData get dark {
    final scheme = const ColorScheme.dark(
      primary: gold,
      secondary: mutedGold,
      surface: panel,
      error: danger,
      onPrimary: black,
      onSecondary: ivory,
      onSurface: ivory,
      onError: black,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: black,
      cardColor: panel,
      appBarTheme: const AppBarTheme(
        backgroundColor: black,
        foregroundColor: ivory,
        centerTitle: false,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: panel,
        labelStyle: const TextStyle(color: secondaryText),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: mutedGold),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF51452F)),
        ),
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFF51452F)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: gold,
          foregroundColor: black,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// Dark Material 3 theme optimised for dense data tables and desktop
/// keyboard navigation.
ThemeData buildAdminTheme() {
  const background = Color(0xFF0F0F17);
  const surface = Color(0xFF1A1A2E);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF7C3AED),
      brightness: Brightness.dark,
      surface: surface,
    ),
    scaffoldBackgroundColor: background,
    cardTheme: const CardThemeData(
      color: surface,
      elevation: 0,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      elevation: 0,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}

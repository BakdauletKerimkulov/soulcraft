import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF0F0820);
  static const card = Color(0xFF1A0F2E);
  static const primary = Color(0xFFA855F7); // purple-500
  static const primaryDark = Color(0xFF7C3AED); // purple-600
  static const indigo = Color(0xFF6366F1);
  static const indigoDark = Color(0xFF4F46E5);
  static const purple100 = Color(0xFFEDE9FE);
  static const purple200 = Color(0xFFDDD6FE);
  static const purple300 = Color(0xFFC4B5FD);
  static const purple400 = Color(0xFFA78BFA);
  static const purple500 = Color(0xFFA855F7);
  static const purple600 = Color(0xFF9333EA);
  static const purple900 = Color(0xFF581C87);
  static const purple950 = Color(0xFF3B0764);
  static const indigo900 = Color(0xFF312E81);
  static const indigo950 = Color(0xFF1E1B4B);
  static const slate900 = Color(0xFF0F172A);
  static const slate400 = Color(0xFF94A3B8);
  static const slate500 = Color(0xFF64748B);
  static const amber400 = Color(0xFFFBBF24);
  static const yellow200 = Color(0xFFFEF08A);
  static const yellow400 = Color(0xFFFACC15);
  static const green500 = Color(0xFF22C55E);
  static const green300 = Color(0xFF86EFAC);
  static const orange400 = Color(0xFFFB923C);
  static const blue300 = Color(0xFF93C5FD);
  static const blue500 = Color(0xFF3B82F6);
  static const blue600 = Color(0xFF2563EB);
  static const pink500 = Color(0xFFEC4899);
  static const red400 = Color(0xFFF87171);

  static const bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [purple950, indigo950, slate900],
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
      surface: AppColors.card,
    ),
    fontFamily: 'Roboto',
    fontFamilyFallback: const ['Noto Color Emoji'],
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
          color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(
          color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(
          color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(
          color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(
          color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      titleSmall: TextStyle(
          color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(color: Colors.white, fontSize: 16),
      bodyMedium: TextStyle(color: Colors.white, fontSize: 14),
      bodySmall: TextStyle(color: Colors.white70, fontSize: 12),
      labelLarge: TextStyle(
          color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(color: Colors.white, fontSize: 14),
      labelSmall: TextStyle(color: Colors.white, fontSize: 12),
    ),
  );
}

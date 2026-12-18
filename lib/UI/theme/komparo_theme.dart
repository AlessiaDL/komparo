import 'package:flutter/material.dart';

class KomparoTheme {
  // Brand colors
  static const Color green = Color(0xFF00A878);
  static const Color red = Color(0xFFFF4458);
  static const Color acidLime = Color(0xFFD6F36A);

  // Light theme colors
  static const Color lightBackground = Color(0xFFF4F1E8);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF25282D);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF22262C);
  static const Color darkSurface = Color(0xFF30363E);
  static const Color darkText = Color(0xFFF2F1EC);

  static ThemeData get light {
    const ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: green,
      onPrimary: Color(0xFFFFFFFF),
      secondary: acidLime,
      onSecondary: lightText,
      error: red,
      onError: Color(0xFFFFFFFF),
      surface: lightBackground,
      onSurface: lightText,
      surfaceContainerLowest: lightSurface,
      surfaceContainerLow: lightSurface,
      surfaceContainer: lightSurface,
      surfaceContainerHigh: Color(0xFFFAF8F3),
      surfaceContainerHighest: Color(0xFFEAE5D8),
      onSurfaceVariant: Color(0xFF555B64),
      outline: Color(0xFFD5CFC0),
      outlineVariant: Color(0xFFE6E1D6),
      inverseSurface: lightText,
      onInverseSurface: darkText,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBackground,
        foregroundColor: lightText,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
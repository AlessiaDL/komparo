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
  static const Color darkGreen = Color(0xFF2CC799);
  static const Color darkRed = Color(0xFFFF6B7A);
  static const Color darkInverse = Color(0xFF14171B);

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

    return _build(colorScheme);
  }

  static ThemeData get dark {
    const ColorScheme colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: darkGreen,
      onPrimary: darkInverse,
      secondary: acidLime,
      onSecondary: lightText,
      error: darkRed,
      onError: darkInverse,
      surface: darkBackground,
      onSurface: darkText,
      surfaceContainerLowest: darkSurface,
      surfaceContainerLow: darkSurface,
      surfaceContainer: darkSurface,
      surfaceContainerHigh: Color(0xFF39404A),
      surfaceContainerHighest: Color(0xFF434A55),
      onSurfaceVariant: Color(0xFFB4B8BE),
      outline: Color(0xFF5F6873),
      outlineVariant: Color(0xFF4A525D),
      inverseSurface: darkInverse,
      onInverseSurface: darkText,
    );

    return _build(colorScheme);
  }

  static ThemeData _build(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerLowest,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );
  }
}
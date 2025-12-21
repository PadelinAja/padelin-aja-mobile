import 'package:flutter/material.dart';

class PadelTheme {
  // Colors from the design
  static const Color primaryBackground = Color(0xFFFEF9F9); // White-ish
  static const Color accentYellow = Color(0xFFFFED2C);
  static const Color accentPurple = Color(0xFF6A1B9A);
  static const Color textColor = Color(0xFF000000);

  static ThemeData light() {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: primaryBackground,
      colorScheme: base.colorScheme.copyWith(
        primary: accentPurple,
        secondary: accentYellow,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: accentPurple,
        elevation: 2,
        foregroundColor: textColor,
        centerTitle: false,
      ),
      textTheme: base.textTheme.copyWith(
        titleLarge: base.textTheme.titleLarge?.copyWith(color: textColor, fontWeight: FontWeight.w600),
        titleMedium: base.textTheme.titleMedium?.copyWith(color: textColor, fontWeight: FontWeight.w600),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(color: textColor, height: 1.4),
        bodySmall: base.textTheme.bodySmall?.copyWith(color: const Color.fromRGBO(0, 0, 0, 0.7)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(backgroundColor: accentYellow, foregroundColor: textColor),
      ),
      // cardTheme left to defaults to avoid API mismatch across Flutter versions
    );
  }
}

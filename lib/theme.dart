import 'package:flutter/material.dart';

/// Couleur depuis un entier RGB (0xRRGGBB) avec opacite optionnelle.
Color col(int rgb, [double opacity = 1.0]) {
  final a = (opacity.clamp(0.0, 1.0) * 255).round();
  return Color((a << 24) | (rgb & 0xFFFFFF));
}

class Pal {
  static const int bg = 0x070A14;
  static const int card = 0x11152B;
  static const int card2 = 0x1A1F3F;
  static const int stroke = 0x262B55;
  static const int violet = 0x8B5CF6;
  static const int cyan = 0x06B6D4;
  static const int sub = 0x9AA3C7;
  static const int muted = 0x6B7399;
  static const int danger = 0xFF6B81;
  static const int ok = 0x34D399;
}

LinearGradient brandGradient([int a = Pal.violet, int b = Pal.cyan]) {
  return LinearGradient(
    colors: [col(a), col(b)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

ThemeData buildTheme() {
  final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: c, width: w),
      );
  return base.copyWith(
    scaffoldBackgroundColor: col(Pal.bg),
    colorScheme: ColorScheme.dark(
      primary: col(Pal.violet),
      secondary: col(Pal.cyan),
      surface: col(Pal.card),
    ),
    textTheme: base.textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: col(Pal.card2),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border(col(Pal.stroke)),
      enabledBorder: border(col(Pal.stroke)),
      focusedBorder: border(col(Pal.violet), 1.6),
      labelStyle: TextStyle(color: col(Pal.sub)),
      hintStyle: TextStyle(color: col(Pal.muted)),
      counterStyle: TextStyle(color: col(Pal.muted)),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: col(Pal.card2),
      contentTextStyle: const TextStyle(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    dialogTheme: DialogTheme(
      backgroundColor: col(Pal.card),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
  );
}

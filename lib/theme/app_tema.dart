import 'package:flutter/material.dart';

class AppTema {
  static const Color arkaplan = Color(0xFFFAFAFA);
  static const Color yuzeY = Color(0xFFFFFFFF);
  static const Color birincil = Color(0xFF1A1A2E);
  static const Color vurgu = Color(0xFFE94560);
  static const Color ikinciMetin = Color(0xFF9E9E9E);
  static const Color ayirici = Color(0xFFF0F0F0);
  static const Color yildiz = Color(0xFFFFC107);

  static ThemeData get tema {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: arkaplan,
      colorScheme: ColorScheme.light(
        primary: birincil,
        secondary: vurgu,
        surface: yuzeY,
        background: arkaplan,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: arkaplan,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
          color: birincil,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        iconTheme: IconThemeData(color: birincil),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: birincil,
          letterSpacing: -1.0,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: birincil,
          letterSpacing: -0.5,
        ),
        titleLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: birincil,
        ),
        bodyMedium: TextStyle(fontSize: 14, color: ikinciMetin, height: 1.6),
        labelSmall: TextStyle(
          fontSize: 11,
          color: ikinciMetin,
          letterSpacing: 0.5,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: yuzeY,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ayirici),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ayirici),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: birincil, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: const TextStyle(color: ikinciMetin, fontSize: 14),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: yuzeY,
        selectedColor: birincil,
        labelStyle: const TextStyle(fontSize: 12, color: birincil),
        secondaryLabelStyle: const TextStyle(fontSize: 12, color: Colors.white),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ayirici),
        ),
      ),
    );
  }
}

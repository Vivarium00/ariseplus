import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary    = Color(0xFF7F77DD);
  static const Color primaryDark= Color(0xFF534AB7);
  static const Color accent     = Color(0xFF1D9E75);
  static const Color coral      = Color(0xFFD85A30);
  static const Color amber      = Color(0xFFEF9F27);
  static const Color background = Color(0xFF1A1A2E);
  static const Color surface    = Color(0xFF12122A);
  static const Color card       = Color(0xFF1E1E3A);
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAAAAAA);
  static const Color textMuted     = Color(0xFF666680);

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      secondary: accent,
      surface: surface,
    ),
    cardColor: card,
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(color: textPrimary, fontSize: 22, fontWeight: FontWeight.w700),
      iconTheme: IconThemeData(color: textPrimary),
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: textPrimary,   fontSize: 28, fontWeight: FontWeight.w700),
      headlineMedium:TextStyle(color: textPrimary,   fontSize: 22, fontWeight: FontWeight.w600),
      titleLarge:    TextStyle(color: textPrimary,   fontSize: 18, fontWeight: FontWeight.w600),
      titleMedium:   TextStyle(color: textPrimary,   fontSize: 16, fontWeight: FontWeight.w500),
      bodyLarge:     TextStyle(color: textSecondary, fontSize: 15),
      bodyMedium:    TextStyle(color: textSecondary, fontSize: 14),
      bodySmall:     TextStyle(color: textMuted,     fontSize: 12),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: card,
      border:         OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF2D2D4E))),
      enabledBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF2D2D4E))),
      focusedBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: primary, width: 2)),
      labelStyle: const TextStyle(color: textMuted),
      hintStyle:  const TextStyle(color: textMuted),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor:   primary,
      unselectedItemColor: textMuted,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),
    useMaterial3: true,
  );
}



import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PulseTheme {
  // Colors
  static const Color background = Color(0xFF131313);
  static const Color primary = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFF4DE082);
  static const Color surfaceDim = Color(0xFF131313);
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceVariant = Color(0xFF353534);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onErrorContainer = Color(0xFFFFDAD6);
  
  static const Color onSurface = Color(0xFFE5E2E1);
  static const Color onSurfaceVariant = Color(0xFFC4C7C8);
  static const Color outline = Color(0xFF8E9192);
  static const Color outlineVariant = Color(0xFF444748);
  
  static ThemeData get themeData {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        background: background,
        surface: background,
        primary: primary,
        secondary: secondary,
        onSurface: onSurface,
        onSurfaceVariant: onSurfaceVariant,
        outline: outline,
        outlineVariant: outlineVariant,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(fontSize: 48, fontWeight: FontWeight.w600, height: 1.1, letterSpacing: -0.02 * 48),
        headlineLarge: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w600, height: 1.2, letterSpacing: -0.01 * 32),
        titleMedium: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, height: 1.4),
        bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6),
        bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5),
        labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, height: 1.0, letterSpacing: 0.05 * 12),
      ),
    );
  }

  static ThemeData get lightThemeData {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF0F0F0),
      colorScheme: const ColorScheme.light(
        surface: Color(0xFFF0F0F0),
        primary: Color(0xFF131313),
        secondary: Color(0xFF4DE082),
        onSurface: Color(0xFF131313),
        onSurfaceVariant: Color(0xFF4A4A4A),
        outline: Color(0xFF8E9192),
        outlineVariant: Color(0xFFD0D0D0),
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(fontSize: 48, fontWeight: FontWeight.w600, height: 1.1, letterSpacing: -0.02 * 48, color: const Color(0xFF131313)),
        headlineLarge: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w600, height: 1.2, letterSpacing: -0.01 * 32, color: const Color(0xFF131313)),
        titleMedium: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, height: 1.4, color: const Color(0xFF131313)),
        bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, height: 1.6, color: const Color(0xFF131313)),
        bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, height: 1.5, color: const Color(0xFF4A4A4A)),
        labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, height: 1.0, letterSpacing: 0.05 * 12, color: const Color(0xFF4A4A4A)),
      ),
    );
  }
}

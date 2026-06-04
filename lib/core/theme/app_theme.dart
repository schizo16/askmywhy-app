import 'package:flutter/material.dart';
import '../design/design_colors.dart';
import '../design/design_radius.dart';
import '../design/design_spacing.dart';
import '../design/design_typography.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DesignColors.midnightInk,
      colorScheme: const ColorScheme.dark(
        primary: DesignColors.moonLavender,
        secondary: DesignColors.dustyRose,
        surface: DesignColors.deepPlum,
        error: DesignColors.error,
        onPrimary: DesignColors.midnightInk,
        onSurface: DesignColors.textIvory,
      ),
      fontFamily: 'sans-serif',

      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: DesignTypography.h3,
        iconTheme: IconThemeData(color: DesignColors.textMist),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignColors.ritualGold,
          foregroundColor: DesignColors.midnightInk,
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xxl, vertical: DesignSpacing.lg),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignRadius.lg),
          ),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignColors.moonLavender,
          side: BorderSide(color: DesignColors.moonLavender.withValues(alpha: 0.3)),
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xxl, vertical: DesignSpacing.lg),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignRadius.lg),
          ),
        ),
      ),

      textTheme: const TextTheme(
        headlineLarge: DesignTypography.h1,
        headlineMedium: DesignTypography.h2,
        headlineSmall: DesignTypography.h3,
        bodyLarge: DesignTypography.bodyLarge,
        bodyMedium: DesignTypography.body,
        bodySmall: DesignTypography.bodySmall,
        labelLarge: DesignTypography.button,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignColors.surfaceGlass,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: const BorderSide(color: DesignColors.borderSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: const BorderSide(color: DesignColors.borderSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: const BorderSide(color: DesignColors.moonLavender, width: 1),
        ),
        labelStyle: const TextStyle(color: DesignColors.textMuted),
        hintStyle: const TextStyle(color: DesignColors.textMuted, fontSize: 14),
        contentPadding: const EdgeInsets.all(DesignSpacing.lg),
      ),

      dividerTheme: const DividerThemeData(
        color: DesignColors.borderSoft,
        thickness: 0.5,
      ),
    );
  }

  static ThemeData get lightTheme {
    // Minimal light theme — app defaults to dark
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF8F1EA),
      colorScheme: const ColorScheme.light(
        primary: DesignColors.moonLavender,
        secondary: DesignColors.dustyRose,
        surface: Colors.white,
        error: DesignColors.error,
        onPrimary: DesignColors.midnightInk,
        onSurface: DesignColors.midnightInk,
      ),
    );
  }
}

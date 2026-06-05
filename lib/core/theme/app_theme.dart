import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../design/design_colors.dart';
import '../design/design_spacing.dart';
import '../design/design_radius.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DesignColors.deepAubergine,
      colorScheme: const ColorScheme.dark(
        primary: DesignColors.lavenderMist,
        secondary: DesignColors.roseAsh,
        surface: DesignColors.plumTaupe,
        error: DesignColors.error,
        onPrimary: DesignColors.ctaText,
        onSurface: DesignColors.warmIvory,
      ),
      fontFamily: GoogleFonts.manrope().fontFamily,

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.cormorantGaramond(fontSize: 18, fontWeight: FontWeight.w600, color: DesignColors.warmIvory),
        iconTheme: const IconThemeData(color: DesignColors.mutedBeige),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignColors.pearlCTA,
          foregroundColor: DesignColors.ctaText,
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.xxl, vertical: DesignSpacing.lg),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          elevation: 0,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignColors.mutedBeige,
          side: BorderSide(color: DesignColors.softBorder),
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.xxl, vertical: DesignSpacing.lg),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignColors.plumTaupe,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: BorderSide(color: DesignColors.softBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: BorderSide(color: DesignColors.softBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignRadius.md),
          borderSide: BorderSide(color: DesignColors.lavenderMist, width: 0.5),
        ),
        labelStyle: const TextStyle(color: DesignColors.softMuted),
        hintStyle: const TextStyle(color: DesignColors.softMuted, fontSize: 14),
        contentPadding: EdgeInsets.all(DesignSpacing.lg),
      ),

      dividerTheme: const DividerThemeData(
        color: DesignColors.softBorder,
        thickness: 0.5,
      ),

      // Subtle page transitions
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF4EDE7),
      colorScheme: const ColorScheme.light(
        primary: DesignColors.lavenderMist,
        secondary: DesignColors.roseAsh,
        surface: Colors.white,
        error: DesignColors.error,
        onPrimary: DesignColors.ctaText,
        onSurface: DesignColors.ctaText,
      ),
    );
  }
}

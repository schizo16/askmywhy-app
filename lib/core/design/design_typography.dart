import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'design_colors.dart';

/// Warm Lunar Editorial typography.
/// Headings: Cormorant Garamond (aesthetic serif).
/// Body: Manrope (clean modern sans).
///
/// Hierarchy: hero → heading → title → body → caption → button.
class DesignTypography {
  // ─── Serif headings — Cormorant Garamond ───
  static TextStyle get hero => GoogleFonts.cormorantGaramond(
    fontSize: 30, fontWeight: FontWeight.w600,
    height: 1.2, letterSpacing: -0.3,
    color: DesignColors.warmIvory,
  )!;

  static TextStyle get heading => GoogleFonts.cormorantGaramond(
    fontSize: 24, fontWeight: FontWeight.w600,
    height: 1.25, letterSpacing: -0.2,
    color: DesignColors.warmIvory,
  )!;

  static TextStyle get title => GoogleFonts.cormorantGaramond(
    fontSize: 18, fontWeight: FontWeight.w600,
    height: 1.3,
    color: DesignColors.warmIvory,
  )!;

  // ─── Sans body — Manrope ───
  static TextStyle get body => GoogleFonts.manrope(
    fontSize: 14, fontWeight: FontWeight.w400,
    height: 1.6,
    color: DesignColors.mutedBeige,
  )!;

  static TextStyle get bodySmall => GoogleFonts.manrope(
    fontSize: 12, fontWeight: FontWeight.w400,
    height: 1.5,
    color: DesignColors.softMuted,
  )!;

  // ─── Labels / UI ───
  static TextStyle get label => GoogleFonts.manrope(
    fontSize: 13, fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    color: DesignColors.lavenderMist,
  )!;

  static TextStyle get caption => GoogleFonts.manrope(
    fontSize: 11, fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    color: DesignColors.softMuted,
  )!;

  // ─── Special ───
  static TextStyle get quote => GoogleFonts.cormorantGaramond(
    fontSize: 16, fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic, height: 1.6,
    color: DesignColors.warmIvory,
  )!;

  static TextStyle get statNumber => GoogleFonts.cormorantGaramond(
    fontSize: 24, fontWeight: FontWeight.w600,
    height: 1.0,
    color: DesignColors.warmIvory,
  )!;

  static TextStyle get stepNumber => GoogleFonts.manrope(
    fontSize: 14, fontWeight: FontWeight.w600,
    height: 1.0,
    color: DesignColors.warmIvory,
  )!;
}

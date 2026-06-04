import 'package:flutter/material.dart';
import 'design_colors.dart';

/// Editorial typography — serif for headings, sans for body.
/// Premium, feminine, warm, never harsh.
class DesignTypography {
  // ─── Serif headings — editorial, soft luxury ───
  static const TextStyle h1 = TextStyle(
    fontFamily: 'serif',
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.3,
    color: DesignColors.textIvory,
  );

  static const TextStyle h2 = TextStyle(
    fontFamily: 'serif',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.2,
    color: DesignColors.textIvory,
  );

  static const TextStyle h3 = TextStyle(
    fontFamily: 'serif',
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: DesignColors.textIvory,
  );

  // ─── Sans body — clean, readable ───
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: DesignColors.textMist,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: DesignColors.textMist,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: DesignColors.textMuted,
  );

  // ─── Special ───
  static const TextStyle button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: DesignColors.textIvory,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.8,
    color: DesignColors.textMuted,
  );

  static const TextStyle quote = TextStyle(
    fontFamily: 'serif',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    height: 1.6,
    color: DesignColors.textIvory,
  );

  // ─── Numeric / stat ───
  static const TextStyle statNumber = TextStyle(
    fontFamily: 'serif',
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 1.0,
    color: DesignColors.textIvory,
  );

  // ─── Ritual step number ───
  static const TextStyle stepNumber = TextStyle(
    fontFamily: 'serif',
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: DesignColors.textIvory,
  );
}

import 'package:flutter/material.dart';
import 'design_colors.dart';

/// Layered shadow system — soft, premium, never harsh.
class DesignShadows {
  static List<BoxShadow> get card => [
    BoxShadow(
      color: DesignColors.midnightInk.withValues(alpha: 0.3),
      blurRadius: 24,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get raised => [
    BoxShadow(
      color: DesignColors.midnightInk.withValues(alpha: 0.4),
      blurRadius: 32,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> get glowLavender => [
    BoxShadow(
      color: DesignColors.moonLavender.withValues(alpha: 0.15),
      blurRadius: 32,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get glowGold => [
    BoxShadow(
      color: DesignColors.ritualGold.withValues(alpha: 0.12),
      blurRadius: 32,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> orb(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.25),
      blurRadius: 24,
      spreadRadius: 4,
    ),
    BoxShadow(
      color: color.withValues(alpha: 0.1),
      blurRadius: 48,
      spreadRadius: 8,
    ),
  ];
}

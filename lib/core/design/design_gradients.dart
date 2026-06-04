import 'package:flutter/material.dart';
import 'design_colors.dart';

/// Curated gradients — minimal, intentional.
class DesignGradients {
  static const List<Color> background = [
    DesignColors.midnightInk,
    DesignColors.deepPlum,
  ];

  static const List<Color> card = [
    DesignColors.deepPlum,
    DesignColors.velvetPurple,
  ];

  static const List<Color> primary = [
    DesignColors.moonLavender,
    Color(0xFF8B74E0),
  ];

  static const List<Color> goldAccent = [
    DesignColors.ritualGold,
    Color(0xFFD4A55A),
  ];

  static const List<Color> roseAccent = [
    DesignColors.dustyRose,
    Color(0xFFC47A92),
  ];

  static BoxDecoration glass({double radius = 24}) {
    return BoxDecoration(
      color: DesignColors.surfaceGlass,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: DesignColors.borderSoft, width: 0.5),
      boxShadow: const [
        BoxShadow(
          color: Color(0x30000000),
          blurRadius: 20,
          offset: Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration elevatedGlass({double radius = 24}) {
    return BoxDecoration(
      color: DesignColors.surfaceRaised,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: DesignColors.borderSoft, width: 0.5),
      boxShadow: const [
        BoxShadow(
          color: Color(0x40000000),
          blurRadius: 32,
          offset: Offset(0, 8),
        ),
      ],
    );
  }
}

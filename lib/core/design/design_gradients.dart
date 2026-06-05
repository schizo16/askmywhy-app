import 'package:flutter/material.dart';
import 'design_colors.dart';

/// Warm Lunar gradients — subtle, no glow overload.
class DesignGradients {
  static const List<Color> background = [
    DesignColors.deepAubergine,
    DesignColors.nightPlum,
  ];

  static const List<Color> card = [
    DesignColors.plumTaupe,
    DesignColors.warmSurface,
  ];

  static const List<Color> primary = [
    DesignColors.lavenderMist,
    Color(0xFFB9A7D8),
  ];

  static BoxDecoration glass({double radius = 18}) {
    return BoxDecoration(
      color: DesignColors.plumTaupe,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: DesignColors.softBorder, width: 0.5),
    );
  }

  static BoxDecoration elevatedGlass({double radius = 18}) {
    return BoxDecoration(
      color: DesignColors.warmSurface,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: DesignColors.softBorder, width: 0.5),
      boxShadow: const [
        BoxShadow(
          color: Color(0x20000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    );
  }
}

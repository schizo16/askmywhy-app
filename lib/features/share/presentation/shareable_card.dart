import 'package:flutter/material.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';

/// Renders content as a shareable Warm Lunar card.
class ShareableCard extends StatelessWidget {
  final String? title;
  final String body;
  final String? subtitle;
  final String? sourceLabel;
  final Widget? trailing;

  const ShareableCard({
    super.key,
    this.title,
    required this.body,
    this.subtitle,
    this.sourceLabel,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.xl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            DesignColors.deepAubergine,
            DesignColors.nightPlum,
          ],
        ),
        borderRadius: BorderRadius.circular(DesignRadius.lg),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Brand
        Row(children: [
          Icon(Icons.auto_awesome, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 12),
          SizedBox(width: 6),
          Text('Ask My Why',
            style: TextStyle(fontSize: 10, color: DesignColors.lavenderMist.withValues(alpha: 0.5), letterSpacing: 1)),
        ]),
        SizedBox(height: DesignSpacing.lg),

        // Source label
        if (sourceLabel != null) ...[
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
            ),
            child: Text(sourceLabel!,
              style: TextStyle(fontSize: 10, color: DesignColors.lavenderMist)),
          ),
          SizedBox(height: DesignSpacing.md),
        ],

        // Title
        if (title != null) ...[
          Text(title!,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.4)),
          SizedBox(height: DesignSpacing.sm),
        ],

        // Body
        Text(body,
          style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.7)),

        // Subtitle
        if (subtitle != null) ...[
          SizedBox(height: DesignSpacing.sm),
          Text(subtitle!,
            style: TextStyle(fontSize: 13, color: DesignColors.lavenderMist, fontStyle: FontStyle.italic)),
        ],

        // Trailing
        if (trailing != null) ...[
          SizedBox(height: DesignSpacing.md),
          trailing!,
        ],

        SizedBox(height: DesignSpacing.lg),

        // Safety
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.sm),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(DesignRadius.sm),
          ),
          child: Text(
            'Thông điệp mang tính phản tư, không phải kết luận chắc chắn.',
            style: TextStyle(fontSize: 9, color: DesignColors.softMuted, height: 1.3)),
        ),
      ]),
    );
  }
}

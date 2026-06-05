import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/utils/haptic_service.dart';
import 'shareable_card.dart';

/// Shows a shareable card in a modal bottom sheet.
/// User can screenshot or save the image.
class ShareSheet {
  static void show({
    required BuildContext context,
    required String body,
    String? title,
    String? subtitle,
    String? sourceLabel,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _ShareSheetContent(
        body: body,
        title: title,
        subtitle: subtitle,
        sourceLabel: sourceLabel,
      ),
    );
  }
}

class _ShareSheetContent extends StatelessWidget {
  final String? title;
  final String body;
  final String? subtitle;
  final String? sourceLabel;

  const _ShareSheetContent({
    this.title,
    required this.body,
    this.subtitle,
    this.sourceLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DesignColors.deepAubergine,
        borderRadius: BorderRadius.vertical(top: Radius.circular(DesignRadius.lg)),
      ),
      child: Padding(
        padding: EdgeInsets.all(DesignSpacing.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: DesignColors.softBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: DesignSpacing.lg),

            // Title
            Text('Chia sẻ thông điệp',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: DesignSpacing.lg),

            // Card preview
            ShareableCard(
              body: body,
              title: title,
              subtitle: subtitle,
              sourceLabel: sourceLabel,
            ),
            SizedBox(height: DesignSpacing.lg),

            // Save guide
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: DesignColors.lavenderMist.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(DesignRadius.md),
              ),
              child: Row(children: [
                Icon(Icons.screenshot_rounded, color: DesignColors.lavenderMist, size: 18),
                SizedBox(width: DesignSpacing.md),
                Expanded(
                  child: Text('Chụp màn hình để lưu thẻ này vào thiết bị của bạn.',
                    style: TextStyle(fontSize: 12, color: DesignColors.lavenderMist, height: 1.4)),
                ),
              ]),
            ),
            SizedBox(height: DesignSpacing.md),

            // Close
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignColors.plumTaupe,
                  foregroundColor: DesignColors.mutedBeige,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.md)),
                  elevation: 0,
                ),
                child: Text('Đóng', style: TextStyle(fontSize: 14)),
              ),
            ),
            SizedBox(height: DesignSpacing.md),
          ],
        ),
      ),
    );
  }
}

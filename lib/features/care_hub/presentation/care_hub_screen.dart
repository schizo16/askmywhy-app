import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';

class CareHubScreen extends StatelessWidget {
  const CareHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(DesignSpacing.screen),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Chăm mình', style: DesignTypography.title),
              SizedBox(height: DesignSpacing.sm),
              Text('Một vài cách nhẹ để đưa cơ thể và cảm xúc quay lại hiện tại.',
                style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5)),
              SizedBox(height: DesignSpacing.xxl),
              // Primary: Breathing
              _primaryCard(context, Icons.air, 'Thở chậm', '1 phút theo nhịp dẫn.', '/calm/breathing'),
              SizedBox(height: DesignSpacing.md),
              _card(context, Icons.touch_app, 'Grounding', '5-4-3-2-1 quay về hiện tại.', '/calm/grounding'),
              SizedBox(height: DesignSpacing.md),
              _card(context, Icons.accessibility_new, 'Body scan', 'Thả lỏng từng phần cơ thể.', '/calm/body-scan'),
              SizedBox(height: DesignSpacing.md),
              _card(context, Icons.water_drop_outlined, 'Chăm mình hôm nay', 'Uống nước và vài điều nhỏ.', '/daily-care'),
              SizedBox(height: DesignSpacing.md),
              _card(context, Icons.nightlight_round, 'Chuẩn bị ngủ', 'Tắt bớt tiếng ồn trong đầu.', '/sleep-winddown'),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _card(BuildContext context, IconData icon, String title, String subtitle, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: DesignColors.lavenderMist, size: 22),
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
            ]),
          ),
          Icon(Icons.chevron_right, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 18),
        ]),
      ),
    );
  }

  Widget _primaryCard(BuildContext context, IconData icon, String title, String subtitle, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.pearlCTA.withValues(alpha: 0.25)),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: DesignColors.pearlCTA.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
            ),
            child: Icon(icon, color: DesignColors.pearlCTA, size: 22),
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
            ]),
          ),
          Icon(Icons.chevron_right, color: DesignColors.pearlCTA.withValues(alpha: 0.6), size: 18),
        ]),
      ),
    );
  }
}

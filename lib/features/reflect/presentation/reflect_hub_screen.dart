import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';

/// Khám phá hub — content discovery for self-reflection tools.
class ReflectHubScreen extends StatelessWidget {
  const ReflectHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Khám phá bản thân', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // Subtitle
            Text(
              'Chọn một cách nhẹ nhàng để nhìn lại mình hôm nay.',
              style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5),
            ),
            SizedBox(height: DesignSpacing.xxl),

            // Feature cards
            _featureCard(
              context,
              icon: Icons.favorite_outline_rounded,
              title: 'Thấu hiểu kết nối',
              subtitle: 'Quiz ngắn để nhìn lại cách bạn yêu, kỳ vọng và giao tiếp.',
              route: '/relationship-reflection',
            ),
            SizedBox(height: DesignSpacing.md),
            _featureCard(
              context,
              icon: Icons.auto_stories_rounded,
              title: 'Tarot theo chủ đề',
              subtitle: 'Rút một lá bài như một biểu tượng phản tư.',
              route: '/tarot-topics',
            ),
            SizedBox(height: DesignSpacing.md),
            _featureCard(
              context,
              icon: Icons.auto_awesome,
              title: 'Lá số tổng hợp',
              subtitle: 'Một bản đồ biểu tượng từ thông tin sinh của bạn.',
              route: '/composite-chart',
            ),
            SizedBox(height: DesignSpacing.md),
            _featureCard(
              context,
              icon: Icons.edit_note_rounded,
              title: 'Nhật ký phản tư',
              subtitle: 'Ghi lại một vài dòng để giữ lại điều bạn vừa nhận ra.',
              route: '/journal',
            ),
            SizedBox(height: DesignSpacing.md),
            _featureCard(
              context,
              icon: Icons.water_drop_outlined,
              title: 'Chăm mình hôm nay',
              subtitle: 'Một vài điều nhỏ để cơ thể và cảm xúc được nhẹ hơn.',
              route: '/daily-care',
            ),
          ]),
        ),
      ),
    );
  }

  Widget _featureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String route,
  }) {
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
              Text(title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 4),
              Text(subtitle,
                style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
            ]),
          ),
          Icon(Icons.chevron_right, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 18),
        ]),
      ),
    );
  }
}

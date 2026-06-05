import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';

/// Entry screen for Lá Số Tổng Hợp.
class CompositeChartEntryScreen extends StatelessWidget {
  const CompositeChartEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Lá số tổng hợp', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: DesignSpacing.lg),
            Text('Một góc nhìn biểu tượng để hiểu thêm về nhịp tính cách, năng lượng và điều bạn đang quan tâm.',
              style: TextStyle(fontSize: 15, color: DesignColors.softMuted, height: 1.5)),
            SizedBox(height: DesignSpacing.xl),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0x12FFFFFF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 14),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Không phải kết luận chắc chắn về tương lai hay số mệnh.',
                    style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
                ),
              ]),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => context.push('/composite-chart/input'),
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 16)),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  backgroundColor: WidgetStatePropertyAll(DesignColors.pearlCTA),
                  foregroundColor: WidgetStatePropertyAll(DesignColors.ctaText),
                  elevation: WidgetStatePropertyAll(0),
                  overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.05)),
                ),
                child: Text('Nhập thông tin sinh',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
            SizedBox(height: DesignSpacing.sm),
            Center(
              child: Text('Không cần đăng nhập',
                style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
            ),
          ]),
        ),
      ),
    );
  }
}

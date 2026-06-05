import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../domain/tarot_topic.dart';

/// Topic selection for tarot-based reflection.
class TarotTopicsScreen extends StatelessWidget {
  const TarotTopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Tarot theo chủ đề', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Bạn muốn nhìn lại điều gì?',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: DesignColors.warmIvory)),
            SizedBox(height: DesignSpacing.sm),
            Text('Không phải để dự đoán chắc chắn. Hãy xem lá bài như một biểu tượng để mở ra một góc nhìn mới.',
              style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5)),
            SizedBox(height: DesignSpacing.xxl),
            ...TarotTopic.values.map((t) => Padding(
              padding: EdgeInsets.only(bottom: DesignSpacing.md),
              child: GestureDetector(
                onTap: () => context.push('/tarot-topics/reading', extra: t),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(DesignSpacing.xl),
                  decoration: BoxDecoration(
                    color: DesignColors.plumTaupe,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: DesignColors.softBorder),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(t.title,
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
                        SizedBox(height: 4),
                        Text(t.subtitle,
                          style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
                      ]),
                    ),
                    Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 20),
                  ]),
                ),
              ),
            )),
          ]),
        ),
      ),
    );
  }
}

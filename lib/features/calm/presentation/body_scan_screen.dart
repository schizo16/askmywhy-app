import 'package:flutter/material.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_typography.dart';

class BodyScanScreen extends StatefulWidget {
  const BodyScanScreen({super.key});

  @override
  State<BodyScanScreen> createState() => _BodyScanScreenState();
}

class _BodyScanScreenState extends State<BodyScanScreen> {
  int _currentStep = 0;

  final _steps = [
    {'label': 'Thả lỏng vai', 'instruction': 'Nhẹ nhàng đưa vai lên rồi thả xuống. Cảm nhận phần vai được thả lỏng.'},
    {'label': 'Thả lỏng hàm', 'instruction': 'Mở miệng nhẹ, thả lỏng hàm. Răng không cần cắn chặt.'},
    {'label': 'Cảm nhận hơi thở', 'instruction': 'Đặt tay lên bụng. Cảm nhận bụng phồng lên khi hít vào, xẹp xuống khi thở ra.'},
    {'label': 'Thả lỏng tay', 'instruction': 'Từ từ thả lỏng cánh tay, bàn tay, từng ngón tay.'},
    {'label': 'Thả lỏng chân', 'instruction': 'Thả lỏng đùi, bắp chân, bàn chân. Cảm nhận toàn bộ cơ thể đang được thư giãn.'},
  ];

  @override
  Widget build(BuildContext context) {
    final step = _steps[_currentStep];
    final isLast = _currentStep == _steps.length - 1;

    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(DesignSpacing.screen),
            child: Column(children: [
              // Top bar
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                GestureDetector(
                  onTap: () => context.safePop(),
                  child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
                ),
                Text('Body Scan',
                  style: DesignTypography.caption.copyWith(color: DesignColors.softMuted)),
              ]),
              SizedBox(height: DesignSpacing.lg),

              // Step counter
              Center(
                child: Text(
                  'Bước ${_currentStep + 1} / ${_steps.length}',
                  style: DesignTypography.bodySmall,
                ),
              ),
              SizedBox(height: DesignSpacing.section),

              // Step content
              Expanded(
                child: Center(
                  child: MysticCard(
                    glow: true,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(
                        step['label'] as String,
                        style: DesignTypography.title.copyWith(fontSize: 24),
                      ),
                      SizedBox(height: DesignSpacing.xl),
                      Text(
                        step['instruction'] as String,
                        textAlign: TextAlign.center,
                        style: DesignTypography.body.copyWith(height: 1.7),
                      ),
                    ]),
                  ),
                ),
              ),

              // Next/complete button
              SizedBox(
                width: double.infinity,
                child: MysticButton(
                  label: isLast ? 'Hoàn thành' : 'Tiếp theo',
                  onPressed: () {
                    if (isLast) {
                      context.safePop();
                    } else {
                      setState(() => _currentStep++);
                    }
                  },
                ),
              ),
              SizedBox(height: DesignSpacing.lg),
            ]),
          ),
        ),
      ),
    );
  }
}

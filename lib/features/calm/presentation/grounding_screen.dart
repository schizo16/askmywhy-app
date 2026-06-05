import 'package:flutter/material.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_typography.dart';

class GroundingScreen extends StatefulWidget {
  const GroundingScreen({super.key});

  @override
  State<GroundingScreen> createState() => _GroundingScreenState();
}

class _GroundingScreenState extends State<GroundingScreen> {
  int _currentStep = 0;

  final _steps = [
    {'label': '5 thứ bạn nhìn thấy', 'icon': Icons.visibility, 'prompt': 'Nhìn quanh và kể tên 5 thứ bạn thấy.'},
    {'label': '4 thứ bạn chạm vào', 'icon': Icons.touch_app, 'prompt': 'Cảm nhận 4 thứ bạn đang chạm vào.'},
    {'label': '3 âm thanh bạn nghe', 'icon': Icons.hearing, 'prompt': 'Lắng nghe 3 âm thanh quanh bạn.'},
    {'label': '2 mùi hương bạn ngửi', 'icon': Icons.air, 'prompt': 'Nhận ra 2 mùi hương trong không khí.'},
    {'label': '1 điều bạn cần ngay lúc này', 'icon': Icons.favorite, 'prompt': 'Một điều bạn đang cần nhất bây giờ là gì?'},
  ];

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
    } else {
      context.safePop();
    }
  }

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
                Text('Grounding',
                  style: DesignTypography.caption.copyWith(color: DesignColors.softMuted)),
              ]),
              SizedBox(height: DesignSpacing.lg),

              // Progress
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_steps.length, (i) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 3),
                    width: i == _currentStep ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i <= _currentStep
                          ? DesignColors.lavenderMist
                          : DesignColors.softBorder.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              SizedBox(height: DesignSpacing.section),

              // Step content
              Expanded(
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(step['icon'] as IconData,
                    size: 64, color: DesignColors.lavenderMist),
                  SizedBox(height: DesignSpacing.xl),
                  Text(
                    step['label'] as String,
                    style: DesignTypography.title,
                  ),
                  SizedBox(height: DesignSpacing.lg),
                  Text(
                    step['prompt'] as String,
                    textAlign: TextAlign.center,
                    style: DesignTypography.body.copyWith(height: 1.6),
                  ),
                ]),
              ),

              // Next button
              SizedBox(
                width: double.infinity,
                child: MysticButton(
                  label: isLast ? 'Hoàn thành' : 'Tiếp theo',
                  onPressed: _nextStep,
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

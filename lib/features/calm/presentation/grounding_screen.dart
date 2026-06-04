import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

/// Grounding exercise using 5-4-3-2-1 senses technique.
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
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = _steps[_currentStep];
    final isLast = _currentStep == _steps.length - 1;

    return Scaffold(
      backgroundColor: _softNightBg,
      appBar: AppBar(
        title: const Text('Grounding'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Progress
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_steps.length, (i) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: i == _currentStep ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i <= _currentStep
                          ? AppColors.primaryLight
                          : Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 48),

              // Step content
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(step['icon'] as IconData,
                        size: 64, color: AppColors.primaryLight),
                    const SizedBox(height: 24),
                    Text(
                      step['label'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      step['prompt'] as String,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              // Next button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryLight,
                    foregroundColor: AppColors.surface,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(isLast ? 'Hoàn thành' : 'Tiếp theo'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft night background color for grounding screen.
const Color _softNightBg = Color(0xFF1a1a2e);

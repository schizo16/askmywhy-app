import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';

/// Body scan exercise — guided relaxation.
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

    return Scaffold(
      backgroundColor: const Color(0xFF1E1B4B),
      appBar: AppBar(
        title: const Text('Body Scan'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                'Bước ${_currentStep + 1} / ${_steps.length}',
                style: const TextStyle(color: Colors.white54, fontSize: 14),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      step['label'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      step['instruction'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (isLast) {
                      context.pop();
                    } else {
                      setState(() => _currentStep++);
                    }
                  },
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

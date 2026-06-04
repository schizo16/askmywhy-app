/// Calm preset configuration.
class CalmPreset {
  final String state;
  final String module;
  final String? soundscape;
  final String? hapticPattern;
  final String visualTheme;
  final int durationSeconds;
  final String? introText;

  const CalmPreset({
    required this.state,
    required this.module,
    this.soundscape,
    this.hapticPattern,
    this.visualTheme = 'calm_dark',
    this.durationSeconds = 60,
    this.introText,
  });
}

/// Static calm presets (local).
class CalmPresets {
  static const List<CalmPreset> presets = [
    CalmPreset(
      state: 'stress',
      module: 'breathing',
      soundscape: 'rain',
      hapticPattern: 'slow_breathing',
      visualTheme: 'calm_dark',
      durationSeconds: 60,
      introText: 'Hít vào chậm. Giữ một chút. Thở ra dài hơn. Không cần làm gì khác trong lúc này.',
    ),
    CalmPreset(
      state: 'anxiety',
      module: 'grounding',
      soundscape: 'white_noise',
      hapticPattern: 'calm_pulse',
      visualTheme: 'soft_night',
      durationSeconds: 120,
      introText: 'Khi đầu óc chạy quá nhanh, mình thử quay lại với hiện tại bằng những điều đang ở quanh mình.',
    ),
    CalmPreset(
      state: 'low_mood',
      module: 'reflection',
      soundscape: 'warm_ambient',
      hapticPattern: 'soft_tap',
      visualTheme: 'warm_safe',
      durationSeconds: 90,
      introText: 'Bây giờ chưa cần giải quyết mọi chuyện. Mục tiêu chỉ là để cơ thể được thả lỏng dần.',
    ),
    CalmPreset(
      state: 'sleep_issue',
      module: 'body_scan',
      soundscape: 'night',
      hapticPattern: 'calm_pulse',
      visualTheme: 'sleep_night',
      durationSeconds: 120,
      introText: 'Thả lỏng vai. Thả lỏng hàm. Cảm nhận hơi thở. Thả lỏng tay. Thả lỏng chân.',
    ),
    CalmPreset(
      state: 'stable',
      module: 'daily_reflection',
      soundscape: 'soft_bell',
      hapticPattern: 'soft_tap',
      visualTheme: 'soft_morning',
      durationSeconds: 60,
      introText: 'Dành một phút để dừng lại và cảm nhận.',
    ),
  ];

  static CalmPreset? getPresetForState(String state) {
    try {
      return presets.firstWhere((p) => p.state == state);
    } catch (_) {
      return null;
    }
  }
}

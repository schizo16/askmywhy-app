import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/checkin_result.dart';

/// Rule-based recommendation engine (local, no backend needed).
/// Maps mood + reason tags to calm module suggestions.
class MoodRecommendationEngine {
  static CheckInResult recommend(MoodType mood, List<ReasonTag> tags) {
    final tagSet = tags.toSet();

    // Stress pattern: stressed/angry/tired + work/family/money
    if ((mood == MoodType.stressed || mood == MoodType.angry || mood == MoodType.tired) &&
        (tagSet.contains(ReasonTag.workStudy) ||
         tagSet.contains(ReasonTag.money) ||
         tagSet.contains(ReasonTag.family))) {
      return const CheckInResult(
        predictedState: 'stress',
        stressLevel: 72,
        energyLevel: 'low',
        recommendedModule: 'breathing',
        moduleDurationSeconds: 60,
        soundscape: 'rain',
        hapticPattern: 'slow_breathing',
        visualTheme: 'calm_dark',
        reflectionPrompt: 'Điều gì đang làm bạn căng nhất hôm nay?',
        suggestedAction: 'Thử thở chậm trong 60 giây trước khi làm việc tiếp.',
      );
    }

    // Anxiety pattern: anxious + future/money
    if (mood == MoodType.anxious ||
        tagSet.contains(ReasonTag.future) ||
        tagSet.contains(ReasonTag.money)) {
      return const CheckInResult(
        predictedState: 'anxiety',
        stressLevel: 75,
        energyLevel: 'medium',
        recommendedModule: 'grounding',
        moduleDurationSeconds: 120,
        soundscape: 'white_noise',
        hapticPattern: 'calm_pulse',
        visualTheme: 'soft_night',
        reflectionPrompt: 'Hãy kể tên 5 điều bạn nhìn thấy ngay bây giờ.',
        suggestedAction: 'Thử bài tập grounding để quay về hiện tại.',
      );
    }

    // Low mood: sad/empty/unmotivated
    if (mood == MoodType.sad || mood == MoodType.empty || mood == MoodType.unmotivated) {
      return const CheckInResult(
        predictedState: 'low_mood',
        stressLevel: 45,
        energyLevel: 'low',
        recommendedModule: 'reflection',
        moduleDurationSeconds: 90,
        soundscape: 'warm_ambient',
        hapticPattern: 'soft_tap',
        visualTheme: 'warm_safe',
        reflectionPrompt: 'Điều gì đang làm bạn nặng lòng nhất?',
        suggestedAction: 'Viết ra một điều nhỏ bạn có thể làm hôm nay.',
      );
    }

    // Sleep issue: tired + sleep
    if (mood == MoodType.tired && tagSet.contains(ReasonTag.sleep)) {
      return const CheckInResult(
        predictedState: 'sleep_issue',
        stressLevel: 50,
        energyLevel: 'low',
        recommendedModule: 'body_scan',
        moduleDurationSeconds: 120,
        soundscape: 'night',
        hapticPattern: 'calm_pulse',
        visualTheme: 'sleep_night',
        reflectionPrompt: 'Thả lỏng từng phần cơ thể...',
        suggestedAction: 'Thử body scan trước khi ngủ.',
      );
    }

    // Happy/peaceful
    if (mood == MoodType.happy || mood == MoodType.peaceful) {
      return const CheckInResult(
        predictedState: 'stable',
        stressLevel: 20,
        energyLevel: 'high',
        recommendedModule: 'daily_reflection',
        moduleDurationSeconds: 60,
        soundscape: 'soft_bell',
        hapticPattern: 'soft_tap',
        visualTheme: 'soft_morning',
        reflectionPrompt: 'Điều gì hôm nay khiến bạn thấy tốt?',
        suggestedAction: 'Ghi lại một điều tích cực hôm nay.',
      );
    }

    // Default / stable
    return const CheckInResult(
      predictedState: 'stable',
      stressLevel: 30,
      energyLevel: 'medium',
      recommendedModule: 'daily_reflection',
      moduleDurationSeconds: 60,
      soundscape: 'none',
      hapticPattern: 'soft_tap',
      visualTheme: 'soft_morning',
      reflectionPrompt: 'Bạn đang cảm thấy thế nào ngay lúc này?',
      suggestedAction: 'Dành một phút để hít thở sâu.',
    );
  }
}

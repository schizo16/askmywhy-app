import 'package:intl/intl.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/checkin_result.dart';
import 'mood_copy.dart';

class MoodRecommendationEngine {
  static String _stateKey(MoodType mood, List<ReasonTag> tags) {
    final tagSet = tags.toSet();

    if ((mood == MoodType.stressed || mood == MoodType.angry || mood == MoodType.tired) &&
        (tagSet.contains(ReasonTag.workStudy) ||
         tagSet.contains(ReasonTag.money) ||
         tagSet.contains(ReasonTag.family))) {
      return 'stress';
    }

    if (mood == MoodType.anxious ||
        tagSet.contains(ReasonTag.future) ||
        tagSet.contains(ReasonTag.money)) {
      return 'anxiety';
    }

    if (mood == MoodType.sad || mood == MoodType.empty || mood == MoodType.unmotivated) {
      return 'low_mood';
    }

    if (mood == MoodType.tired && tagSet.contains(ReasonTag.sleep)) {
      return 'sleep_issue';
    }

    if (mood == MoodType.happy || mood == MoodType.peaceful) {
      return 'stable_positive';
    }

    return 'stable';
  }

  static CheckInResult recommend(MoodType mood, List<ReasonTag> tags, {String? seed}) {
    final tagSet = tags.toSet();
    final stateKey = _stateKey(mood, tags);
    final effectiveSeed = seed ?? DateFormat('yyyy-MM-dd').format(DateTime.now());

    final result = _buildResult(stateKey, tagSet, effectiveSeed);
    return result;
  }

  static CheckInResult _buildResult(String stateKey, Set<ReasonTag> tagSet, String seed) {
    switch (stateKey) {
      case 'stress':
        return CheckInResult(
          predictedState: 'stress',
          stressLevel: 72,
          energyLevel: 'low',
          recommendedModule: 'breathing',
          moduleDurationSeconds: 60,
          soundscape: 'rain',
          hapticPattern: 'slow_breathing',
          visualTheme: 'calm_dark',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );

      case 'anxiety':
        return CheckInResult(
          predictedState: 'anxiety',
          stressLevel: 75,
          energyLevel: 'medium',
          recommendedModule: 'grounding',
          moduleDurationSeconds: 120,
          soundscape: 'white_noise',
          hapticPattern: 'calm_pulse',
          visualTheme: 'soft_night',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );

      case 'low_mood':
        return CheckInResult(
          predictedState: 'low_mood',
          stressLevel: 45,
          energyLevel: 'low',
          recommendedModule: 'reflection',
          moduleDurationSeconds: 90,
          soundscape: 'warm_ambient',
          hapticPattern: 'soft_tap',
          visualTheme: 'warm_safe',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );

      case 'sleep_issue':
        return CheckInResult(
          predictedState: 'sleep_issue',
          stressLevel: 50,
          energyLevel: 'low',
          recommendedModule: 'body_scan',
          moduleDurationSeconds: 120,
          soundscape: 'night',
          hapticPattern: 'calm_pulse',
          visualTheme: 'sleep_night',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );

      case 'stable_positive':
        return CheckInResult(
          predictedState: 'stable',
          stressLevel: 20,
          energyLevel: 'high',
          recommendedModule: 'daily_reflection',
          moduleDurationSeconds: 60,
          soundscape: 'soft_bell',
          hapticPattern: 'soft_tap',
          visualTheme: 'soft_morning',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );

      default:
        return CheckInResult(
          predictedState: 'stable',
          stressLevel: 30,
          energyLevel: 'medium',
          recommendedModule: 'daily_reflection',
          moduleDurationSeconds: 60,
          soundscape: 'none',
          hapticPattern: 'soft_tap',
          visualTheme: 'soft_morning',
          reflectionPrompt: MoodCopy.reflectionPrompt(stateKey, seed: seed),
          suggestedAction: MoodCopy.suggestedAction(stateKey, seed: seed),
        );
    }
  }
}

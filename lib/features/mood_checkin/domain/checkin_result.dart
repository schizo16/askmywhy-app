
/// Result returned after mood check-in.
/// Contains recommendation from the rule engine.
class CheckInResult {
  final String? checkinId;
  final String predictedState;
  final int stressLevel;
  final String energyLevel;
  final String recommendedModule;
  final int moduleDurationSeconds;
  final String? soundscape;
  final String? hapticPattern;
  final String visualTheme;
  final String? reflectionPrompt;
  final String? suggestedAction;

  const CheckInResult({
    this.checkinId,
    required this.predictedState,
    required this.stressLevel,
    required this.energyLevel,
    required this.recommendedModule,
    this.moduleDurationSeconds = 60,
    this.soundscape,
    this.hapticPattern,
    this.visualTheme = 'calm_dark',
    this.reflectionPrompt,
    this.suggestedAction,
  });

  factory CheckInResult.fromBackend(Map<String, dynamic> json) {
    return CheckInResult(
      checkinId: json['checkin_id'],
      predictedState: json['predicted_state'] ?? 'stable',
      stressLevel: json['stress_level'] ?? 30,
      energyLevel: json['energy_level'] ?? 'medium',
      recommendedModule: json['recommended_module'] ?? 'daily_reflection',
      moduleDurationSeconds: json['module_duration_seconds'] ?? 60,
      soundscape: json['soundscape'],
      hapticPattern: json['haptic_pattern'],
      visualTheme: json['visual_theme'] ?? 'soft_morning',
      reflectionPrompt: json['reflection_prompt'],
      suggestedAction: json['suggested_action'],
    );
  }
}

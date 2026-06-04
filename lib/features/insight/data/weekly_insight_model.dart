/// Weekly insight data model.
class WeeklyInsight {
  final String weekRange;
  final String dominantMood;
  final List<String> topReasonTags;
  final String stressTrend;
  final String energyTrend;
  final String? tarotTheme;
  final String summary;
  final String? nextWeekSuggestion;

  const WeeklyInsight({
    required this.weekRange,
    this.dominantMood = 'neutral',
    this.topReasonTags = const [],
    this.stressTrend = 'stable',
    this.energyTrend = 'stable',
    this.tarotTheme,
    this.summary = '',
    this.nextWeekSuggestion,
  });

  factory WeeklyInsight.fromJson(Map<String, dynamic> json) => WeeklyInsight(
    weekRange: json['week_range'] ?? '',
    dominantMood: json['dominant_mood'] ?? 'neutral',
    topReasonTags: (json['top_reason_tags'] as List?)?.cast<String>() ?? [],
    stressTrend: json['stress_trend'] ?? 'stable',
    energyTrend: json['energy_trend'] ?? 'stable',
    tarotTheme: json['tarot_theme'],
    summary: json['summary'] ?? '',
    nextWeekSuggestion: json['next_week_suggestion'],
  );

  /// Generate a simple local insight from mood data.
  factory WeeklyInsight.local({
    required String weekRange,
    required String dominantMood,
    required List<String> topReasonTags,
    required String summary,
  }) {
    return WeeklyInsight(
      weekRange: weekRange,
      dominantMood: dominantMood,
      topReasonTags: topReasonTags,
      stressTrend: 'stable',
      energyTrend: 'stable',
      summary: summary,
    );
  }
}

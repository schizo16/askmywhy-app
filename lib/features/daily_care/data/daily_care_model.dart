import 'dart:convert';

/// Daily care log — water + care actions, local-first.
class DailyCareLog {
  final String date; // yyyy-MM-dd
  final int waterMl;
  final int waterGoalMl;
  final List<String> completedActions; // action keys
  final DateTime updatedAt;

  const DailyCareLog({
    required this.date,
    this.waterMl = 0,
    this.waterGoalMl = 1500,
    this.completedActions = const [],
    required this.updatedAt,
  });

  /// Creates a log for today with default values.
  factory DailyCareLog.today(String date) {
    return DailyCareLog(date: date, updatedAt: DateTime.now());
  }

  DailyCareLog copyWith({
    String? date,
    int? waterMl,
    int? waterGoalMl,
    List<String>? completedActions,
    DateTime? updatedAt,
  }) {
    return DailyCareLog(
      date: date ?? this.date,
      waterMl: waterMl ?? this.waterMl,
      waterGoalMl: waterGoalMl ?? this.waterGoalMl,
      completedActions: completedActions ?? this.completedActions,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  double get waterPercent => waterGoalMl > 0 ? (waterMl / waterGoalMl).clamp(0, 1) : 0.0;

  Map<String, dynamic> toJson() => {
    'date': date,
    'water_ml': waterMl,
    'water_goal_ml': waterGoalMl,
    'completed_actions': completedActions,
    'updated_at': updatedAt.toIso8601String(),
  };

  factory DailyCareLog.fromJson(Map<String, dynamic> j) => DailyCareLog(
    date: j['date'] as String,
    waterMl: j['water_ml'] as int? ?? 0,
    waterGoalMl: j['water_goal_ml'] as int? ?? 1500,
    completedActions: (j['completed_actions'] as List?)?.cast<String>() ?? [],
    updatedAt: j['updated_at'] != null
        ? DateTime.parse(j['updated_at'] as String)
        : DateTime.now(),
  );
}

/// Care action definition.
class CareAction {
  final String key;
  final String label;

  const CareAction({required this.key, required this.label});

  static const List<CareAction> all = [
    CareAction(key: 'drink_water', label: 'Uống nước'),
    CareAction(key: 'breathe', label: 'Thở chậm 1 phút'),
    CareAction(key: 'write', label: 'Viết một dòng'),
    CareAction(key: 'relax_shoulders', label: 'Thả lỏng vai'),
    CareAction(key: 'rest_eyes', label: 'Nghỉ mắt 5 phút'),
  ];
}

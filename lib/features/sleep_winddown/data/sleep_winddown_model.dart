/// Sleep wind-down daily log — local-first.
class SleepWinddownLog {
  final String date;
  final List<String> completedSteps;
  final String? note;
  final bool reminderEnabled;
  final int reminderHour;
  final int reminderMinute;
  final DateTime updatedAt;

  const SleepWinddownLog({
    required this.date,
    this.completedSteps = const [],
    this.note,
    this.reminderEnabled = false,
    this.reminderHour = 22,
    this.reminderMinute = 30,
    required this.updatedAt,
  });

  factory SleepWinddownLog.today(String date) {
    return SleepWinddownLog(date: date, updatedAt: DateTime.now());
  }

  SleepWinddownLog copyWith({
    String? date,
    List<String>? completedSteps,
    String? note,
    bool? reminderEnabled,
    int? reminderHour,
    int? reminderMinute,
    DateTime? updatedAt,
  }) {
    return SleepWinddownLog(
      date: date ?? this.date,
      completedSteps: completedSteps ?? this.completedSteps,
      note: note ?? this.note,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  bool get isComplete => completedSteps.contains('breathe') && completedSteps.contains('write') && completedSteps.contains('choose');

  Map<String, dynamic> toJson() => {
    'date': date,
    'completed_steps': completedSteps,
    'note': note,
    'reminder_enabled': reminderEnabled,
    'reminder_hour': reminderHour,
    'reminder_minute': reminderMinute,
    'updated_at': updatedAt.toIso8601String(),
  };

  factory SleepWinddownLog.fromJson(Map<String, dynamic> j) => SleepWinddownLog(
    date: j['date'] as String,
    completedSteps: (j['completed_steps'] as List?)?.cast<String>() ?? [],
    note: j['note'] as String?,
    reminderEnabled: j['reminder_enabled'] as bool? ?? false,
    reminderHour: j['reminder_hour'] as int? ?? 22,
    reminderMinute: j['reminder_minute'] as int? ?? 30,
    updatedAt: j['updated_at'] != null
        ? DateTime.parse(j['updated_at'] as String)
        : DateTime.now(),
  );
}

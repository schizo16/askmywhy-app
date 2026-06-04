import 'mood.dart';
import 'reason_tag.dart';

/// Core domain model for a mood check-in.
class MoodCheckIn {
  final String? id;
  final MoodType mood;
  final List<ReasonTag> reasonTags;
  final String? note;
  final DateTime localTime;
  final DateTime? createdAt;

  MoodCheckIn({
    this.id,
    required this.mood,
    this.reasonTags = const [],
    this.note,
    DateTime? localTime,
    this.createdAt,
  }) : localTime = localTime ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'mood': mood.apiValue,
    'reason_tags': reasonTags.map((t) => t.apiValue).toList(),
    if (note != null) 'note': note,
    'local_time': localTime.toIso8601String(),
    if (id != null) 'id': id,
  };

  factory MoodCheckIn.fromJson(Map<String, dynamic> json) => MoodCheckIn(
    id: json['id'],
    mood: MoodType.fromApi(json['mood'] ?? 'neutral'),
    reasonTags: (json['reason_tags'] as List?)
        ?.map((t) => ReasonTag.fromApi(t.toString()))
        .toList() ?? [],
    note: json['note'],
    localTime: json['local_time'] != null
        ? DateTime.parse(json['local_time'])
        : null,
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'])
        : null,
  );
}

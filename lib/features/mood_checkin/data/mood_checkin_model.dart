import 'dart:convert';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/mood_checkin.dart';

/// Data model for persisting mood check-ins locally.
/// Also handles serialization for the profiling/mood backend endpoint.
class MoodCheckinModel {
  static const _storageKey = 'mood_checkins';
  static const _latestKey = 'latest_checkin';

  /// Serialize a list of check-ins to JSON string.
  static String encodeList(List<MoodCheckIn> items) {
    return jsonEncode(items.map((e) => toMap(e)).toList());
  }

  /// Deserialize a list of check-ins from JSON string.
  static List<MoodCheckIn> decodeList(String json) {
    final list = jsonDecode(json) as List;
    return list.map((e) => fromMap(e as Map<String, dynamic>)).toList();
  }

  /// Convert to backend profiling/mood format.
  static Map<String, dynamic> toBackendPayload(MoodCheckIn checkin) {
    return {
      'mood': checkin.mood.apiValue,
      'message': checkin.note ?? '',
      'score': _moodToScore(checkin.mood),
      'date': checkin.localTime.toIso8601String().substring(0, 10),
    };
  }

  static int _moodToScore(MoodType mood) {
    switch (mood) {
      case MoodType.happy: return 9;
      case MoodType.peaceful: return 8;
      case MoodType.neutral: return 6;
      case MoodType.tired: return 4;
      case MoodType.anxious: return 3;
      case MoodType.stressed: return 2;
      case MoodType.sad: return 3;
      case MoodType.angry: return 2;
      case MoodType.empty: return 3;
      case MoodType.unmotivated: return 3;
    }
  }

  static Map<String, dynamic> toMap(MoodCheckIn c) => {
    'id': c.id,
    'mood': c.mood.apiValue,
    'reason_tags': c.reasonTags.map((t) => t.apiValue).toList(),
    'note': c.note,
    'local_time': c.localTime.toIso8601String(),
    'created_at': c.createdAt?.toIso8601String(),
  };

  static MoodCheckIn fromMap(Map<String, dynamic> m) => MoodCheckIn(
    id: m['id'],
    mood: MoodType.fromApi(m['mood'] ?? 'neutral'),
    reasonTags: (m['reason_tags'] as List?)
        ?.map((t) => ReasonTag.fromApi(t.toString()))
        .toList() ?? [],
    note: m['note'],
    localTime: m['local_time'] != null ? DateTime.parse(m['local_time']) : null,
    createdAt: m['created_at'] != null ? DateTime.parse(m['created_at']) : null,
  );
}

import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';

/// Local-first mood check-in — stored in SharedPreferences as JSON list.
@immutable
class LocalMoodCheckin {
  final String id;
  final MoodType mood;
  final List<ReasonTag> reasonTags;
  final String? note;
  final String predictedState;
  final int stressLevel;
  final String energyLevel;
  final String recommendedModule;
  final DateTime createdAt;

  const LocalMoodCheckin({
    required this.id,
    required this.mood,
    this.reasonTags = const [],
    this.note,
    this.predictedState = 'stable',
    this.stressLevel = 30,
    this.energyLevel = 'medium',
    this.recommendedModule = 'daily_reflection',
    required this.createdAt,
  });

  String get dateKey => '${createdAt.year}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}';

  Map<String, dynamic> toJson() => {
    'id': id,
    'mood': mood.name,
    'reason_tags': reasonTags.map((t) => t.name).toList(),
    'note': note,
    'predicted_state': predictedState,
    'stress_level': stressLevel,
    'energy_level': energyLevel,
    'recommended_module': recommendedModule,
    'created_at': createdAt.toIso8601String(),
  };

  factory LocalMoodCheckin.fromJson(Map<String, dynamic> json) => LocalMoodCheckin(
    id: json['id'] ?? '',
    mood: MoodType.values.firstWhere((m) => m.name == json['mood'], orElse: () => MoodType.neutral),
    reasonTags: (json['reason_tags'] as List?)?.map((t) => ReasonTag.values.firstWhere((r) => r.name == t, orElse: () => ReasonTag.unknown)).toList() ?? [],
    note: json['note'],
    predictedState: json['predicted_state'] ?? 'stable',
    stressLevel: json['stress_level'] ?? 30,
    energyLevel: json['energy_level'] ?? 'medium',
    recommendedModule: json['recommended_module'] ?? 'daily_reflection',
    createdAt: DateTime.parse(json['created_at']),
  );
}

/// JSON list storage wrapper for mood check-ins.
class LocalMoodStore {
  static const _key = 'local_mood_checkins';

  static Future<List<LocalMoodCheckin>> loadAll(LocalStorage storage) async {
    final raw = storage.getJsonList(_key);
    if (raw == null) return [];
    return raw.map((e) => LocalMoodCheckin.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<void> save(LocalStorage storage, LocalMoodCheckin checkin) async {
    final all = await loadAll(storage);
    all.add(checkin);
    await storage.setJsonList(_key, all.map((e) => e.toJson()).toList());
  }

  static Future<LocalMoodCheckin?> latest(LocalStorage storage) async {
    final all = await loadAll(storage);
    if (all.isEmpty) return null;
    all.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return all.first;
  }

  static Future<List<LocalMoodCheckin>> forDate(LocalStorage storage, DateTime date) async {
    final key = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final all = await loadAll(storage);
    return all.where((c) => c.dateKey == key).toList();
  }

  static Future<List<LocalMoodCheckin>> forMonth(LocalStorage storage, int year, int month) async {
    final all = await loadAll(storage);
    return all.where((c) => c.createdAt.year == year && c.createdAt.month == month).toList();
  }

  static Future<List<LocalMoodCheckin>> forWeek(LocalStorage storage, DateTime weekEnd) async {
    final weekStart = weekEnd.subtract(const Duration(days: 6));
    final all = await loadAll(storage);
    return all.where((c) =>
      c.createdAt.isAfter(weekStart.subtract(const Duration(hours: 1))) &&
      c.createdAt.isBefore(weekEnd.add(const Duration(hours: 24)))
    ).toList();
  }

  static Future<int> streak(LocalStorage storage) async {
    final all = await loadAll(storage);
    if (all.isEmpty) return 0;
    final dates = all.map((c) => c.dateKey).toSet().toList()..sort();
    if (dates.isEmpty) return 0;

    int count = 0;
    final today = DateTime.now();
    for (int i = dates.length - 1; i >= 0; i--) {
      final parts = dates[i].split('-').map(int.parse).toList();
      final checkDate = DateTime(parts[0], parts[1], parts[2]);
      final expected = today.subtract(Duration(days: count));
      if (checkDate.year == expected.year && checkDate.month == expected.month && checkDate.day == expected.day) {
        count++;
      } else {
        break;
      }
    }
    return count;
  }

  static Future<void> clear(LocalStorage storage) async {
    await storage.remove(_key);
  }
}

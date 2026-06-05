import 'package:flutter/foundation.dart';
import '../../../core/storage/local_storage.dart';
import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';

/// Local-first mood check-in with sync state.
/// Stored in SharedPreferences as JSON list.
@immutable
class LocalMoodCheckin {
  final String id; // used as client_id for backend idempotency
  final MoodType mood;
  final List<ReasonTag> reasonTags;
  final String? note;
  final String predictedState;
  final int stressLevel;
  final String energyLevel;
  final String recommendedModule;
  final String? soundscape;
  final String? hapticPattern;
  final String? visualTheme;
  final DateTime createdAt;

  // Sync state
  final bool synced;
  final String? serverId;
  final DateTime? syncedAt;
  final String? syncError;

  const LocalMoodCheckin({
    required this.id,
    required this.mood,
    this.reasonTags = const [],
    this.note,
    this.predictedState = 'stable',
    this.stressLevel = 30,
    this.energyLevel = 'medium',
    this.recommendedModule = 'daily_reflection',
    this.soundscape,
    this.hapticPattern,
    this.visualTheme,
    required this.createdAt,
    this.synced = false,
    this.serverId,
    this.syncedAt,
    this.syncError,
  });

  LocalMoodCheckin copyWith({
    bool? synced,
    String? serverId,
    DateTime? syncedAt,
    String? syncError,
  }) {
    return LocalMoodCheckin(
      id: id,
      mood: mood,
      reasonTags: reasonTags,
      note: note,
      predictedState: predictedState,
      stressLevel: stressLevel,
      energyLevel: energyLevel,
      recommendedModule: recommendedModule,
      soundscape: soundscape,
      hapticPattern: hapticPattern,
      visualTheme: visualTheme,
      createdAt: createdAt,
      synced: synced ?? this.synced,
      serverId: serverId ?? this.serverId,
      syncedAt: syncedAt ?? this.syncedAt,
      syncError: syncError ?? this.syncError,
    );
  }

  String get dateKey => '${createdAt.year}-${createdAt.month.toString().padLeft(2, '0')}-${createdAt.day.toString().padLeft(2, '0')}';

  bool get needsSync => !synced && syncError == null;
  bool get hasSyncError => syncError != null;

  Map<String, dynamic> toJson() => {
    'id': id,
    'mood': mood.name,
    'reason_tags': reasonTags.map((t) => t.name).toList(),
    'note': note,
    'predicted_state': predictedState,
    'stress_level': stressLevel,
    'energy_level': energyLevel,
    'recommended_module': recommendedModule,
    if (soundscape != null) 'soundscape': soundscape,
    if (hapticPattern != null) 'haptic_pattern': hapticPattern,
    if (visualTheme != null) 'visual_theme': visualTheme,
    'created_at': createdAt.toIso8601String(),
    'synced': synced,
    if (serverId != null) 'server_id': serverId,
    if (syncedAt != null) 'synced_at': syncedAt!.toIso8601String(),
    if (syncError != null) 'sync_error': syncError,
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
    soundscape: json['soundscape'],
    hapticPattern: json['haptic_pattern'],
    visualTheme: json['visual_theme'],
    createdAt: DateTime.parse(json['created_at']),
    synced: json['synced'] ?? false,
    serverId: json['server_id'],
    syncedAt: json['synced_at'] != null ? DateTime.parse(json['synced_at']) : null,
    syncError: json['sync_error'],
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

  /// Update a check-in in-place (used for marking sync status).
  static Future<void> update(LocalStorage storage, LocalMoodCheckin updated) async {
    final all = await loadAll(storage);
    final idx = all.indexWhere((c) => c.id == updated.id);
    if (idx == -1) return;
    all[idx] = updated;
    await storage.setJsonList(_key, all.map((e) => e.toJson()).toList());
  }

  /// Get all check-ins that need sync (not synced, no error).
  static Future<List<LocalMoodCheckin>> pendingSync(LocalStorage storage) async {
    final all = await loadAll(storage);
    return all.where((c) => c.needsSync).toList();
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

  static Future<int> syncedCount(LocalStorage storage) async {
    final all = await loadAll(storage);
    return all.where((c) => c.synced).length;
  }

  static Future<void> clear(LocalStorage storage) async {
    await storage.remove(_key);
  }
}

import 'dart:convert';
import '../../../core/storage/local_storage.dart';

class ListeningProgress {
  final int totalPoints;
  final int currentStreak;
  final String? lastCheckinDate;
  final DateTime updatedAt;

  const ListeningProgress({
    this.totalPoints = 0,
    this.currentStreak = 0,
    this.lastCheckinDate,
    required this.updatedAt,
  });

  ListeningProgress copyWith({
    int? totalPoints,
    int? currentStreak,
    String? lastCheckinDate,
    DateTime? updatedAt,
  }) {
    return ListeningProgress(
      totalPoints: totalPoints ?? this.totalPoints,
      currentStreak: currentStreak ?? this.currentStreak,
      lastCheckinDate: lastCheckinDate ?? this.lastCheckinDate,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'total_points': totalPoints,
    'current_streak': currentStreak,
    'last_checkin_date': lastCheckinDate,
    'updated_at': updatedAt.toIso8601String(),
  };

  factory ListeningProgress.fromJson(Map<String, dynamic> j) => ListeningProgress(
    totalPoints: j['total_points'] as int? ?? 0,
    currentStreak: j['current_streak'] as int? ?? 0,
    lastCheckinDate: j['last_checkin_date'] as String?,
    updatedAt: j['updated_at'] != null
        ? DateTime.tryParse(j['updated_at'] as String) ?? DateTime.now()
        : DateTime.now(),
  );

  static final ListeningProgress empty = ListeningProgress(updatedAt: DateTime.fromMillisecondsSinceEpoch(0));
}

class ListeningProgressStore {
  static const _key = 'listening_progress';

  static Future<ListeningProgress> load(LocalStorage storage) async {
    final raw = storage.getString(_key);
    if (raw == null) return ListeningProgress.empty;
    try {
      return ListeningProgress.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return ListeningProgress.empty;
    }
  }

  static Future<void> save(LocalStorage storage, ListeningProgress progress) async {
    await storage.setString(_key, jsonEncode(progress.toJson()));
  }

  /// Record a check-in for today. Only counts once per local date.
  /// Returns the updated progress.
  static Future<ListeningProgress> recordCheckin(LocalStorage storage, String todayDate) async {
    final current = await load(storage);

    if (current.lastCheckinDate == todayDate) {
      return current;
    }

    final yesterday = _dayBefore(todayDate);
    final isConsecutive = current.lastCheckinDate == yesterday;
    final newStreak = isConsecutive ? current.currentStreak + 1 : 1;

    final updated = current.copyWith(
      totalPoints: current.totalPoints + 1,
      currentStreak: newStreak,
      lastCheckinDate: todayDate,
    );

    await save(storage, updated);
    return updated;
  }

  static String _dayBefore(String date) {
    final parts = date.split('-').map(int.parse).toList();
    final d = DateTime.utc(parts[0], parts[1], parts[2]);
    final prev = d.subtract(const Duration(days: 1));
    return '${prev.year}-${prev.month.toString().padLeft(2, '0')}-${prev.day.toString().padLeft(2, '0')}';
  }
}

import 'dart:convert';
import '../../../core/storage/local_storage.dart';
import 'daily_care_model.dart';

/// Local store for daily care logs.
class DailyCareStore {
  static const _prefix = 'daily_care_';

  /// Load today's log. Creates default if none exists.
  static Future<DailyCareLog> today(LocalStorage storage) async {
    final date = _todayDate();
    final raw = storage.getJson('$_prefix$date');
    if (raw != null) {
      return DailyCareLog.fromJson(raw);
    }
    return DailyCareLog.today(date);
  }

  /// Save log for its date.
  static Future<void> save(LocalStorage storage, DailyCareLog log) async {
    await storage.setJson('$_prefix${log.date}', log.toJson());
  }

  /// Load a specific date's log.
  static Future<DailyCareLog?> load(LocalStorage storage, String date) async {
    final raw = storage.getJson('$_prefix$date');
    if (raw == null) return null;
    return DailyCareLog.fromJson(raw);
  }

  static String _todayDate() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }
}

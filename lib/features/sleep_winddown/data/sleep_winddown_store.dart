import '../../../core/storage/local_storage.dart';
import 'sleep_winddown_model.dart';

/// Local store for sleep wind-down logs.
class SleepWinddownStore {
  static const _prefix = 'sleep_winddown_';

  static Future<SleepWinddownLog> today(LocalStorage storage) async {
    final date = _todayDate();
    final raw = storage.getJson('$_prefix$date');
    if (raw != null) {
      return SleepWinddownLog.fromJson(raw);
    }
    return SleepWinddownLog.today(date);
  }

  static Future<void> save(LocalStorage storage, SleepWinddownLog log) async {
    await storage.setJson('$_prefix${log.date}', log.toJson());
  }

  static String _todayDate() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }
}

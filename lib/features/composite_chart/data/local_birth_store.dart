import '../../../core/storage/local_storage.dart';
import '../domain/birth_profile.dart';

/// Stores birth profile locally for composite chart.
class LocalBirthStore {
  static const _key = 'composite_birth_profile';

  static Future<void> save(LocalStorage storage, BirthProfile profile) async {
    await storage.setJson(_key, profile.toJson());
  }

  static BirthProfile? load(LocalStorage storage) {
    final json = storage.getJson(_key);
    if (json == null) return null;
    return BirthProfile.fromJson(json);
  }

  static Future<void> clear(LocalStorage storage) async {
    await storage.remove(_key);
  }
}

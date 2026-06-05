import 'package:flutter/foundation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import 'local_mood_checkin.dart';

/// Syncs local mood check-ins to backend POST /api/v1/mood/check-in.
/// Fires in background — never blocks UI.
class MoodSyncService {
  final ApiClient _api;
  final LocalStorage _storage;

  MoodSyncService(this._api, this._storage);

  /// Sync a single check-in. Returns true if sync succeeded (or was already synced).
  Future<bool> syncOne(LocalMoodCheckin checkin) async {
    if (checkin.synced) return true;

    try {
      final response = await _api.post<Map<String, dynamic>>(
        '/api/v1/mood/check-in',
        data: _buildRequest(checkin),
        parser: (data) => data as Map<String, dynamic>,
      );

      if (response.data != null) {
        final serverId = response.data!['id']?.toString();
        final updated = checkin.copyWith(
          synced: true,
          serverId: serverId,
          syncedAt: DateTime.now(),
          syncError: null,
        );
        await LocalMoodStore.update(_storage, updated);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('[MoodSync] Failed to sync ${checkin.id}: $e');
      final updated = checkin.copyWith(
        syncError: e.toString(),
      );
      await LocalMoodStore.update(_storage, updated);
      return false;
    }
  }

  /// Sync all pending check-ins. Fires in background.
  Future<void> syncPending() async {
    final pending = await LocalMoodStore.pendingSync(_storage);
    for (final checkin in pending) {
      await syncOne(checkin);
    }
  }

  /// Build the backend request body following docs/mood_checkin_api.md.
  Map<String, dynamic> _buildRequest(LocalMoodCheckin c) {
    return {
      'client_id': c.id,
      'mood': c.mood.apiValue,
      'reason_tags': c.reasonTags.map((t) => t.apiValue).toList(),
      if (c.note != null) 'note': c.note,
      'predicted_state': c.predictedState,
      'stress_level': c.stressLevel,
      'energy_level': c.energyLevel,
      if (c.recommendedModule.isNotEmpty) 'recommended_module': c.recommendedModule,
      if (c.soundscape != null) 'soundscape': c.soundscape,
      if (c.hapticPattern != null) 'haptic_pattern': c.hapticPattern,
      if (c.visualTheme != null) 'visual_theme': c.visualTheme,
      'local_created_at': c.createdAt.toIso8601String(),
    };
  }
}

/// Static helper to trigger pending sync (used from App startup / auth restore).
class MoodSyncHelper {
  static Future<void> triggerPendingSync(LocalStorage storage, ApiClient api) async {
    final pending = await LocalMoodStore.pendingSync(storage);
    if (pending.isEmpty) return;
    final service = MoodSyncService(api, storage);
    await service.syncPending();
  }
}

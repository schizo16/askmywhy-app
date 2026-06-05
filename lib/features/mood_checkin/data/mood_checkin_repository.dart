import 'dart:convert';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/mood_checkin.dart';
import '../domain/checkin_result.dart';
import 'mood_recommendation_engine.dart';
import 'mood_checkin_model.dart';
import '../../recommendation/data/listening_progress.dart';

/// Repository for mood check-in operations.
/// Local-first: saves to local storage, optionally syncs to backend.
class MoodCheckinRepository {
  final LocalStorage _storage;
  final ApiClient? _apiClient;

  MoodCheckinRepository(this._storage, [this._apiClient]);

  // --- Local operations ---

  Future<List<MoodCheckIn>> getAllCheckins() async {
    final data = _storage.getMoodData();
    if (data == null) return [];
    try {
      return MoodCheckinModel.decodeList(data);
    } catch (_) {
      return [];
    }
  }

  Future<List<MoodCheckIn>> getCheckinsForMonth(int year, int month) async {
    final all = await getAllCheckins();
    return all.where((c) =>
      c.localTime.year == year && c.localTime.month == month
    ).toList();
  }

  Future<MoodCheckIn?> getLatestCheckin() async {
    final all = await getAllCheckins();
    if (all.isEmpty) return null;
    all.sort((a, b) => b.localTime.compareTo(a.localTime));
    return all.first;
  }

  Future<CheckInResult> submitCheckin({
    required MoodType mood,
    required List<ReasonTag> reasonTags,
    String? note,
  }) async {
    final checkin = MoodCheckIn(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      mood: mood,
      reasonTags: reasonTags,
      note: note,
    );

    // Save locally
    final all = await getAllCheckins();
    all.add(checkin);
    await _storage.setMoodData(MoodCheckinModel.encodeList(all));
    await _storage.setString('latest_checkin', jsonEncode(MoodCheckinModel.toMap(checkin)));

    final todayDate = '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}';
    await ListeningProgressStore.recordCheckin(_storage, todayDate);

    // Generate recommendation using rule engine
    final result = MoodRecommendationEngine.recommend(mood, reasonTags);

    // Try sync to backend if authenticated
    if (_apiClient != null) {
      try {
        await _apiClient!.post(
          '/api/v1/profiling/mood',
          data: MoodCheckinModel.toBackendPayload(checkin),
        );
      } catch (_) {
        // Silently fail sync — local data is preserved
      }
    }

    return result;
  }
}

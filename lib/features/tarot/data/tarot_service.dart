import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'tarot_model.dart';

/// Service for Tarot API calls.
class TarotService {
  final ApiClient _client;

  TarotService(this._client);

  /// Get daily card (same card all day for same user).
  Future<DailyCardResult> getDailyCard() async {
    final response = await _client.get<DailyCardResult>(
      '/api/v1/tarot/daily-card',
      parser: (data) => DailyCardResult.fromJson(data as Map<String, dynamic>),
    );
    if (response.data == null) {
      throw const ApiException(404, 'Không lấy được lá bài hôm nay');
    }
    return response.data!;
  }

  /// Perform a tarot reading.
  Future<TarotReading> performReading({
    String? spreadId,
    String? question,
    String? category,
  }) async {
    final response = await _client.post<TarotReading>(
      '/api/v1/tarot/reading',
      data: {
        if (spreadId != null) 'spread_id': spreadId,
        if (question != null) 'question': question,
        if (category != null) 'category': category,
      },
      parser: (data) => TarotReading.fromJson(data as Map<String, dynamic>),
    );
    if (response.data == null) {
      throw const ApiException(500, 'Không thực hiện được trải bài');
    }
    return response.data!;
  }

  /// Get list of spreads.
  Future<List<dynamic>> getSpreads() async {
    final response = await _client.get<List<dynamic>>(
      '/api/v1/tarot/spreads',
    );
    return response.data ?? [];
  }

  /// Get reading history.
  Future<List<dynamic>> getHistory() async {
    final response = await _client.get<List<dynamic>>(
      '/api/v1/tarot/history',
    );
    return response.data ?? [];
  }
}

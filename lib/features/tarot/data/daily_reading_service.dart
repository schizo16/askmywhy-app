import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

/// Models matching backend daily reading API responses.
class ServerDailyReading {
  final String id;
  final String localDate;
  final String readingType;
  final String? mood;
  final String? predictedState;
  final ServerTarotCard tarotCard;
  final String message;
  final String? reflectionQuestion;
  final String? suggestedAction;
  final String createdAt;

  const ServerDailyReading({
    required this.id, required this.localDate, this.readingType = 'daily_tarot',
    this.mood, this.predictedState, required this.tarotCard,
    required this.message, this.reflectionQuestion, this.suggestedAction,
    required this.createdAt,
  });

  factory ServerDailyReading.fromJson(Map<String, dynamic> j) => ServerDailyReading(
    id: j['id']?.toString() ?? '',
    localDate: j['local_date'] ?? '',
    readingType: j['reading_type'] ?? 'daily_tarot',
    mood: j['mood'],
    predictedState: j['predicted_state'],
    tarotCard: ServerTarotCard.fromJson(j['tarot_card'] as Map<String, dynamic>? ?? {}),
    message: j['message'] ?? '',
    reflectionQuestion: j['reflection_question'],
    suggestedAction: j['suggested_action'],
    createdAt: j['created_at'] ?? '',
  );
}

class ServerTarotCard {
  final String name;
  final String nameVi;
  final int number;
  final String orientation;

  const ServerTarotCard({
    this.name = '', this.nameVi = '', this.number = 0, this.orientation = 'upright',
  });

  factory ServerTarotCard.fromJson(Map<String, dynamic> j) => ServerTarotCard(
    name: j['name'] ?? '',
    nameVi: j['name_vi'] ?? '',
    number: j['number'] ?? 0,
    orientation: j['orientation'] ?? 'upright',
  );

  String get displayName => nameVi.isNotEmpty ? nameVi : name;
  bool get isReversed => orientation == 'reversed';
}

class ServerReadingHistoryResponse {
  final List<ServerDailyReading> items;
  final int total;
  final int limit;
  final int offset;

  const ServerReadingHistoryResponse({
    this.items = const [], this.total = 0, this.limit = 30, this.offset = 0,
  });

  factory ServerReadingHistoryResponse.fromJson(Map<String, dynamic> j) {
    final items = (j['items'] as List?)?.map((e) =>
      ServerDailyReading.fromJson(e as Map<String, dynamic>)).toList() ?? [];
    return ServerReadingHistoryResponse(
      items: items, total: j['total'] ?? items.length,
      limit: j['limit'] ?? 30, offset: j['offset'] ?? 0,
    );
  }
}

/// Service for daily reading backend APIs.
class DailyReadingApiService {
  final ApiClient _client;

  DailyReadingApiService(this._client);

  /// GET /api/v1/readings/today?date=YYYY-MM-DD&reading_type=daily_tarot
  Future<ServerDailyReading?> getTodayReading({String? date, String? readingType}) async {
    final params = <String, dynamic>{};
    if (date != null) params['date'] = date;
    if (readingType != null) params['reading_type'] = readingType;

    final resp = await _client.get<Map<String, dynamic>>(
      '/api/v1/readings/today',
      queryParams: params,
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) return null;
    // Backend returns {"found": false} when no reading exists
    if (resp.data!['found'] == false) return null;
    return ServerDailyReading.fromJson(resp.data!);
  }

  /// POST /api/v1/readings/daily — create or return today's reading.
  Future<ServerDailyReading> createDailyReading({
    String? mood, String? predictedState, String? localDate, String? readingType,
  }) async {
    final body = <String, dynamic>{};
    if (mood != null) body['mood'] = mood;
    if (predictedState != null) body['predicted_state'] = predictedState;
    if (localDate != null) body['local_date'] = localDate;
    if (readingType != null) body['reading_type'] = readingType;

    final resp = await _client.post<Map<String, dynamic>>(
      '/api/v1/readings/daily',
      data: body,
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(500, 'No reading data');
    return ServerDailyReading.fromJson(resp.data!);
  }

  /// GET /api/v1/readings/history?limit=&offset=
  Future<ServerReadingHistoryResponse> getHistory({
    int limit = 30, int offset = 0,
  }) async {
    final resp = await _client.get<Map<String, dynamic>>(
      '/api/v1/readings/history',
      queryParams: {'limit': limit.toString(), 'offset': offset.toString()},
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(404, 'No history');
    return ServerReadingHistoryResponse.fromJson(resp.data!);
  }
}

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';

/// Models matching backend GET /api/v1/mood/history response.
class ServerMoodHistoryItem {
  final String id;
  final String? clientId;
  final String mood;
  final String? reasonTags;
  final String? note;
  final String? predictedState;
  final int stressLevel;
  final String? energyLevel;
  final String? recommendedModule;
  final String? soundscape;
  final String? hapticPattern;
  final String? visualTheme;
  final String? localCreatedAt;
  final String createdAt;

  const ServerMoodHistoryItem({
    required this.id, this.clientId, required this.mood, this.reasonTags,
    this.note, this.predictedState, this.stressLevel = 0, this.energyLevel,
    this.recommendedModule, this.soundscape, this.hapticPattern, this.visualTheme,
    this.localCreatedAt, required this.createdAt,
  });

  factory ServerMoodHistoryItem.fromJson(Map<String, dynamic> j) => ServerMoodHistoryItem(
    id: j['id']?.toString() ?? '',
    clientId: j['client_id'],
    mood: j['mood'] ?? '',
    reasonTags: j['reason_tags'],
    note: j['note'],
    predictedState: j['predicted_state'],
    stressLevel: j['stress_level'] ?? 0,
    energyLevel: j['energy_level'],
    recommendedModule: j['recommended_module'],
    soundscape: j['soundscape'],
    hapticPattern: j['haptic_pattern'],
    visualTheme: j['visual_theme'],
    localCreatedAt: j['local_created_at'],
    createdAt: j['created_at'] ?? '',
  );

  MoodType get moodType => MoodType.values.firstWhere(
    (m) => m.apiValue == mood, orElse: () => MoodType.neutral);
}

class ServerMoodHistoryResponse {
  final List<ServerMoodHistoryItem> items;
  final int limit;
  final int offset;
  final int total;

  const ServerMoodHistoryResponse({
    required this.items, this.limit = 50, this.offset = 0, this.total = 0,
  });

  factory ServerMoodHistoryResponse.fromJson(Map<String, dynamic> j) {
    final items = (j['items'] as List?)?.map((e) =>
      ServerMoodHistoryItem.fromJson(e as Map<String, dynamic>)).toList() ?? [];
    return ServerMoodHistoryResponse(
      items: items,
      limit: j['limit'] ?? 50,
      offset: j['offset'] ?? 0,
      total: j['total'] ?? items.length,
    );
  }
}

/// Models matching backend GET /api/v1/mood/calendar response.
class ServerCalendarDay {
  final String date;
  final int checkinCount;
  final String? dominantMood;
  final String? latestMood;
  final int averageStressLevel;
  final List<String> topReasonTags;
  final bool hasSyncedData;

  const ServerCalendarDay({
    required this.date, this.checkinCount = 0, this.dominantMood,
    this.latestMood, this.averageStressLevel = 0,
    this.topReasonTags = const [], this.hasSyncedData = false,
  });

  factory ServerCalendarDay.fromJson(Map<String, dynamic> j) => ServerCalendarDay(
    date: j['date'] ?? '',
    checkinCount: j['checkin_count'] ?? 0,
    dominantMood: j['dominant_mood'],
    latestMood: j['latest_mood'],
    averageStressLevel: j['average_stress_level'] ?? 0,
    topReasonTags: (j['top_reason_tags'] as List?)?.cast<String>() ?? [],
    hasSyncedData: j['has_synced_data'] ?? false,
  );
}

class ServerCalendarResponse {
  final String month;
  final List<ServerCalendarDay> days;

  const ServerCalendarResponse({required this.month, this.days = const []});

  factory ServerCalendarResponse.fromJson(Map<String, dynamic> j) => ServerCalendarResponse(
    month: j['month'] ?? '',
    days: (j['days'] as List?)?.map((d) =>
      ServerCalendarDay.fromJson(d as Map<String, dynamic>)).toList() ?? [],
  );
}

/// Service for fetching mood history/calendar from backend.
class MoodHistoryService {
  final ApiClient _client;

  MoodHistoryService(this._client);

  /// GET /api/v1/mood/calendar?month=YYYY-MM
  Future<ServerCalendarResponse> getCalendar(String month) async {
    final resp = await _client.get<Map<String, dynamic>>(
      '/api/v1/mood/calendar',
      queryParams: {'month': month},
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(404, 'No calendar data');
    return ServerCalendarResponse.fromJson(resp.data!);
  }

  /// GET /api/v1/mood/history?from=&to=&limit=&offset=
  Future<ServerMoodHistoryResponse> getHistory({
    String? from, String? to, int limit = 50, int offset = 0,
  }) async {
    final params = <String, dynamic>{
      'limit': limit.toString(),
      'offset': offset.toString(),
    };
    if (from != null) params['from'] = from;
    if (to != null) params['to'] = to;

    final resp = await _client.get<Map<String, dynamic>>(
      '/api/v1/mood/history',
      queryParams: params,
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(404, 'No history');
    return ServerMoodHistoryResponse.fromJson(resp.data!);
  }

  /// GET /api/v1/mood/insights/weekly?week_start=YYYY-MM-DD
  Future<ServerWeeklyInsight> getWeeklyInsight({String? weekStart}) async {
    final params = <String, dynamic>{};
    if (weekStart != null) params['week_start'] = weekStart;

    final resp = await _client.get<Map<String, dynamic>>(
      '/api/v1/mood/insights/weekly',
      queryParams: params,
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(404, 'No insight');
    return ServerWeeklyInsight.fromJson(resp.data!);
  }
}

/// Server weekly insight model matching backend response.
class ServerWeeklyInsight {
  final String weekStart;
  final String weekEnd;
  final int checkinCount;
  final String? dominantMood;
  final List<String> topReasonTags;
  final int? averageStressLevel;
  final String? mostCommonPredictedState;
  final String? energyTrend;
  final String summary;
  final String suggestion;
  final String dataQuality;

  const ServerWeeklyInsight({
    required this.weekStart, required this.weekEnd, this.checkinCount = 0,
    this.dominantMood, this.topReasonTags = const [], this.averageStressLevel,
    this.mostCommonPredictedState, this.energyTrend,
    required this.summary, this.suggestion = '', this.dataQuality = 'empty',
  });

  factory ServerWeeklyInsight.fromJson(Map<String, dynamic> j) => ServerWeeklyInsight(
    weekStart: j['week_start'] ?? '',
    weekEnd: j['week_end'] ?? '',
    checkinCount: j['checkin_count'] ?? 0,
    dominantMood: j['dominant_mood'],
    topReasonTags: (j['top_reason_tags'] as List?)?.cast<String>() ?? [],
    averageStressLevel: j['average_stress_level'],
    mostCommonPredictedState: j['most_common_predicted_state'],
    energyTrend: j['energy_trend'],
    summary: j['summary'] ?? '',
    suggestion: j['suggestion'] ?? '',
    dataQuality: j['data_quality'] ?? 'empty',
  );

  bool get isEmpty => dataQuality == 'empty';
  bool get isLow => dataQuality == 'low';
  bool get isEnough => dataQuality == 'enough';
}

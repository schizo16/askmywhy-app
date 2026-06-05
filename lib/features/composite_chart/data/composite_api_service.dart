import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../domain/birth_profile.dart';

/// Maps backend composite chart endpoint response.
class ServerCompositeResult {
  final Map<String, dynamic> raw;

  const ServerCompositeResult({required this.raw});

  String? get overview => _get(['raw', 'overview', 'summary']);
  String? get horoscope => _get(['raw', 'horoscope', 'sun_sign']);
  String? get strongestTheme => _get(['raw', 'overview', 'strongest_title']);
  String? get totalScore => _get(['raw', 'overview', 'total_score']);

  String? _get(List<String> path) {
    var current = raw;
    for (final key in path) {
      if (current[key] == null) return null;
      final next = current[key];
      if (next is Map<String, dynamic>) {
        current = next;
      } else {
        return next.toString();
      }
    }
    return null;
  }
}

/// Service for POST /api/v1/lap-la-so/generate.
/// Guest-accessible (optionalOIDC).
class CompositeChartApiService {
  final ApiClient _client;

  CompositeChartApiService(this._client);

  Future<ServerCompositeResult> generate(BirthProfile profile) async {
    final resp = await _client.post<Map<String, dynamic>>(
      '/api/v1/lap-la-so/generate',
      data: profile.toJson(),
      parser: (d) => d as Map<String, dynamic>,
    );
    if (resp.data == null) throw const ApiException(500, 'No chart data');
    return ServerCompositeResult(raw: resp.data!);
  }
}

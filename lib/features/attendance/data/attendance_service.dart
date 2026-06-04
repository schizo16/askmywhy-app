import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

/// Backend attendance/streak API service.
/// All endpoints require auth (🔒).
class AttendanceService {
  final ApiClient _client;

  AttendanceService(this._client);

  /// POST /api/v1/attendance/check-in
  Future<Map<String, dynamic>> checkIn() async {
    final response = await _client.post<Map<String, dynamic>>(
      '/api/v1/attendance/check-in',
      parser: (data) => data as Map<String, dynamic>,
    );
    if (response.data == null) {
      throw const ApiException(400, 'Check-in failed');
    }
    return response.data!;
  }

  /// GET /api/v1/attendance/streak
  Future<Map<String, dynamic>> getStreak() async {
    final response = await _client.get<Map<String, dynamic>>(
      '/api/v1/attendance/streak',
      parser: (data) => data as Map<String, dynamic>,
    );
    if (response.data == null) {
      throw const ApiException(404, 'Streak not available');
    }
    return response.data!;
  }
}

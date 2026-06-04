import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

/// Backend profile API service.
/// All endpoints require auth (🔒).
class ProfileService {
  final ApiClient _client;

  ProfileService(this._client);

  /// GET /api/v1/users/profile
  Future<Map<String, dynamic>> getProfile() async {
    final response = await _client.get<Map<String, dynamic>>(
      '/api/v1/users/profile',
      parser: (data) => data as Map<String, dynamic>,
    );
    if (response.data == null) {
      throw const ApiException(404, 'Profile not available');
    }
    return response.data!;
  }

  /// POST /api/v1/users/profile/update-birth-info
  Future<void> updateBirthInfo(Map<String, dynamic> birthInfo) async {
    await _client.post<void>(
      '/api/v1/users/profile/update-birth-info',
      data: birthInfo,
    );
  }
}

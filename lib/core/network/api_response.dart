/// Generic API response wrapper matching backend { success, data, error, timestamp }.
class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? error;
  final String? message;
  final String? timestamp;

  const ApiResponse({
    required this.success,
    this.data,
    this.error,
    this.message,
    this.timestamp,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic) parser,
  ) {
    return ApiResponse(
      success: json['success'] ?? false,
      data: json['data'] != null ? parser(json['data']) : null,
      error: json['error'],
      message: json['message'],
      timestamp: json['timestamp'],
    );
  }
}

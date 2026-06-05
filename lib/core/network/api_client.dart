import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../config/env.dart';
import 'api_exception.dart';
import 'api_response.dart';

/// Central HTTP client for all API calls.
/// Handles base URL, auth tokens, error mapping, and logging.
class ApiClient {
  late final Dio _dio;
  String? _authToken;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: Env.apiBaseUrl,
        connectTimeout: Env.connectTimeout,
        receiveTimeout: Env.receiveTimeout,
        sendTimeout: Env.sendTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_authToken != null) {
            options.headers['Authorization'] = 'Bearer $_authToken';
          }
          if (kDebugMode) {
            debugPrint('[API] ${options.method} ${options.path}');
          }
          handler.next(options);
        },
        onError: (error, handler) {
          if (kDebugMode) {
            debugPrint('[API] Error: ${error.message}');
          }
          handler.next(error);
        },
      ),
    );
  }

  void setAuthToken(String? token) {
    _authToken = token;
  }

  String? get authToken => _authToken;

  void clearAuthToken() {
    _authToken = null;
  }

  // --- HTTP Methods ---

  Future<ApiResponse<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParams,
    T Function(dynamic)? parser,
  }) async {
    return _request(
      () => _dio.get(path, queryParameters: queryParams),
      parser,
    );
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    return _request(
      () => _dio.post(path, data: data),
      parser,
    );
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    dynamic data,
    T Function(dynamic)? parser,
  }) async {
    return _request(
      () => _dio.put(path, data: data),
      parser,
    );
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    T Function(dynamic)? parser,
  }) async {
    return _request(
      () => _dio.delete(path),
      parser,
    );
  }

  // --- Internal ---

  Future<ApiResponse<T>> _request<T>(
    Future<Response> Function() request,
    T Function(dynamic)? parser,
  ) async {
    try {
      final response = await request();
      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw ApiException(response.statusCode ?? 500, 'Invalid API response format');
      }
      final json = data;

      if (json['success'] == true) {
        return ApiResponse(
          success: true,
          data: parser != null && json['data'] != null
              ? parser(json['data'])
              : json['data'] as T?,
          message: json['message'],
          timestamp: json['timestamp'],
        );
      }

      throw ApiException(
        response.statusCode ?? 400,
        json['error'] ?? 'Unknown error',
      );
    } on DioException catch (e) {
      if (e.response != null) {
        final json = e.response?.data as Map<String, dynamic>?;
        final message = json?['error'] ?? e.message ?? 'Network error';
        final statusCode = e.response?.statusCode ?? 0;

        switch (statusCode) {
          case 401:
            throw UnauthorizedException(message);
          case 404:
            throw NotFoundException(message);
          case 429:
            throw RateLimitException(message);
          case 500:
            throw ServerException(message);
          default:
            throw ApiException(statusCode, message);
        }
      }
      throw NetworkException(e.message ?? 'No internet connection');
    }
  }
}

import 'package:flutter/foundation.dart';

/// Simple wrapper: try API → local fallback pattern.
typedef ApiCall<T> = Future<T> Function();
typedef LocalFallback<T> = Future<T> Function();

/// Try API first; on any error, fall back to local.
/// Never crashes UI.
Future<T> apiWithFallback<T>({
  required ApiCall<T> apiCall,
  required LocalFallback<T> fallback,
  String? logLabel,
}) async {
  try {
    return await apiCall();
  } catch (e) {
    debugPrint('[API] $logLabel failed, using local fallback: $e');
    return await fallback();
  }
}

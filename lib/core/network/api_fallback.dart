import 'package:flutter/foundation.dart';
import '../config/app_config.dart';

/// Simple wrapper: try API → local fallback pattern.
typedef ApiCall<T> = Future<T> Function();
typedef LocalFallback<T> = Future<T> Function();

/// Try API first; on any error, fall back to local.
/// In prototype mode, skip API entirely and use local fallback.
/// Never crashes UI.
Future<T> apiWithFallback<T>({
  required ApiCall<T> apiCall,
  required LocalFallback<T> fallback,
  String? logLabel,
}) async {
  if (AppConfig.prototypeMode) {
    return await fallback();
  }
  try {
    return await apiCall();
  } catch (e) {
    debugPrint('[API] $logLabel failed, using local fallback: $e');
    return await fallback();
  }
}

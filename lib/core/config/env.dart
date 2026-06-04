import 'app_config.dart';

/// Environment helper for checking runtime config.
class Env {
  static final AppConfig _config = AppConfig();

  static String get apiBaseUrl => _config.baseUrl;
  static Duration get connectTimeout => _config.connectTimeout;
  static Duration get receiveTimeout => _config.receiveTimeout;
  static Duration get sendTimeout => _config.sendTimeout;
  static String get appName => _config.appName;
  static String get appVersion => _config.appVersion;
  static String get disclaimer => _config.disclaimer;
  static bool get enableLocalMock => _config.enableLocalMock;
}

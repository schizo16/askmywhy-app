class AppConfig {
  // Singleton
  static final AppConfig _instance = AppConfig._();
  factory AppConfig() => _instance;
  AppConfig._();

  // Environment
  bool get isProduction => const bool.fromEnvironment('PRODUCTION');
  bool get isStaging => const bool.fromEnvironment('STAGING');

  // API Base URL — production serves API at /api/v1/...
  String get baseUrl {
    if (isProduction) return 'https://askmywhy.com';
    if (isStaging) return 'https://staging-api.askmewhy.com';
    return 'http://localhost:8080';
  }

  // Timeouts
  Duration get connectTimeout => const Duration(seconds: 15);
  Duration get receiveTimeout => const Duration(seconds: 30);
  Duration get sendTimeout => const Duration(seconds: 15);

  // App info
  String get appName => 'Ask My Why';
  String get appVersion => '1.0.0';

  // Feature flags
  bool get enableHaptic => true;
  bool get enableSound => true;
  bool get enableLocalMock => true; // Use local mock for missing backend features

  // Disclaimer
  String get disclaimer =>
      'Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. '
      'App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.';
}

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Local storage abstraction.
/// Uses SharedPreferences for all data.
class LocalStorage {
  static LocalStorage? _instance;
  late SharedPreferences _prefs;
  bool _initialized = false;

  LocalStorage._();

  static Future<LocalStorage> getInstance() async {
    if (_instance == null) {
      _instance = LocalStorage._();
      _instance!._prefs = await SharedPreferences.getInstance();
      _instance!._initialized = true;
    }
    return _instance!;
  }

  bool get isInitialized => _initialized;

  // --- Simple key-value ---

  String? getString(String key) => _prefs.getString(key);
  Future<bool> setString(String key, String value) => _prefs.setString(key, value);

  bool? getBool(String key) => _prefs.getBool(key);
  Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);

  int? getInt(String key) => _prefs.getInt(key);
  Future<bool> setInt(String key, int value) => _prefs.setInt(key, value);

  double? getDouble(String key) => _prefs.getDouble(key);
  Future<bool> setDouble(String key, double value) => _prefs.setDouble(key, value);

  Future<bool> remove(String key) => _prefs.remove(key);

  // --- JSON storage ---

  Map<String, dynamic>? getJson(String key) {
    final str = _prefs.getString(key);
    if (str == null) return null;
    try {
      return jsonDecode(str) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<bool> setJson(String key, Map<String, dynamic> value) {
    return _prefs.setString(key, jsonEncode(value));
  }

  List<dynamic>? getJsonList(String key) {
    final str = _prefs.getString(key);
    if (str == null) return null;
    try {
      return jsonDecode(str) as List<dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<bool> setJsonList(String key, List<dynamic> value) {
    return _prefs.setString(key, jsonEncode(value));
  }

  // --- Token storage (via SharedPrefs for now) ---

  Future<void> setSecureToken(String key, String value) =>
      _prefs.setString('secure_$key', value);

  Future<String?> getSecureToken(String key) async =>
      _prefs.getString('secure_$key');

  Future<void> deleteSecureToken(String key) async =>
      _prefs.remove('secure_$key');

  Future<void> clearAll() async {
    await _prefs.clear();
  }

  // --- App-specific keys ---

  Future<void> setOnboardingComplete(bool value) =>
      setBool(_keys.onboardingComplete, value);

  bool get isOnboardingComplete =>
      getBool(_keys.onboardingComplete) ?? false;

  Future<void> setMoodData(String json) =>
      setString(_keys.moodData, json);

  String? getMoodData() => getString(_keys.moodData);

  Future<void> setUserSettings(String json) =>
      setString(_keys.userSettings, json);

  String? getUserSettings() => getString(_keys.userSettings);
}

class _keys {
  static const onboardingComplete = 'onboarding_complete';
  static const moodData = 'mood_data';
  static const userSettings = 'user_settings';
}

import 'package:flutter/services.dart';
import '../storage/local_storage.dart';

/// Lightweight haptic feedback that respects user setting.
class HapticService {
  /// Light tap — use for subtle confirmations (chip select, card tap).
  static Future<void> light(LocalStorage storage) async {
    if (!_isEnabled(storage)) return;
    await HapticFeedback.lightImpact();
  }

  /// Medium tap — use for important completions (save, submit).
  static Future<void> medium(LocalStorage storage) async {
    if (!_isEnabled(storage)) return;
    await HapticFeedback.mediumImpact();
  }

  /// Success feedback — use for finish/complete.
  static Future<void> success(LocalStorage storage) async {
    if (!_isEnabled(storage)) return;
    await HapticFeedback.heavyImpact();
  }

  static bool _isEnabled(LocalStorage storage) {
    return storage.getBool('setting_haptic') ?? true;
  }
}

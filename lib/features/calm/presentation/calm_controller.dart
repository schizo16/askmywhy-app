import 'package:flutter/foundation.dart';
import '../data/calm_preset_model.dart';

/// Manages calm module state.
class CalmController extends ChangeNotifier {
  CalmPreset? _selectedPreset;
  bool _soundEnabled = true;
  bool _hapticEnabled = true;
  String? _currentSoundscape;

  CalmPreset? get selectedPreset => _selectedPreset;
  bool get soundEnabled => _soundEnabled;
  bool get hapticEnabled => _hapticEnabled;
  String? get currentSoundscape => _currentSoundscape;

  void selectPreset(CalmPreset preset) {
    _selectedPreset = preset;
    _currentSoundscape = preset.soundscape;
    notifyListeners();
  }

  void toggleSound() {
    _soundEnabled = !_soundEnabled;
    notifyListeners();
  }

  void toggleHaptic() {
    _hapticEnabled = !_hapticEnabled;
    notifyListeners();
  }

  void setSoundscape(String? soundscape) {
    _currentSoundscape = soundscape;
    notifyListeners();
  }
}

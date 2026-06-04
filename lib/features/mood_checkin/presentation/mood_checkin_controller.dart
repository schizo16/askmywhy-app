import 'package:flutter/foundation.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/checkin_result.dart';
import '../data/mood_checkin_repository.dart';

/// State management for mood check-in flow.
class MoodCheckinController extends ChangeNotifier {
  final MoodCheckinRepository _repository;

  MoodCheckinController(this._repository);

  // Form state
  MoodType? _selectedMood;
  List<ReasonTag> _selectedTags = [];
  String _note = '';

  // Submission state
  bool _isSubmitting = false;
  CheckInResult? _lastResult;
  String? _error;

  // Getters
  MoodType? get selectedMood => _selectedMood;
  List<ReasonTag> get selectedTags => List.unmodifiable(_selectedTags);
  String get note => _note;
  bool get isSubmitting => _isSubmitting;
  CheckInResult? get lastResult => _lastResult;
  String? get error => _error;
  bool get hasCompleted => _lastResult != null;

  void selectMood(MoodType mood) {
    _selectedMood = mood;
    notifyListeners();
  }

  void toggleTag(ReasonTag tag) {
    if (_selectedTags.contains(tag)) {
      _selectedTags.remove(tag);
    } else {
      _selectedTags.add(tag);
    }
    notifyListeners();
  }

  void setNote(String note) {
    _note = note;
  }

  Future<void> submit() async {
    if (_selectedMood == null) return;

    _isSubmitting = true;
    _error = null;
    notifyListeners();

    try {
      _lastResult = await _repository.submitCheckin(
        mood: _selectedMood!,
        reasonTags: _selectedTags,
        note: _note.isNotEmpty ? _note : null,
      );
    } catch (e) {
      _error = 'Không thể ghi nhận tâm trạng. Vui lòng thử lại.';
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  void reset() {
    _selectedMood = null;
    _selectedTags = [];
    _note = '';
    _lastResult = null;
    _error = null;
    _isSubmitting = false;
    notifyListeners();
  }

  void clearResult() {
    _lastResult = null;
    notifyListeners();
  }
}

import 'dart:convert';
import '../../../core/storage/local_storage.dart';
import '../domain/entities.dart';

/// Stores completed relationship reflection results locally.
class ReflectionHistoryStore {
  static const _key = 'reflection_history';

  /// Save a result with topic info.
  static Future<void> save(LocalStorage storage, RefTopic topic, RefResult result) async {
    final items = await loadAll(storage);
    final entry = HistoryEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      topic: topic.title,
      tendencyTitle: result.tendencyTitle,
      tendencyDesc: result.tendencyDesc,
      emotionalNeed: result.emotionalNeed,
      communicationSuggestion: result.communicationSuggestion,
      reflectionQuestion: result.reflectionQuestion,
      gentleAction: result.gentleAction,
      safetyNote: result.safetyNote,
      createdAt: DateTime.now(),
    );
    items.insert(0, entry); // newest first
    // Keep max 20 items
    if (items.length > 20) items.removeRange(20, items.length);
    await storage.setJsonList(_key, items.map((e) => e.toJson()).toList());
  }

  /// Load all history entries.
  static Future<List<HistoryEntry>> loadAll(LocalStorage storage) async {
    final raw = storage.getJsonList(_key);
    if (raw == null) return [];
    return raw.map((e) => HistoryEntry.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Get latest N entries.
  static Future<List<HistoryEntry>> latest(LocalStorage storage, {int count = 3}) async {
    final all = await loadAll(storage);
    if (all.length > count) return all.sublist(0, count);
    return all;
  }

  /// Clear all history.
  static Future<void> clear(LocalStorage storage) async {
    await storage.remove(_key);
  }
}

class HistoryEntry {
  final String id;
  final String topic;
  final String tendencyTitle;
  final String tendencyDesc;
  final String emotionalNeed;
  final String communicationSuggestion;
  final String reflectionQuestion;
  final String gentleAction;
  final String safetyNote;
  final DateTime createdAt;

  const HistoryEntry({
    required this.id, required this.topic, required this.tendencyTitle,
    required this.tendencyDesc, required this.emotionalNeed,
    required this.communicationSuggestion, required this.reflectionQuestion,
    required this.gentleAction, this.safetyNote = '', required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id, 'topic': topic, 'tendency_title': tendencyTitle,
    'tendency_desc': tendencyDesc, 'emotional_need': emotionalNeed,
    'communication_suggestion': communicationSuggestion,
    'reflection_question': reflectionQuestion, 'gentle_action': gentleAction,
    'safety_note': safetyNote, 'created_at': createdAt.toIso8601String(),
  };

  factory HistoryEntry.fromJson(Map<String, dynamic> j) => HistoryEntry(
    id: j['id'] ?? '',
    topic: j['topic'] ?? '',
    tendencyTitle: j['tendency_title'] ?? '',
    tendencyDesc: j['tendency_desc'] ?? '',
    emotionalNeed: j['emotional_need'] ?? '',
    communicationSuggestion: j['communication_suggestion'] ?? '',
    reflectionQuestion: j['reflection_question'] ?? '',
    gentleAction: j['gentle_action'] ?? '',
    safetyNote: j['safety_note'] ?? '',
    createdAt: _parseDate(j['created_at']),
  );

  RefResult toResult() => RefResult(
    tendencyTitle: tendencyTitle,
    tendencyDesc: tendencyDesc,
    emotionalNeed: emotionalNeed,
    communicationSuggestion: communicationSuggestion,
    reflectionQuestion: reflectionQuestion,
    gentleAction: gentleAction,
    safetyNote: safetyNote.isNotEmpty ? safetyNote : 'Đây là gợi ý phản tư, không phải kết luận chắc chắn về bạn hay người khác.',
  );

  static DateTime _parseDate(dynamic value) {
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }
}

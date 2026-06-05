/// Domain entities for Relationship Reflection.
/// Gentle self-reflection about relationship patterns — not prediction or diagnosis.

/// Topic categories
enum RefTopic {
  selfInRelationship,
  conflict,
  needToBeHeard,
  affection;

  String get title {
    switch (this) {
      case RefTopic.selfInRelationship: return 'Mình trong mối quan hệ';
      case RefTopic.conflict: return 'Khi có xung đột';
      case RefTopic.needToBeHeard: return 'Điều mình cần được lắng nghe';
      case RefTopic.affection: return 'Cách mình thể hiện tình cảm';
    }
  }
}

/// A single quiz question
class RefQuestion {
  final String id;
  final String text;
  final List<RefChoice> choices;
  final RefTopic topic;

  const RefQuestion({
    required this.id,
    required this.text,
    required this.choices,
    required this.topic,
  });
}

/// A choice/answer option for a question
class RefChoice {
  final String id;
  final String text;
  final String tag; // used to calculate result tendency

  const RefChoice({required this.id, required this.text, required this.tag});
}

/// User's answer to a question
class RefAnswer {
  final String questionId;
  final String choiceId;
  final String tag;

  const RefAnswer({
    required this.questionId,
    required this.choiceId,
    required this.tag,
  });
}

/// Final reflection result
class RefResult {
  final String tendencyTitle;
  final String tendencyDesc;
  final String emotionalNeed;
  final String communicationSuggestion;
  final String reflectionQuestion;
  final String gentleAction;
  final String safetyNote;

  const RefResult({
    required this.tendencyTitle,
    required this.tendencyDesc,
    required this.emotionalNeed,
    required this.communicationSuggestion,
    required this.reflectionQuestion,
    required this.gentleAction,
    this.safetyNote = 'Đây là gợi ý phản tư, không phải kết luận chắc chắn về bạn hay người khác.',
  });
}

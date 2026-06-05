import 'entities.dart';
import 'question_pool.dart';
import '../data/relationship_copy.dart';

class ReflectionUseCase {
  List<RefQuestion> getQuestions(RefTopic topic) {
    return RefQuestionPool.questions[topic] ?? [];
  }

  List<RefTopic> get topics => RefTopic.values;

  RefResult generateResult(List<RefAnswer> answers) {
    final tagCounts = <String, int>{};
    for (final a in answers) {
      tagCounts[a.tag] = (tagCounts[a.tag] ?? 0) + 1;
    }

    final sorted = tagCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topTags = sorted.take(3).map((e) => e.key).toList();
    final primary = sorted.isNotEmpty ? sorted.first.key : '';

    final seed = answers.map((a) => '${a.questionId}:${a.choiceId}').join('|');

    return _buildResult(topTags, primary, seed);
  }

  RefResult _buildResult(List<String> tags, String primary, String seed) {
    final s = tags.toSet();

    if (s.contains('clarity') || s.contains('words') || s.contains('expressive') || s.contains('direct')) {
      return RefResult(
        tendencyTitle: 'Kết nối bằng lời nói',
        tendencyDesc: RelationshipCopy.tendencyDesc('communication', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('communication', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('communication', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('communication', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('communication', seed: seed),
      );
    }

    if (s.contains('retreat') || s.contains('space') || s.contains('independent') || s.contains('withdraw')) {
      return RefResult(
        tendencyTitle: 'Cần không gian riêng',
        tendencyDesc: RelationshipCopy.tendencyDesc('space', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('space', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('space', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('space', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('space', seed: seed),
      );
    }

    if (s.contains('empathy') || s.contains('emotions') || s.contains('presence') || s.contains('understanding')) {
      return RefResult(
        tendencyTitle: 'Kết nối cảm xúc sâu',
        tendencyDesc: RelationshipCopy.tendencyDesc('emotional_depth', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('emotional_depth', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('emotional_depth', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('emotional_depth', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('emotional_depth', seed: seed),
      );
    }

    if (s.contains('actions') || s.contains('acts') || s.contains('gesture') || s.contains('surprise')) {
      return RefResult(
        tendencyTitle: 'Yêu bằng hành động',
        tendencyDesc: RelationshipCopy.tendencyDesc('actions', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('actions', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('actions', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('actions', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('actions', seed: seed),
      );
    }

    if (s.contains('appease') || s.contains('normal') || s.contains('shut_down') || s.contains('self_blame')) {
      return RefResult(
        tendencyTitle: 'Giữ hòa khí bằng mọi giá',
        tendencyDesc: RelationshipCopy.tendencyDesc('conflict_avoider', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('conflict_avoider', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('conflict_avoider', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('conflict_avoider', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('conflict_avoider', seed: seed),
      );
    }

    if (s.contains('fear') || s.contains('fear_judge') || s.contains('shy') || s.contains('wait')) {
      return RefResult(
        tendencyTitle: 'Dè dặt trong tình cảm',
        tendencyDesc: RelationshipCopy.tendencyDesc('fear', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('fear', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('fear', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('fear', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('fear', seed: seed),
      );
    }

    if (s.contains('trust') || s.contains('partnership') || s.contains('commitment') || s.contains('respect')) {
      return RefResult(
        tendencyTitle: 'Xây dựng trên nền tảng vững chắc',
        tendencyDesc: RelationshipCopy.tendencyDesc('trust', seed: seed),
        emotionalNeed: RelationshipCopy.emotionalNeed('trust', seed: seed),
        communicationSuggestion: RelationshipCopy.communicationSuggestion('trust', seed: seed),
        reflectionQuestion: RelationshipCopy.reflectionQuestion('trust', seed: seed),
        gentleAction: RelationshipCopy.gentleAction('trust', seed: seed),
      );
    }

    return RefResult(
      tendencyTitle: 'Mỗi mối quan hệ là một hành trình riêng',
      tendencyDesc: RelationshipCopy.tendencyDesc('fallback', seed: seed),
      emotionalNeed: RelationshipCopy.emotionalNeed('fallback', seed: seed),
      communicationSuggestion: RelationshipCopy.communicationSuggestion('fallback', seed: seed),
      reflectionQuestion: RelationshipCopy.reflectionQuestion('fallback', seed: seed),
      gentleAction: RelationshipCopy.gentleAction('fallback', seed: seed),
    );
  }
}

import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';
import 'daily_recommendation.dart';

class DailyRecommendationEngine {
  static DailyRecommendation generate({
    required MoodType mood,
    required String predictedState,
    required List<ReasonTag> reasonTags,
    required int streak,
    required String todayDate,
    bool hasBirthProfile = false,
  }) {
    final primary = _primaryAction(predictedState);
    final secondary = _secondaryAction(hasBirthProfile, predictedState);
    final summary = _summaryFor(mood, streak);
    final unlockHint = 'Bản xem sâu hơn có thể mở bằng điểm lắng nghe trong bản sau.';

    return DailyRecommendation(
      date: todayDate,
      mood: mood,
      reasonTags: reasonTags,
      listeningStreak: streak,
      title: 'Gợi ý hôm nay',
      summary: summary,
      primaryActionLabel: primary.label,
      primaryActionRoute: primary.route,
      secondaryActionLabel: secondary?.label,
      secondaryActionRoute: secondary?.route,
      unlockHint: unlockHint,
      createdAt: DateTime.now(),
    );
  }

  static _Action _primaryAction(String predictedState) {
    switch (predictedState) {
      case 'stress':
        return _Action('Thở chậm một chút', '/calm/breathing');
      case 'anxiety':
        return _Action('Grounding nhẹ nhàng', '/calm/grounding');
      case 'sleep_issue':
        return _Action('Chuẩn bị nghỉ ngơi', '/sleep-winddown');
      case 'low_mood':
        return _Action('Viết vài dòng', '/journal/new');
      default:
        return _Action('Mở thông điệp hôm nay', '/daily-reading');
    }
  }

  static _Action? _secondaryAction(bool hasBirthProfile, String predictedState) {
    if (hasBirthProfile) {
      return _Action('Xem lá số hôm nay', '/composite-chart');
    }
    if (predictedState == 'low_mood' || predictedState == 'stable') {
      return _Action('Tarot chủ đề Bản thân', '/tarot-topics');
    }
    return null;
  }

  static String _summaryFor(MoodType mood, int streak) {
    final base = _moodSummary(mood);
    return '$base Bạn đã lắng nghe mình $streak ngày.';
  }

  static String _moodSummary(MoodType mood) {
    switch (mood) {
      case MoodType.stressed:
        return 'Có vẻ hôm nay hơi nhiều áp lực.';
      case MoodType.anxious:
        return 'Một ngày có chút bồn chồn.';
      case MoodType.tired:
        return 'Cơ thể đang nói rằng cần nghỉ một chút.';
      case MoodType.sad:
        return 'Một ngày hơi nặng — cũng ổn thôi.';
      case MoodType.empty:
        return 'Không rõ cảm giác — cũng là một cảm giác.';
      case MoodType.unmotivated:
        return 'Không có nhiều năng lượng hôm nay — không sao.';
      case MoodType.angry:
        return 'Có điều gì đang làm bạn khó chịu.';
      case MoodType.happy:
        return 'Một ngày có chút năng lượng tích cực.';
      case MoodType.peaceful:
        return 'Một ngày nhẹ nhàng và bình yên.';
      case MoodType.neutral:
        return 'Một ngày bình thường — đôi khi là điều tốt.';
    }
  }
}

class _Action {
  final String label;
  final String route;
  const _Action(this.label, this.route);
}

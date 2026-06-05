import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';

class DailyRecommendation {
  final String date;
  final MoodType mood;
  final List<ReasonTag> reasonTags;
  final int listeningStreak;
  final String title;
  final String summary;
  final String primaryActionLabel;
  final String primaryActionRoute;
  final String? secondaryActionLabel;
  final String? secondaryActionRoute;
  final String? unlockHint;
  final DateTime createdAt;

  const DailyRecommendation({
    required this.date,
    required this.mood,
    this.reasonTags = const [],
    this.listeningStreak = 0,
    required this.title,
    required this.summary,
    required this.primaryActionLabel,
    required this.primaryActionRoute,
    this.secondaryActionLabel,
    this.secondaryActionRoute,
    this.unlockHint,
    required this.createdAt,
  });
}

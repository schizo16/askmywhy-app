import '../../../core/storage/local_storage.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/domain/mood.dart';
import '../../mood_checkin/domain/reason_tag.dart';

/// Generates weekly insight from local mood check-in data.
class LocalInsightGenerator {
  final LocalStorage storage;

  LocalInsightGenerator(this.storage);

  Future<LocalInsight> generate() async {
    final all = await LocalMoodStore.loadAll(storage);
    if (all.isEmpty) {
      return LocalInsight.empty();
    }

    final now = DateTime.now();
    final weekStart = now.subtract(const Duration(days: 6));
    final weekCheckins = all.where((c) =>
      c.createdAt.isAfter(weekStart.subtract(const Duration(hours: 1)))
    ).toList();

    if (weekCheckins.isEmpty) {
      return LocalInsight.empty();
    }

    // Count moods
    final moodCounts = <MoodType, int>{};
    final tagCounts = <ReasonTag, int>{};
    int totalStress = 0;

    for (final c in weekCheckins) {
      moodCounts[c.mood] = (moodCounts[c.mood] ?? 0) + 1;
      totalStress += c.stressLevel;
      for (final t in c.reasonTags) {
        tagCounts[t] = (tagCounts[t] ?? 0) + 1;
      }
    }

    // Dominant mood
    final dominant = moodCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    // Top reason tags
    final sortedTags = tagCounts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final topTags = sortedTags.take(3).map((e) => e.key).toList();

    // Average stress
    final avgStress = totalStress ~/ weekCheckins.length;

    // Most common predicted state
    final stateCounts = <String, int>{};
    for (final c in weekCheckins) {
      stateCounts[c.predictedState] = (stateCounts[c.predictedState] ?? 0) + 1;
    }
    final topState = stateCounts.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final dominantState = topState.isNotEmpty ? topState.first.key : 'stable';

    // Generate copy
    final copy = _generateCopy(weekCheckins.length, dominant, topTags, dominantState);

    return LocalInsight(
      checkinCount: weekCheckins.length,
      dominantMood: dominant,
      topReasonTags: topTags.map((t) => t.uiLabel).toList(),
      dominantState: dominantState,
      avgStressLevel: avgStress,
      summary: copy,
    );
  }

  String _generateCopy(int count, MoodType mood, List<ReasonTag> tags, String state) {
    if (count == 0) {
      return 'Check-in thêm vài ngày nữa, mình sẽ bắt đầu nhận ra nhịp cảm xúc của bạn.';
    }
    if (count == 1) {
      return 'Hôm nay bạn đã lắng nghe mình. Một ngày là khởi đầu — hãy tiếp tục nhé.';
    }

    final moodLabel = mood.uiLabel.toLowerCase();
    final tagText = tags.isNotEmpty ? ', thường đi cùng ${tags.map((t) => t.uiLabel.toLowerCase()).join(" và ")}' : '';

    if (state == 'stress' || state == 'anxiety') {
      return 'Tuần này bạn đã lắng nghe mình $count lần. Có vẻ bạn đang giữ hơi nhiều áp lực, đặc biệt là cảm xúc "$moodLabel"$tagText. Hãy dành thời gian cho những điều nhỏ nuôi dưỡng mình.';
    }
    if (state == 'low_mood') {
      return 'Tuần này bạn đã lắng nghe mình $count lần. Cảm xúc "$moodLabel" xuất hiện nhiều$tagText. Không sao cả — những ngày nhẹ nhàng cũng là một phần của hành trình.';
    }

    return 'Tuần này bạn đã lắng nghe mình $count lần. Cảm xúc xuất hiện nhiều nhất là "$moodLabel"$tagText.';
  }
}

class LocalInsight {
  final int checkinCount;
  final MoodType dominantMood;
  final List<String> topReasonTags;
  final String dominantState;
  final int avgStressLevel;
  final String summary;

  const LocalInsight({
    required this.checkinCount,
    required this.dominantMood,
    this.topReasonTags = const [],
    this.dominantState = 'stable',
    this.avgStressLevel = 0,
    required this.summary,
  });

  const LocalInsight.empty()
    : checkinCount = 0,
      dominantMood = MoodType.neutral,
      topReasonTags = const [],
      dominantState = 'stable',
      avgStressLevel = 0,
      summary = 'Check-in thêm vài ngày nữa, mình sẽ bắt đầu nhận ra nhịp cảm xúc của bạn.';
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../shared/components/mystic_components.dart';
import '../data/local_insight_generator.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/domain/mood.dart';

/// Weekly insight from local data. No fake data.
class WeeklyInsightScreen extends StatefulWidget {
  const WeeklyInsightScreen({super.key});

  @override
  State<WeeklyInsightScreen> createState() => _WeeklyInsightScreenState();
}

class _WeeklyInsightScreenState extends State<WeeklyInsightScreen> {
  LocalInsight? _insight;
  int? _streak;
  bool _loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final storage = context.read<LocalStorage>();
    final gen = LocalInsightGenerator(storage);
    final insight = await gen.generate();
    final streak = await LocalMoodStore.streak(storage);
    if (mounted) setState(() { _insight = insight; _streak = streak; _loading = false; });
  }

  Color _moodColor(MoodType m) {
    switch (m) {
      case MoodType.happy: return DesignColors.warmHope;
      case MoodType.peaceful: return DesignColors.tenderGreen;
      case MoodType.neutral: return DesignColors.textMist;
      case MoodType.tired: return DesignColors.softGrief;
      case MoodType.anxious: return DesignColors.emberStress;
      case MoodType.stressed: return DesignColors.dustyRose;
      case MoodType.sad: return DesignColors.calmBlue;
      case MoodType.angry: return DesignColors.ritualGold;
      case MoodType.empty: return DesignColors.textMuted;
      case MoodType.unmotivated: return DesignColors.softGrief;
    }
  }

  String _moodLabel(MoodType m) {
    switch (m) {
      case MoodType.happy: return 'Vui vẻ';
      case MoodType.peaceful: return 'Bình yên';
      case MoodType.neutral: return 'Bình thường';
      case MoodType.tired: return 'Mệt';
      case MoodType.anxious: return 'Lo lắng';
      case MoodType.stressed: return 'Căng thẳng';
      case MoodType.sad: return 'Buồn';
      case MoodType.angry: return 'Cáu';
      case MoodType.empty: return 'Trống rỗng';
      case MoodType.unmotivated: return 'Thiếu động lực';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Tổng kết tuần', style: DesignTypography.h3)),
      body: _loading
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.moonLavender))
          : _build(),
    ));
  }

  Widget _build() {
    final insight = _insight!;

    if (insight.checkinCount == 0) {
      return const PremiumEmptyState(
        icon: Icons.insights_outlined,
        title: 'Chưa có dữ liệu tuần này',
        subtitle: 'Check-in vài ngày nữa, mình sẽ bắt đầu nhận ra nhịp cảm xúc của bạn.',
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Streak
        Center(child: Container(
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.lg, vertical: DesignSpacing.sm),
          decoration: BoxDecoration(
            color: DesignColors.ritualGold.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(DesignRadius.pill),
            border: Border.all(color: DesignColors.ritualGold.withValues(alpha: 0.2)),
          ),
          child: Text(
            'Bạn đã lắng nghe mình ${_streak ?? 0} ngày',
            style: DesignTypography.caption.copyWith(color: DesignColors.ritualGold),
          ),
        )),
        const SizedBox(height: DesignSpacing.xl),

        // Summary
        MysticCard(glow: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.insights, color: DesignColors.moonLavender, size: 18),
            const SizedBox(width: 8),
            const Text('Tổng quan', style: DesignTypography.caption),
          ]),
          const SizedBox(height: DesignSpacing.md),
          Text(insight.summary, style: DesignTypography.body.copyWith(height: 1.6)),
        ])),
        const SizedBox(height: DesignSpacing.md),

        // Stats
        Row(children: [
          _statCard('Check-in', '${insight.checkinCount}', Icons.check_circle_outline),
          const SizedBox(width: DesignSpacing.md),
          _statCard('Tâm trạng', _moodLabel(insight.dominantMood), Icons.spa_outlined),
          const SizedBox(width: DesignSpacing.md),
          _statCard('Stress', '${insight.avgStressLevel}', Icons.opacity_outlined),
        ]),
        const SizedBox(height: DesignSpacing.md),

        // Top tags
        if (insight.topReasonTags.isNotEmpty)
          MysticCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Nguyên nhân chính', style: DesignTypography.caption),
            const SizedBox(height: DesignSpacing.md),
            Wrap(spacing: 8, runSpacing: 8,
              children: insight.topReasonTags.map((t) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignColors.moonLavender.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(DesignRadius.pill),
                ),
                child: Text(t, style: const TextStyle(color: DesignColors.moonLavender, fontSize: 12)),
              )).toList(),
            ),
          ])),
      ]),
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Expanded(child: MysticCard(child: Column(children: [
      Icon(icon, color: DesignColors.moonLavender.withValues(alpha: 0.6), size: 20),
      const SizedBox(height: DesignSpacing.sm),
      Text(value, style: DesignTypography.statNumber.copyWith(fontSize: 22)),
      Text(label, style: DesignTypography.caption),
    ])));
  }
}

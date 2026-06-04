import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../core/design/design_gradients.dart';
import '../../../shared/components/mystic_components.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/domain/mood.dart';

/// Mood calendar from local data. No fake data.
class MoodCalendarScreen extends StatefulWidget {
  const MoodCalendarScreen({super.key});

  @override
  State<MoodCalendarScreen> createState() => _MoodCalendarScreenState();
}

class _MoodCalendarScreenState extends State<MoodCalendarScreen> {
  late DateTime _currentMonth;
  Map<String, MoodType> _moodMap = {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) { _loadMonth(); _loaded = true; }
  }

  void _loadMonth() async {
    final storage = context.read<LocalStorage>();
    final checkins = await LocalMoodStore.forMonth(storage, _currentMonth.year, _currentMonth.month);
    if (mounted) setState(() {
      _moodMap = {};
      for (final c in checkins) {
        _moodMap[c.dateKey] = c.mood;
      }
    });
  }

  void _prev() => setState(() {
    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
    _loadMonth();
  });
  void _next() => setState(() {
    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
    _loadMonth();
  });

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

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_currentMonth.year, _currentMonth.month, 1).weekday % 7;

    if (_moodMap.isEmpty && _loaded) {
      // Empty state — intentional, premium
      return MysticBackground(child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Lịch cảm xúc', style: DesignTypography.h3)),
        body: PremiumEmptyState(
          icon: Icons.calendar_month_outlined,
          title: 'Chưa có dữ liệu',
          subtitle: 'Check-in vài ngày nữa, mình sẽ bắt đầu nhận ra những nhịp cảm xúc của bạn.',
        ),
      ));
    }

    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: const Text('Lịch cảm xúc', style: DesignTypography.h3)),
      body: Column(children: [
        // Month nav
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.screen, vertical: DesignSpacing.md),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            IconButton(icon: const Icon(Icons.chevron_left, color: DesignColors.textMuted), onPressed: _prev),
            Text(DateFormat('MMMM yyyy', 'vi').format(_currentMonth),
              style: DesignTypography.h3),
            IconButton(icon: const Icon(Icons.chevron_right, color: DesignColors.textMuted), onPressed: _next),
          ]),
        ),
        // Weekday headers
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
          child: Row(children: ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7']
            .map((d) => Expanded(child: Center(child: Text(d, style: DesignTypography.caption))))
            .toList()),
        ),
        const SizedBox(height: DesignSpacing.sm),
        // Grid
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1),
              itemCount: firstWeekday + daysInMonth,
              itemBuilder: (context, index) {
                if (index < firstWeekday) return const SizedBox();
                final day = index - firstWeekday + 1;
                final key = DateFormat('yyyy-MM-dd').format(DateTime(_currentMonth.year, _currentMonth.month, day));
                final mood = _moodMap[key];
                final isToday = key == DateFormat('yyyy-MM-dd').format(DateTime.now());
                return Container(
                  margin: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: isToday ? DesignColors.moonLavender.withValues(alpha: 0.08) : null,
                    borderRadius: BorderRadius.circular(DesignRadius.sm),
                    border: isToday ? Border.all(color: DesignColors.moonLavender.withValues(alpha: 0.2)) : null,
                  ),
                  child: Center(
                    child: mood != null
                        ? Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _moodColor(mood).withValues(alpha: 0.7),
                              boxShadow: [BoxShadow(color: _moodColor(mood).withValues(alpha: 0.2), blurRadius: 8)],
                            ),
                          )
                        : Text('$day', style: TextStyle(
                            color: isToday ? DesignColors.moonLavender : DesignColors.textMuted,
                            fontSize: 12, fontWeight: isToday ? FontWeight.w600 : FontWeight.w400)),
                  ),
                );
              },
            ),
          ),
        ),
      ]),
    ));
  }
}

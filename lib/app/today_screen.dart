import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../core/design/design_colors.dart';
import '../core/design/design_spacing.dart';
import '../core/design/design_radius.dart';
import '../core/design/design_typography.dart';
import '../core/design/design_motion.dart';
import '../core/storage/local_storage.dart';
import '../shared/components/mystic_components.dart';
import '../core/utils/date_utils.dart';
import '../features/mood_checkin/data/local_mood_checkin.dart';
import '../features/mood_checkin/domain/mood.dart';

class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  bool _checkedIn = false;
  int _streak = 0;
  int _currentTab = 0;
  MoodType? _latestMood;
  String? _predictedState;
  String? _recommendedModule;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final streak = await LocalMoodStore.streak(storage);
    final latest = await LocalMoodStore.latest(storage);
    if (mounted) {
      setState(() {
        _streak = streak;
        if (latest != null) {
          _checkedIn = true;
          _latestMood = latest.mood;
          _predictedState = latest.predictedState;
          _recommendedModule = latest.recommendedModule;
        }
      });
    }
  }

  void _switchTab(int index) {
    if (index == 0) { setState(() => _currentTab = 0); return; }
    final routes = ['', '/reflect-hub', '/calm/breathing', '/insight', '/profile'];
    context.push(routes[index]);
  }

  void _goToMoodCheckin(MoodType mood) {
    context.push('/mood-checkin', extra: mood).then((_) => _load());
  }

  // ─── MOOD GRID ─────────────────────────────────────────────
  static const _moodCards = [
    _MoodEntry('Bình ổn', MoodType.neutral, Icons.sentiment_satisfied),
    _MoodEntry('Vui', MoodType.happy, Icons.sentiment_very_satisfied),
    _MoodEntry('Mệt', MoodType.tired, Icons.sentiment_dissatisfied),
    _MoodEntry('Căng', MoodType.stressed, Icons.sentiment_very_dissatisfied),
    _MoodEntry('Lo', MoodType.anxious, Icons.psychology_outlined),
    _MoodEntry('Buồn', MoodType.sad, Icons.sentiment_dissatisfied),
    _MoodEntry('Trống rỗng', MoodType.empty, Icons.hourglass_empty),
    _MoodEntry('Thiếu ĐL', MoodType.unmotivated, Icons.battery_0_bar),
    _MoodEntry('Bình yên', MoodType.peaceful, Icons.self_improvement),
    _MoodEntry('Khác', MoodType.neutral, Icons.more_horiz),
  ];

  @override
  Widget build(BuildContext context) {
    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: _currentTab == 0
              ? Column(children: [_header(), Expanded(child: _body())])
              : const SizedBox.shrink(),
        ),
        bottomNavigationBar: _nav(),
      ),
    );
  }

  // ─── HEADER ──────────────────────────────────────────────
  Widget _header() {
    return Padding(
      padding: EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.lg, DesignSpacing.screen, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                AppDateUtils.greeting(),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.2),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 4),
              Text(
                _streak > 0
                    ? 'Bạn đã lắng nghe mình $_streak ngày'
                    : 'Hôm nay có thể là ngày đầu tiên bạn lắng nghe mình.',
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: DesignColors.softMuted, height: 1.3),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ]),
          ),
          SizedBox(width: DesignSpacing.sm),
          Container(
            width: 38, height: 38,
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.15)),
            ),
            child: Icon(Icons.person_outline_rounded, color: DesignColors.lavenderMist, size: 20),
          ),
        ],
      ),
    );
  }

  // ─── BODY ─────────────────────────────────────────────────
  Widget _body() {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.xl, DesignSpacing.screen, 100),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (!_checkedIn) ...[
          _heroQuestion(),
          SizedBox(height: DesignSpacing.xl),
          _moodGrid(),
          SizedBox(height: DesignSpacing.xxl),
          _dailyTeaser(),
        ],
        if (_checkedIn) ...[
          _checkinComplete(),
          SizedBox(height: DesignSpacing.lg),
          _recommendedAction(),
          SizedBox(height: DesignSpacing.lg),
          _dailyTeaser(),
        ],
      ]),
    );
  }

  // ─── HERO QUESTION ────────────────────────────────────────
  Widget _heroQuestion() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Hôm nay bạn đang thấy thế nào?',
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.3)),
      SizedBox(height: DesignSpacing.sm),
      Text('Chạm vào cảm xúc gần bạn nhất.',
        style: const TextStyle(fontSize: 13, color: DesignColors.softMuted)),
    ]);
  }

  // ─── MOOD GRID ────────────────────────────────────────────
  Widget _moodGrid() {
    return Wrap(spacing: DesignSpacing.sm, runSpacing: DesignSpacing.sm, children: _moodCards.map((m) {
      return GestureDetector(
        onTap: () => _goToMoodCheckin(m.mood),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.pill),
            border: Border.all(color: DesignColors.softBorder.withValues(alpha: 0.5)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(m.icon, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 16),
            SizedBox(width: 6),
            Text(m.label, style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
          ]),
        ),
      );
    }).toList());
  }

  // ─── DAILY TEASER ─────────────────────────────────────────
  Widget _dailyTeaser() {
    return GestureDetector(
      onTap: () => context.push('/daily-reading'),
      child: Container(
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder.withValues(alpha: 0.3)),
        ),
        child: Row(children: [
          Icon(Icons.auto_stories_rounded, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 18),
          SizedBox(width: DesignSpacing.sm),
          Expanded(
            child: Text('Mở thông điệp hôm nay',
              style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
          ),
          Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
        ]),
      ),
    );
  }

  // ─── CHECK-IN COMPLETE ────────────────────────────────────
  Widget _checkinComplete() {
    final moodLabel = _latestMood?.uiLabel ?? '';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(DesignRadius.md),
        border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.15)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.check_circle_rounded, color: DesignColors.lavenderMist, size: 20),
          SizedBox(width: DesignSpacing.sm),
          Text('Hôm nay bạn đang $moodLabel',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
        ]),
        SizedBox(height: DesignSpacing.sm),
        Text('Cảm ơn bạn đã dành một phút cho mình hôm nay.',
          style: DesignTypography.bodySmall),
      ]),
    );
  }

  // ─── RECOMMENDED ACTION ───────────────────────────────────
  Widget _recommendedAction() {
    final action = _mapRecommendedAction();
    if (action == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(DesignRadius.md),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: DesignColors.pearlCTA.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(DesignRadius.sm),
          ),
          child: Icon(action.icon, color: DesignColors.pearlCTA, size: 20),
        ),
        SizedBox(width: DesignSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(action.label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            if (action.subtitle != null) ...[
              SizedBox(height: 2),
              Text(action.subtitle!, style: const TextStyle(fontSize: 11, color: DesignColors.softMuted)),
            ],
          ]),
        ),
        GestureDetector(
          onTap: () => context.push(action.route),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: DesignColors.pearlCTA.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(DesignRadius.pill),
            ),
            child: Text('Mở', style: const TextStyle(fontSize: 11, color: DesignColors.pearlCTA, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }

  _RecommendAction? _mapRecommendedAction() {
    final state = _predictedState;

    if (state == 'stress') {
      return _RecommendAction(Icons.air, 'Thở chậm một chút', 'Bài tập breathing 1 phút', '/calm/breathing');
    }
    if (state == 'anxiety') {
      return _RecommendAction(Icons.touch_app, 'Grounding nhẹ nhàng', 'Quay về hiện tại với 5 giác quan', '/calm/grounding');
    }
    if (state == 'sleep_issue') {
      return _RecommendAction(Icons.nightlight_round, 'Chuẩn bị nghỉ ngơi', 'Thả lỏng cơ thể trước khi ngủ', '/sleep-winddown');
    }
    if (state == 'low_mood') {
      return _RecommendAction(Icons.edit_note_rounded, 'Viết vài dòng', 'Ghi lại điều đang ở trong lòng', '/journal/new');
    }
    return _RecommendAction(Icons.auto_stories_rounded, 'Mở thông điệp hôm nay', 'Một góc nhìn nhẹ nhàng cho hôm nay', '/daily-reading');
  }

  // ─── BOTTOM NAV ───────────────────────────────────────────
  Widget _nav() {
    return FloatingMysticNav(
      activeIndex: _currentTab,
      items: [
        NavItem(icon: Icons.spa_rounded, label: 'Hôm nay', onTap: () => _switchTab(0)),
        NavItem(icon: Icons.auto_stories_rounded, label: 'Khám phá', onTap: () => _switchTab(1)),
        NavItem(icon: Icons.self_improvement_rounded, label: 'Calm', onTap: () => _switchTab(2)),
        NavItem(icon: Icons.insights_rounded, label: 'Insight', onTap: () => _switchTab(3)),
        NavItem(icon: Icons.person_outline_rounded, label: 'Cá nhân', onTap: () => _switchTab(4)),
      ],
    );
  }
}

class _MoodEntry {
  final String label;
  final MoodType mood;
  final IconData icon;
  const _MoodEntry(this.label, this.mood, this.icon);
}

class _RecommendAction {
  final IconData icon;
  final String label;
  final String? subtitle;
  final String route;
  const _RecommendAction(this.icon, this.label, this.subtitle, this.route);
}

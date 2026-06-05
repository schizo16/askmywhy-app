import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../core/design/design_colors.dart';
import '../core/design/design_spacing.dart';
import '../core/design/design_radius.dart';
import '../core/storage/local_storage.dart';
import '../shared/components/mystic_components.dart';
import '../core/utils/date_utils.dart';
import '../features/mood_checkin/data/local_mood_checkin.dart';
import '../features/mood_checkin/domain/mood.dart';
import '../features/mood_checkin/domain/reason_tag.dart';
import '../features/composite_chart/data/local_birth_store.dart';
import '../features/recommendation/data/listening_progress.dart';
import '../features/recommendation/data/daily_recommendation_engine.dart';
import '../features/recommendation/data/daily_recommendation.dart';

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
  List<ReasonTag> _reasonTags = [];
  bool _hasBirthProfile = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final progress = await ListeningProgressStore.load(storage);
    final latest = await LocalMoodStore.latest(storage);
    final hasProfile = LocalBirthStore.load(storage) != null;
    if (mounted) {
      setState(() {
        _streak = progress.totalPoints > 0 ? progress.currentStreak : 0;
        _hasBirthProfile = hasProfile;
        if (latest != null) {
          _checkedIn = true;
          _latestMood = latest.mood;
          _predictedState = latest.predictedState;
          _recommendedModule = latest.recommendedModule;
          _reasonTags = latest.reasonTags;
        }
      });
    }
  }

  void _switchTab(int index) {
    if (index == 0) { setState(() => _currentTab = 0); return; }
    final routes = ['', '/care-hub', '/reflect-hub', '/insight', '/profile'];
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
          _todayRecommendation(),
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

  // ─── TODAY RECOMMENDATION ────────────────────────────────
  Widget _todayRecommendation() {
    final mood = _latestMood;
    final state = _predictedState;
    if (mood == null || state == null) return const SizedBox.shrink();

    final today = AppDateUtils.toYmd(DateTime.now());
    final rec = DailyRecommendationEngine.generate(
      mood: mood,
      predictedState: state,
      reasonTags: _reasonTags,
      streak: _streak,
      todayDate: today,
      hasBirthProfile: _hasBirthProfile,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(DesignRadius.md),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(rec.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
        SizedBox(height: DesignSpacing.sm),
        Text(rec.summary,
          style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige, height: 1.4)),
        SizedBox(height: DesignSpacing.md),
        _primaryActionRow(rec),
        if (rec.secondaryActionLabel != null && rec.secondaryActionRoute != null) ...[
          SizedBox(height: DesignSpacing.sm),
          _secondaryActionRow(rec.secondaryActionLabel!, rec.secondaryActionRoute!),
        ],
        SizedBox(height: DesignSpacing.md),
        Text(rec.unlockHint ?? '',
          style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic, color: DesignColors.softMuted, height: 1.3)),
      ]),
    );
  }

  Widget _primaryActionRow(DailyRecommendation rec) {
    return GestureDetector(
      onTap: () => context.push(rec.primaryActionRoute),
      child: Container(
        padding: EdgeInsets.all(DesignSpacing.md),
        decoration: BoxDecoration(
          color: DesignColors.pearlCTA.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(DesignRadius.sm),
          border: Border.all(color: DesignColors.pearlCTA.withValues(alpha: 0.15)),
        ),
        child: Row(children: [
          Icon(Icons.play_circle_outline, color: DesignColors.pearlCTA, size: 20),
          SizedBox(width: DesignSpacing.sm),
          Expanded(
            child: Text(rec.primaryActionLabel,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: DesignColors.pearlCTA)),
          ),
          Icon(Icons.chevron_right, color: DesignColors.pearlCTA.withValues(alpha: 0.5), size: 16),
        ]),
      ),
    );
  }

  Widget _secondaryActionRow(String label, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md, vertical: DesignSpacing.sm + 2),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(DesignRadius.sm),
          border: Border.all(color: DesignColors.softBorder.withValues(alpha: 0.5)),
        ),
        child: Row(children: [
          Icon(Icons.explore_outlined, color: DesignColors.mutedBeige.withValues(alpha: 0.7), size: 16),
          SizedBox(width: DesignSpacing.sm),
          Expanded(
            child: Text(label,
              style: const TextStyle(fontSize: 12, color: DesignColors.mutedBeige)),
          ),
          Icon(Icons.arrow_forward_ios, color: DesignColors.softMuted, size: 12),
        ]),
      ),
    );
  }

  // ─── BOTTOM NAV ───────────────────────────────────────────
  Widget _nav() {
    return FloatingMysticNav(
      activeIndex: _currentTab,
      items: [
        NavItem(icon: Icons.spa_rounded, label: 'Hôm nay', onTap: () => _switchTab(0)),
        NavItem(icon: Icons.favorite_outline_rounded, label: 'Chăm mình', onTap: () => _switchTab(1)),
        NavItem(icon: Icons.auto_stories_rounded, label: 'Khám phá', onTap: () => _switchTab(2)),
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

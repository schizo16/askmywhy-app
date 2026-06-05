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
import '../shared/visual_assets.dart';
import '../core/utils/date_utils.dart';
import '../features/mood_checkin/data/local_mood_checkin.dart';

/// Clean wellness Today screen — sans typography, muted tones, minimal glow.
/// One question, one CTA, three steps. Quiet luxury, not fantasy tarot.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen>
    with SingleTickerProviderStateMixin {
  bool _checkedIn = false;
  bool _hasCalmed = false;
  bool _hasRead = false;
  int _currentTab = 0;
  int _streak = 0;

  late AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: DesignMotion.normal * 3),
    )..repeat(reverse: true);
    _loadStreak();
  }

  void _loadStreak() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final storage = context.read<LocalStorage>();
      final s = await LocalMoodStore.streak(storage);
      if (mounted) setState(() => _streak = s);
    });
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  void _switchTab(int index) {
    if (index == 0) { setState(() => _currentTab = 0); return; }
    final routes = ['', '/daily-reading', '/calm/breathing', '/insight', '/profile'];
    context.push(routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [DesignColors.ctaText, DesignColors.nightPlum],
        ),
      ),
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
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              AppDateUtils.greeting(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.2),
            ),
            SizedBox(height: 4),
            Text(
              _streak > 0
                  ? 'Bạn đã lắng nghe mình $_streak ngày'
                  : 'Hôm nay có thể là ngày đầu tiên bạn lắng nghe mình.',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: DesignColors.softMuted, height: 1.3),
            ),
          ]),
          // Clean avatar — subtle, no glow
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
        // Emotional question — clean sans, no serif/italic
        Padding(
          padding: EdgeInsets.only(bottom: DesignSpacing.xxl),
          child: Text(
            _checkedIn
                ? 'Tiếp tục lắng nghe bản thân'
                : 'Hôm nay bạn muốn lắng nghe điều gì trong mình?',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: DesignColors.warmIvory, height: 1.4),
          ),
        ),

        if (!_checkedIn) _ritualCTA(),
        if (_checkedIn) ...[
          _cleanRitualSteps(),
          SizedBox(height: DesignSpacing.lg),
          _dailyPreview(),
        ],
      ]),
    );
  }

  // ─── RITUAL CTA ───────────────────────────────────────────
  Widget _ritualCTA() {
    return Column(children: [
      WarmLunarHeroCard(onStartCheckin: () => context.push('/mood-checkin')),
      SizedBox(height: DesignSpacing.xl),
      // Daily preview
      GestureDetector(
        onTap: () => context.push('/daily-reading'),
        child: Container(
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.md),
            border: Border.all(color: DesignColors.softBorder),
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
      ),
      SizedBox(height: DesignSpacing.md),
      // Relationship reflection entry
      GestureDetector(
        onTap: () => context.push('/relationship-reflection'),
        child: Container(
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.md),
            border: Border.all(color: DesignColors.softBorder),
          ),
          child: Row(children: [
            Icon(Icons.favorite_outline_rounded, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 18),
            SizedBox(width: DesignSpacing.sm),
            Expanded(
              child: Text('Thấu hiểu kết nối',
                style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
            ),
            Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
          ]),
        ),
      ),
      SizedBox(height: DesignSpacing.md),
      // Tarot Topics entry
      GestureDetector(
        onTap: () => context.push('/tarot-topics'),
        child: Container(
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.md),
            border: Border.all(color: DesignColors.softBorder),
          ),
          child: Row(children: [
            Icon(Icons.auto_stories_rounded, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 18),
            SizedBox(width: DesignSpacing.sm),
            Expanded(
              child: Text('Tarot theo chủ đề',
                style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
            ),
            Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
          ]),
        ),
      ),
    ]);
  }

  // ─── CLEAN RITUAL STEPS ───────────────────────────────────
  Widget _cleanRitualSteps() {
    return Column(children: [
      _step(number: '01', title: 'Cảm xúc', subtitle: 'Bạn đang cảm thấy', done: _checkedIn, action: 'Xem lại', onTap: () => context.push('/mood-checkin')),
      SizedBox(height: DesignSpacing.md),
      _step(number: '02', title: 'Bình tâm', subtitle: 'Bài tập nhẹ nhàng', done: _hasCalmed, action: 'Bắt đầu', onTap: () { setState(() => _hasCalmed = true); context.push('/calm/breathing'); }),
      SizedBox(height: DesignSpacing.md),
      _step(number: '03', title: 'Thông điệp', subtitle: 'Lắng nghe trực giác', done: _hasRead, action: 'Mở bài', onTap: () { setState(() => _hasRead = true); context.push('/daily-reading'); }),
    ]);
  }

  Widget _step({
    required String number, required String title, required String subtitle,
    required bool done, required String action, required VoidCallback onTap,
  }) {
    return Container(
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(DesignRadius.md),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Row(children: [
        // Step indicator
        Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
            color: done
                ? DesignColors.lavenderMist.withValues(alpha: 0.15)
                : DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.sm),
            border: Border.all(
              color: done
                  ? DesignColors.lavenderMist.withValues(alpha: 0.3)
                  : DesignColors.softBorder,
            ),
          ),
          child: Center(
            child: done
                ? Icon(Icons.check_rounded, color: DesignColors.lavenderMist, size: 20)
                : Text(number, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.mutedBeige)),
          ),
        ),
        SizedBox(width: DesignSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: DesignColors.softMuted)),
          ]),
        ),
        // Action
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
            ),
            child: Text(action, style: const TextStyle(fontSize: 11, color: DesignColors.lavenderMist, fontWeight: FontWeight.w500)),
          ),
        ),
      ]),
    );
  }

  // ─── DAILY PREVIEW ────────────────────────────────────────
  Widget _dailyPreview() {
    return GestureDetector(
      onTap: () => context.push('/daily-reading'),
      child: Container(
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.2)),
            ),
            child: Icon(Icons.auto_stories_rounded, color: DesignColors.lavenderMist, size: 22),
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Thông điệp hôm nay',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 2),
              Text('Mở bài tarot để nhìn lại',
                style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
            ]),
          ),
          Icon(Icons.chevron_right, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 18),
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
        NavItem(icon: Icons.auto_stories_rounded, label: 'Reflect', onTap: () => _switchTab(1)),
        NavItem(icon: Icons.self_improvement_rounded, label: 'Calm', onTap: () => _switchTab(2)),
        NavItem(icon: Icons.insights_rounded, label: 'Insight', onTap: () => _switchTab(3)),
        NavItem(icon: Icons.person_outline_rounded, label: 'Cá nhân', onTap: () => _switchTab(4)),
      ],
    );
  }
}

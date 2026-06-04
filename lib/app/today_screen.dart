import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../core/design/design_colors.dart';
import '../core/design/design_spacing.dart';
import '../core/design/design_radius.dart';
import '../core/design/design_typography.dart';
import '../core/design/design_shadows.dart';
import '../core/design/design_motion.dart';
import '../core/design/design_gradients.dart';
import '../core/storage/local_storage.dart';
import '../shared/components/mystic_components.dart';
import '../core/utils/date_utils.dart';
import '../features/mood_checkin/data/local_mood_checkin.dart';

/// Premium ritual home — one question, one CTA, three steps, quiet luxury.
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
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: DesignMotion.normal * 3),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOutSine),
    );
    _loadStreak();
  }

  void _loadStreak() async {
    // Need context — use WidgetsBinding for after build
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
    if (index == 0) {
      setState(() => _currentTab = 0);
      return;
    }
    final routes = ['', '/daily-reading', '/calm/breathing', '/insight', '/profile'];
    context.push(routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: _currentTab == 0
              ? Column(
                  children: [
                    _header(),
                    Expanded(child: _body()),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        bottomNavigationBar: _nav(),
      ),
    );
  }

  // ─── HEADER ──────────────────────────────────────────────
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.lg, DesignSpacing.screen, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppDateUtils.greeting(),
                style: DesignTypography.h1.copyWith(fontSize: 24)),
              const SizedBox(height: DesignSpacing.xs),
              Text(
                _streak > 0
                    ? 'Bạn đã lắng nghe mình $_streak ngày'
                    : 'Hôm nay có thể là ngày đầu tiên bạn lắng nghe mình.',
                style: DesignTypography.caption.copyWith(color: DesignColors.ritualGold)),
            ],
          ),
          // Premium avatar orb
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: DesignGradients.primary),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              boxShadow: DesignShadows.glowLavender,
            ),
            child: const Icon(Icons.spa_rounded, color: DesignColors.midnightInk, size: 20),
          ),
        ],
      ),
    );
  }

  // ─── BODY ─────────────────────────────────────────────────
  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.xl, DesignSpacing.screen, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Poetic question
          Padding(
            padding: const EdgeInsets.only(bottom: DesignSpacing.xxl),
            child: Text(
              _checkedIn
                  ? 'Tiếp tục hành trình lắng nghe bản thân'
                  : 'Hôm nay bạn muốn lắng nghe điều gì trong mình?',
              style: DesignTypography.quote.copyWith(fontSize: 18, color: DesignColors.textIvory),
            ),
          ),

          // Before check-in: Ritual CTA
          if (!_checkedIn) ...[
            _ritualCTA(),
          ],

          // After check-in: 3-step ritual
          if (_checkedIn) ...[
            RitualSteps(steps: [
              RitualStepData(
                number: '01', title: 'Cảm xúc', subtitle: 'Bạn đang cảm thấy',
                action: 'Xem lại', done: _checkedIn,
                onTap: () => context.push('/mood-checkin'),
              ),
              RitualStepData(
                number: '02', title: 'Bình tâm', subtitle: 'Bài tập nhẹ nhàng',
                action: 'Bắt đầu', done: _hasCalmed,
                onTap: () { setState(() => _hasCalmed = true); context.push('/calm/breathing'); },
              ),
              RitualStepData(
                number: '03', title: 'Thông điệp', subtitle: 'Lắng nghe trực giác',
                action: 'Mở bài', done: _hasRead,
                onTap: () { setState(() => _hasRead = true); context.push('/daily-reading'); },
              ),
            ]),
            const SizedBox(height: DesignSpacing.lg),
            // Daily card preview
            _dailyPreview(),
          ],
        ],
      ),
    );
  }

  // ─── RITUAL CTA ───────────────────────────────────────────
  Widget _ritualCTA() {
    return Column(
      children: [
        // Glowing aura orb
        AnimatedBuilder(
          animation: _pulseAnim,
          builder: (context, child) => Transform.scale(scale: _pulseAnim.value, child: child),
          child: Container(
            width: 160, height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [
                  Color(0x35A894FF),
                  Color(0x15C9B8FF),
                  Color(0x05FFFFFF),
                ],
              ),
              border: Border.all(color: DesignColors.moonLavender.withValues(alpha: 0.07), width: 0.5),
              boxShadow: [
                BoxShadow(
                  color: DesignColors.moonLavender.withValues(alpha: 0.10),
                  blurRadius: 60, spreadRadius: 20,
                ),
              ],
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.spa_rounded, size: 48, color: DesignColors.moonLavender.withValues(alpha: 0.9)),
                  const SizedBox(height: 8),
                  Text('lắng nghe',
                    style: DesignTypography.caption.copyWith(color: DesignColors.moonLavender, fontSize: 10)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: DesignSpacing.xxl),
        MysticButton(
          label: 'Check-in cảm xúc',
          icon: Icons.spa_outlined,
          onPressed: () => context.push('/mood-checkin'),
        ),
        const SizedBox(height: DesignSpacing.md),
        Text(
          'Chỉ mất vài giây. Không cần viết dài.',
          style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: DesignSpacing.xl),
        // Subtle daily preview
        GestureDetector(
          onTap: () => context.push('/daily-reading'),
          child: Container(
            padding: const EdgeInsets.all(DesignSpacing.lg),
            decoration: DesignGradients.glass(),
            child: Row(
              children: [
                Icon(Icons.auto_stories_rounded, color: DesignColors.moonLavender.withValues(alpha: 0.5), size: 18),
                const SizedBox(width: DesignSpacing.sm),
                Expanded(
                  child: Text('Mở thông điệp hôm nay',
                    style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMist)),
                ),
                Icon(Icons.chevron_right, color: DesignColors.textMuted, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ─── DAILY PREVIEW ────────────────────────────────────────
  Widget _dailyPreview() {
    return GestureDetector(
      onTap: () => context.push('/daily-reading'),
      child: MysticCard(
        glow: true,
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: DesignGradients.primary),
                borderRadius: BorderRadius.circular(DesignRadius.sm),
                boxShadow: DesignShadows.glowLavender,
              ),
              child: const Icon(Icons.auto_stories_rounded, color: DesignColors.midnightInk, size: 22),
            ),
            const SizedBox(width: DesignSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Thông điệp hôm nay',
                    style: DesignTypography.body.copyWith(
                      fontWeight: FontWeight.w600, color: DesignColors.textIvory)),
                  const SizedBox(height: 2),
                  Text('Mở bài tarot để nhìn lại',
                    style: DesignTypography.bodySmall),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: DesignColors.textMuted, size: 18),
          ],
        ),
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

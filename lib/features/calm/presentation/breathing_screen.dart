import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/storage/local_storage.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_motion.dart';
import '../../../core/utils/haptic_service.dart';

/// Premium breathing exercise — sensory silence, one focus object.
class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animCtrl;
  late Animation<double> _scaleAnim;

  static const _inhale = DesignMotion.breathingInhale;
  static const _hold = DesignMotion.breathingHold;
  static const _exhale = DesignMotion.breathingExhale;
  static const _cycle = _inhale + _hold + _exhale;

  int _cycleCount = 0;
  static const _totalCycles = 5;
  String _phase = '';
  bool _running = false;
  bool _complete = false;
  Timer? _phaseTimer;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: _cycle),
    );
    _scaleAnim = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.5, end: 1.0), weight: _inhale.toDouble()),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: _hold.toDouble()),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.5), weight: _exhale.toDouble()),
    ]).animate(_animCtrl);
    _animCtrl.addStatusListener((s) {
      if (s == AnimationStatus.completed) _nextCycle();
    });
  }

  void _nextCycle() {
    _cycleCount++;
    if (_cycleCount >= _totalCycles) {
      HapticService.success(context.read<LocalStorage>());
      setState(() { _complete = true; _running = false; });
      _phaseTimer?.cancel();
      return;
    }
    _animCtrl.forward(from: 0);
  }

  void _start() {
    if (_running) return;
    setState(() { _running = true; _complete = false; _cycleCount = 0; _phase = 'Hít vào'; });
    _animCtrl.forward(from: 0);
    _startPhaseTimer();
  }

  void _startPhaseTimer() {
    _phaseTimer?.cancel();
    var elapsed = 0;
    _phaseTimer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      elapsed += 100;
      final mod = elapsed % _cycle;
      setState(() {
        if (mod < _inhale) _phase = 'Hít vào';
        else if (mod < _inhale + _hold) _phase = 'Giữ';
        else _phase = 'Thở ra';
      });
    });
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _phaseTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MysticQuietScaffold(
      child: _complete ? _completeView() : _exerciseView(),
    );
  }

  Widget _exerciseView() {
    return Column(children: [
      // Top bar
      Padding(
        padding: EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.sm, DesignSpacing.screen, 0),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
          Text('$_cycleCount/$_totalCycles',
            style: DesignTypography.caption.copyWith(color: DesignColors.softMuted)),
        ]),
      ),

      if (_running) ...[
        Spacer(flex: 2),
        // Breathing orb — large, focused, glowing
        AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) => Transform.scale(scale: _scaleAnim.value, child: child),
          child: Container(
            width: 200, height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(colors: [
                Color(0x30A894FF),
                Color(0x10312E81),
                Colors.transparent,
              ]),
              boxShadow: [
                BoxShadow(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.06),
                  blurRadius: 60, spreadRadius: 20,
                ),
              ],
            ),
            child: Center(
              child: Text(_phase,
                style: DesignTypography.caption.copyWith(
                  color: DesignColors.lavenderMist, fontSize: 14, letterSpacing: 2)),
            ),
          ),
        ),
        Spacer(flex: 2),
        // Stop
        TextButton(
          onPressed: () { _phaseTimer?.cancel(); _animCtrl.stop(); setState(() => _running = false); },
          child: Text('Dừng', style: TextStyle(color: DesignColors.softMuted, fontSize: 13)),
        ),
      ] else ...[
        Spacer(flex: 2),
        // Quiet instruction
        Padding(
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.xxl),
          child: Text(
            'Không cần giải quyết mọi thứ ngay lúc này.\nMình chỉ cần quay lại với hơi thở.',
            textAlign: TextAlign.center,
            style: DesignTypography.quote.copyWith(
              color: DesignColors.mutedBeige, fontSize: 15, height: 1.6),
          ),
        ),
        SizedBox(height: DesignSpacing.section),
        // Preview orb (static)
        Container(
          width: 120, height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [
              Color(0x18A894FF),
              Color(0x08312E81),
              Colors.transparent,
            ]),
            border: Border.all(color: DesignColors.softBorder, width: 0.5),
          ),
          child: Center(
            child: Icon(Icons.spa_rounded, color: DesignColors.softMuted, size: 36),
          ),
        ),
        Spacer(flex: 2),
        // Start
        Padding(
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.screen),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _start,
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignColors.lavenderMist.withValues(alpha: 0.12),
                foregroundColor: DesignColors.lavenderMist,
                side: BorderSide(color: DesignColors.lavenderMist.withValues(alpha: 0.2)),
                padding: EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DesignRadius.lg),
                ),
                elevation: 0,
              ),
              child: Text('Bắt đầu', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.2)),
            ),
          ),
        ),
        SizedBox(height: DesignSpacing.screen),
      ],
    ]);
  }

  Widget _completeView() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(DesignSpacing.xxl),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: DesignColors.moodPeaceful.withValues(alpha: 0.1),
              border: Border.all(color: DesignColors.moodPeaceful.withValues(alpha: 0.2)),
            ),
            child: Icon(Icons.check_rounded, color: DesignColors.moodPeaceful, size: 32),
          ),
          SizedBox(height: DesignSpacing.xl),
          Text('Hoàn thành',
            style: DesignTypography.heading, textAlign: TextAlign.center),
          SizedBox(height: DesignSpacing.sm),
          Text('Bạn đã dành thời gian cho chính mình.',
            style: DesignTypography.bodySmall, textAlign: TextAlign.center),
          SizedBox(height: DesignSpacing.xxl),
          MysticButton(
            label: 'Trở về',
            onPressed: () => context.safePop(),
          ),
        ]),
      ),
    );
  }
}

/// Quiet scaffold with deep background — only one focus at a time.
class MysticQuietScaffold extends StatelessWidget {
  final Widget child;
  const MysticQuietScaffold({super.key, required this.child});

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
        body: SafeArea(child: child),
      ),
    );
  }
}

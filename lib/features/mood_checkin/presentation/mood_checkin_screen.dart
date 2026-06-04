import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_fallback.dart';
import '../../../shared/components/mystic_components.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/checkin_result.dart';
import '../data/mood_recommendation_engine.dart';
import '../data/local_mood_checkin.dart';
import '../../attendance/data/attendance_service.dart';

/// Premium mood check-in — aura/orb selector, poetic copy, quiet luxury.
class MoodCheckinScreen extends StatefulWidget {
  const MoodCheckinScreen({super.key});

  @override
  State<MoodCheckinScreen> createState() => _MoodCheckinScreenState();
}

class _MoodCheckinScreenState extends State<MoodCheckinScreen>
    with SingleTickerProviderStateMixin {
  MoodType? _selected;
  List<ReasonTag> _tags = [];
  String _note = '';
  bool _submitting = false;
  CheckInResult? _result;
  bool _showTags = false;

  late AnimationController _orbCtrl;
  late Animation<double> _orbAnim;

  @override
  void initState() {
    super.initState();
    _orbCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _orbAnim = Tween<double>(begin: 0.97, end: 1.03).animate(
      CurvedAnimation(parent: _orbCtrl, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _orbCtrl.dispose();
    super.dispose();
  }

  Color _aura(MoodType m) {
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
    if (_submitting) {
      return MysticBackground(child: Scaffold(
        backgroundColor: Colors.transparent,
        body: const Center(child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 40, height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 2, color: DesignColors.moonLavender)),
            SizedBox(height: 24),
            Text('Đang lắng nghe...',
              style: TextStyle(color: DesignColors.textMist, fontSize: 15)),
          ],
        )),
      ));
    }

    if (_result != null) return _resultScreen();

    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(children: [
          // Close
          Padding(
            padding: const EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.lg, DesignSpacing.screen, 0),
            child: Row(children: [
              GestureDetector(
                onTap: () => context.pop(),
                child: const Icon(Icons.close, color: DesignColors.textMuted, size: 22),
              ),
              const Spacer(),
              if (_selected != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: DesignColors.moonLavender.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(DesignRadius.sm),
                  ),
                  child: Text(_selected!.uiLabel,
                    style: DesignTypography.caption.copyWith(color: DesignColors.moonLavender)),
                ),
            ]),
          ),
          Expanded(child: _showTags ? _tagsStep() : _moodStep()),
        ]),
      ),
    ));
  }

  // ─── STEP 1: AURA ORBS ──────────────────────────────────
  Widget _moodStep() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(DesignSpacing.screen, 0, DesignSpacing.screen, DesignSpacing.xl),
      child: Column(children: [
        const Spacer(flex: 2),
        Text('Cảm xúc nào đang ở gần bạn nhất?',
          style: DesignTypography.h2, textAlign: TextAlign.center),
        const SizedBox(height: DesignSpacing.sm),
        Text('Chạm vào quầng sáng phù hợp',
          style: DesignTypography.bodySmall, textAlign: TextAlign.center),
        const Spacer(),
        SizedBox(
          height: 340,
          child: Center(
            child: Wrap(
              spacing: 16, runSpacing: 16,
              alignment: WrapAlignment.center,
              children: MoodType.values.map((m) {
                final sel = _selected == m;
                return GestureDetector(
                  onTap: () => setState(() => _selected = m),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    width: sel ? 72 : 58,
                    height: sel ? 72 : 58,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        _aura(m).withValues(alpha: sel ? 0.8 : 0.25),
                        _aura(m).withValues(alpha: sel ? 0.2 : 0.05),
                        Colors.transparent,
                      ]),
                      boxShadow: sel ? DesignShadows.orb(_aura(m)) : null,
                      border: sel ? Border.all(color: _aura(m).withValues(alpha: 0.4), width: 1.5) : null,
                    ),
                    child: Center(child: Text(m.uiLabel.substring(0, 1),
                      style: TextStyle(
                        color: sel ? _aura(m) : DesignColors.textMuted,
                        fontSize: sel ? 16 : 13, fontWeight: FontWeight.w600))),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const Spacer(),
        MysticButton(
          label: 'Tiếp tục',
          onPressed: _selected != null ? () => setState(() => _showTags = true) : null,
        ),
      ]),
    );
  }

  // ─── STEP 2: TAGS + NOTE ────────────────────────────────
  Widget _tagsStep() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(DesignSpacing.screen, 0, DesignSpacing.screen, DesignSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Spacer(),
        Text('Điều gì ảnh hưởng đến bạn?',
          style: DesignTypography.h2),
        const SizedBox(height: DesignSpacing.xs),
        Text('Chọn những gì đúng với bạn hôm nay',
          style: DesignTypography.bodySmall),
        const SizedBox(height: DesignSpacing.xl),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(
              spacing: 10, runSpacing: 10,
              children: ReasonTag.values.map((t) {
                final sel = _tags.contains(t);
                return GestureDetector(
                  onTap: () => setState(() {
                    if (sel) { _tags.remove(t); } else { _tags.add(t); }
                  }),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: sel
                          ? DesignColors.moonLavender.withValues(alpha: 0.12)
                          : DesignColors.surfaceGlass,
                      borderRadius: BorderRadius.circular(DesignRadius.pill),
                      border: Border.all(
                        color: sel
                            ? DesignColors.moonLavender.withValues(alpha: 0.3)
                            : DesignColors.borderSoft),
                    ),
                    child: Text(t.uiLabel,
                      style: TextStyle(
                        fontSize: 13,
                        color: sel ? DesignColors.moonLavender : DesignColors.textMist,
                        fontWeight: sel ? FontWeight.w500 : FontWeight.w400)),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: DesignSpacing.md),
        // Journal-like note
        TextField(
          decoration: const InputDecoration(
            hintText: 'Có thể là vài dòng... (không bắt buộc)',
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.all(DesignSpacing.lg),
          ),
          maxLines: 2,
          style: const TextStyle(color: DesignColors.textIvory, fontSize: 14),
          onChanged: (v) => _note = v,
        ),
        const SizedBox(height: DesignSpacing.lg),
        MysticButton(label: 'Hoàn thành', onPressed: _submit),
      ]),
    );
  }

  Future<void> _submit() async {
    if (_selected == null) return;
    setState(() => _submitting = true);
    final result = MoodRecommendationEngine.recommend(_selected!, _tags);
    // Save locally
    final storage = context.read<LocalStorage>();
    await LocalMoodStore.save(storage, LocalMoodCheckin(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      mood: _selected!,
      reasonTags: _tags,
      note: _note.isNotEmpty ? _note : null,
      predictedState: result.predictedState,
      stressLevel: result.stressLevel,
      energyLevel: result.energyLevel,
      recommendedModule: result.recommendedModule,
      createdAt: DateTime.now(),
    ));
    // Attempt attendance sync silently
    if (context.read<AuthState>().canCallApi) {
      apiWithFallback(
        apiCall: () => context.read<AttendanceService>().checkIn(),
        fallback: () async {},
        logLabel: 'attendance-checkin',
      );
    }
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) setState(() {
      _result = result;
      _submitting = false;
    });
  }

  // ─── RESULT ──────────────────────────────────────────────
  Widget _resultScreen() {
    final r = _result!;
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(DesignSpacing.screen),
          child: Column(children: [
            const Spacer(),
            // Glow orb
            Container(
              width: 80, height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [
                  _aura(_selected ?? MoodType.neutral).withValues(alpha: 0.5),
                  Colors.transparent,
                ]),
                boxShadow: [
                  BoxShadow(
                    color: _aura(_selected ?? MoodType.neutral).withValues(alpha: 0.2),
                    blurRadius: 40, spreadRadius: 10),
                ],
              ),
              child: const Center(
                child: Icon(Icons.spa_rounded, size: 36, color: DesignColors.moonLavender)),
            ),
            const SizedBox(height: DesignSpacing.xl),
            const Text('Cảm ơn bạn đã lắng nghe mình',
              style: DesignTypography.h2, textAlign: TextAlign.center),
            const SizedBox(height: DesignSpacing.sm),
            if (r.reflectionPrompt != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
                child: Text(r.reflectionPrompt!,
                  style: DesignTypography.quote.copyWith(
                    color: DesignColors.textMist, fontSize: 15),
                  textAlign: TextAlign.center),
              ),
            const SizedBox(height: DesignSpacing.xxl),
            MysticCard(glow: true, child: Column(children: [
              Row(children: [
                const Icon(Icons.self_improvement, color: DesignColors.ritualGold, size: 18),
                const SizedBox(width: 8),
                Text('Gợi ý nhẹ nhàng',
                  style: DesignTypography.caption.copyWith(color: DesignColors.ritualGold)),
              ]),
              const SizedBox(height: DesignSpacing.sm),
              if (r.suggestedAction != null)
                Text(r.suggestedAction!,
                  style: DesignTypography.body.copyWith(color: DesignColors.textIvory, height: 1.6)),
            ])),
            const SizedBox(height: DesignSpacing.lg),
            MysticButton(
              label: 'Thử bài tập thở',
              icon: Icons.self_improvement,
              onPressed: () => context.push('/calm/breathing'),
            ),
            const SizedBox(height: DesignSpacing.md),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Quay lại', style: TextStyle(color: DesignColors.textMuted)),
            ),
            const Spacer(),
          ]),
        ),
      ),
    ));
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/network/api_client.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_fallback.dart';
import '../../../core/utils/haptic_service.dart';
import '../../share/presentation/share_sheet.dart';
import '../domain/mood.dart';
import '../domain/reason_tag.dart';
import '../domain/checkin_result.dart';
import '../data/mood_recommendation_engine.dart';
import '../data/local_mood_checkin.dart';
import '../data/mood_sync_service.dart';
import '../../attendance/data/attendance_service.dart';

/// Clean wellness mood check-in — one continuous page, large mood card, calm chips.
class MoodCheckinScreen extends StatefulWidget {
  const MoodCheckinScreen({super.key});

  @override
  State<MoodCheckinScreen> createState() => _MoodCheckinScreenState();
}

class _MoodCheckinScreenState extends State<MoodCheckinScreen> {
  MoodType? _selected;
  List<ReasonTag> _tags = [];
  final _noteCtrl = TextEditingController();
  bool _submitting = false;
  CheckInResult? _result;

  /// Gentle descriptions for each mood — no diagnosis, no fear.
  static const _descriptions = {
    MoodType.peaceful: 'Một khoảnh khắc nhẹ hơn để lắng nghe mình.',
    MoodType.happy: 'Một chút năng lượng tích cực trong ngày.',
    MoodType.neutral: 'Ngày thường — không quá đặc biệt, cũng không tệ.',
    MoodType.tired: 'Cơ thể hoặc tâm trí đang cần chậm lại một chút.',
    MoodType.anxious: 'Có thể bạn đang giữ vài điều chưa rõ trong đầu.',
    MoodType.stressed: 'Áp lực đang nhiều hơn một chút so với bình thường.',
    MoodType.sad: 'Một ngày cảm xúc hơi nặng hơn. Cũng ổn thôi.',
    MoodType.angry: 'Có điều gì đó đang làm bạn không hài lòng.',
    MoodType.empty: 'Không cảm thấy gì đặc biệt — cũng là một cảm giác.',
    MoodType.unmotivated: 'Không có nhiều năng lượng để bắt đầu điều gì đó.',
  };

  Color _moodColor(MoodType m) {
    switch (m) {
      case MoodType.happy: return DesignColors.moodHappy;
      case MoodType.peaceful: return DesignColors.moodPeaceful;
      case MoodType.neutral: return DesignColors.mutedBeige;
      case MoodType.tired: return DesignColors.moodTired;
      case MoodType.anxious: return DesignColors.moodAnxious;
      case MoodType.stressed: return DesignColors.moodStressed;
      case MoodType.sad: return DesignColors.moodSad;
      case MoodType.angry: return DesignColors.moodHappy;
      case MoodType.empty: return DesignColors.softMuted;
      case MoodType.unmotivated: return DesignColors.moodTired;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final extra = GoRouterState.of(context).extra;
      if (extra is MoodType) {
        setState(() => _selected = extra);
      }
    });
  }

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_submitting) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [DesignColors.ctaText, DesignColors.nightPlum],
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 36, height: 36,
                child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist)),
              SizedBox(height: 20),
              Text('Đang lắng nghe...',
                style: TextStyle(color: DesignColors.mutedBeige, fontSize: 14)),
            ],
          )),
        ),
      );
    }

    if (_result != null) return _resultScreen();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [DesignColors.ctaText, DesignColors.nightPlum],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(children: [
            // Close + selected label
            Padding(
              padding: EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.md, DesignSpacing.screen, 0),
              child: Row(children: [
                GestureDetector(
                  onTap: () => context.safePop(),
                  child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
                ),
                Spacer(),
                if (_selected != null)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(DesignRadius.sm),
                    ),
                    child: Text(_selected!.uiLabel,
                      style: const TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
                  ),
              ]),
            ),

            // Main scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(DesignSpacing.screen, DesignSpacing.lg, DesignSpacing.screen, DesignSpacing.xl),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  // Header
                  Text('Bạn đang cảm thấy thế nào?',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.2)),
                  SizedBox(height: 4),
                  Text('Chọn trạng thái gần với bạn nhất lúc này.',
                    style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),

                  SizedBox(height: DesignSpacing.xl),

                  // Large selected mood card
                  _buildMoodCard(),

                  SizedBox(height: DesignSpacing.xl),

                  // Mood chips
                  _buildMoodChips(),

                  SizedBox(height: DesignSpacing.xxl),

                  // Reason tags (shown when mood selected)
                  if (_selected != null) ...[
                    Text('Điều gì ảnh hưởng nhiều nhất?',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
                    SizedBox(height: DesignSpacing.md),
                    _buildReasonChips(),
                    SizedBox(height: DesignSpacing.xl),

                    // Note
                    Text('Một câu ghi lại cũng đủ.',
                      style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
                    SizedBox(height: DesignSpacing.sm),
                    TextField(
                      controller: _noteCtrl,
                      decoration: InputDecoration(
                        hintText: 'Hôm nay mình cảm thấy…',
                        filled: true,
                        fillColor: DesignColors.plumTaupe,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(DesignRadius.md),
                          borderSide: BorderSide(color: DesignColors.softBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(DesignRadius.md),
                          borderSide: BorderSide(color: DesignColors.softBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(DesignRadius.md),
                          borderSide: BorderSide(color: DesignColors.lavenderMist, width: 0.5),
                        ),
                        contentPadding: EdgeInsets.all(DesignSpacing.lg),
                      ),
                      maxLines: 2,
                      style: const TextStyle(color: DesignColors.warmIvory, fontSize: 14),
                      onChanged: (v) {},
                    ),
                    SizedBox(height: DesignSpacing.xl),

                    // CTA
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ButtonStyle(
                          padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 15)),
                          shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(DesignRadius.md),
                          )),
                          backgroundColor: const WidgetStatePropertyAll(DesignColors.lavenderMist),
                          foregroundColor: const WidgetStatePropertyAll(DesignColors.ctaText),
                          elevation: const WidgetStatePropertyAll(0),
                          overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.08)),
                        ),
                        child: Text('Tiếp tục',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ─── LARGE MOOD CARD ─────────────────────────────────────
  Widget _buildMoodCard() {
    if (_selected == null) {
      // Empty state — prompt to select below
      return Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.xxl),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.lg),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Column(children: [
          Icon(Icons.spa_outlined, color: DesignColors.softMuted, size: 32),
          SizedBox(height: DesignSpacing.md),
          Text('Chạm vào một trạng thái bên dưới',
            style: TextStyle(fontSize: 14, color: DesignColors.softMuted)),
        ]),
      );
    }

    final color = _moodColor(_selected!);
    final description = _descriptions[_selected!] ?? '';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.xl),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(DesignRadius.lg),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Row(children: [
        // Color accent bar
        Container(
          width: 4,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: DesignSpacing.lg),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_selected!.uiLabel,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: color, height: 1.2)),
            SizedBox(height: 4),
            Text(description,
              style: const TextStyle(fontSize: 13, color: DesignColors.mutedBeige, height: 1.4)),
          ]),
        ),
      ]),
    );
  }

  // ─── MOOD CHIPS ──────────────────────────────────────────
  Widget _buildMoodChips() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Trạng thái',
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: DesignColors.softMuted, letterSpacing: 0.3)),
      SizedBox(height: DesignSpacing.sm),
      Wrap(
        spacing: 8, runSpacing: 8,
        children: MoodType.values.map((m) {
          final sel = _selected == m;
          final color = _moodColor(m);
          return GestureDetector(
            onTap: () => setState(() => _selected = m),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: sel ? color.withValues(alpha: 0.12) : DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(DesignRadius.pill),
                border: Border.all(
                  color: sel ? color.withValues(alpha: 0.3) : DesignColors.softBorder,
                ),
              ),
              child: Text(m.uiLabel,
                style: TextStyle(
                  fontSize: 13,
                  color: sel ? color : DesignColors.mutedBeige,
                  fontWeight: sel ? FontWeight.w500 : FontWeight.w400,
                )),
            ),
          );
        }).toList(),
      ),
    ]);
  }

  // ─── REASON CHIPS ────────────────────────────────────────
  Widget _buildReasonChips() {
    return Wrap(
      spacing: 8, runSpacing: 8,
      children: ReasonTag.values.map((t) {
        final sel = _tags.contains(t);
        return GestureDetector(
          onTap: () => setState(() {
            if (sel) { _tags.remove(t); } else { _tags.add(t); }
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: sel ? DesignColors.lavenderMist.withValues(alpha: 0.1) : DesignColors.plumTaupe,
              borderRadius: BorderRadius.circular(DesignRadius.pill),
              border: Border.all(
                color: sel ? DesignColors.lavenderMist.withValues(alpha: 0.2) : DesignColors.softBorder,
              ),
            ),
            child: Text(t.uiLabel,
              style: TextStyle(
                fontSize: 13,
                color: sel ? DesignColors.lavenderMist : DesignColors.mutedBeige,
                fontWeight: sel ? FontWeight.w500 : FontWeight.w400,
              )),
          ),
        );
      }).toList(),
    );
  }

  // ─── SUBMIT ────────────────────────────────────────────────
  Future<void> _submit() async {
    if (_selected == null) return;
    setState(() => _submitting = true);
    final result = MoodRecommendationEngine.recommend(_selected!, _tags);

    final localId = DateTime.now().millisecondsSinceEpoch.toString();
    final createdAt = DateTime.now();
    final note = _noteCtrl.text.trim();

    final storage = context.read<LocalStorage>();
    await LocalMoodStore.save(storage, LocalMoodCheckin(
      id: localId, mood: _selected!, reasonTags: _tags,
      note: note.isNotEmpty ? note : null,
      predictedState: result.predictedState, stressLevel: result.stressLevel,
      energyLevel: result.energyLevel, recommendedModule: result.recommendedModule,
      soundscape: result.soundscape, hapticPattern: result.hapticPattern,
      visualTheme: result.visualTheme, createdAt: createdAt,
    ));

    final auth = context.read<AuthState>();
    if (auth.canCallApi) {
      MoodSyncService(context.read<ApiClient>(), storage).syncOne(LocalMoodCheckin(
        id: localId, mood: _selected!, reasonTags: _tags,
        note: note.isNotEmpty ? note : null,
        predictedState: result.predictedState, stressLevel: result.stressLevel,
        energyLevel: result.energyLevel, recommendedModule: result.recommendedModule,
        soundscape: result.soundscape, hapticPattern: result.hapticPattern,
        visualTheme: result.visualTheme, createdAt: createdAt,
      ));
      apiWithFallback(
        apiCall: () => context.read<AttendanceService>().checkIn(),
        fallback: () async {}, logLabel: 'attendance-checkin',
      );
    }

    await Future.delayed(const Duration(milliseconds: 300));
    await HapticService.success(storage);
    if (mounted) setState(() { _result = result; _submitting = false; });
  }

  // ─── RESULT ──────────────────────────────────────────────
  Widget _resultScreen() {
    final r = _result!;
    final color = _moodColor(_selected ?? MoodType.neutral);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: [DesignColors.ctaText, DesignColors.nightPlum],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(DesignSpacing.screen),
            child: Column(children: [
              Spacer(),
              // Simple circle — clean, minimal
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: 0.08),
                  border: Border.all(color: color.withValues(alpha: 0.2)),
                ),
                child: Center(
                  child: Icon(Icons.spa_outlined, size: 32, color: DesignColors.lavenderMist)),
              ),
              SizedBox(height: DesignSpacing.xl),
              Text('Cảm ơn bạn đã lắng nghe mình',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: DesignColors.warmIvory),
                textAlign: TextAlign.center),
              SizedBox(height: DesignSpacing.sm),
              if (r.reflectionPrompt != null)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
                  child: Text(r.reflectionPrompt!,
                    style: const TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5),
                    textAlign: TextAlign.center),
                ),
              SizedBox(height: DesignSpacing.xxl),

              // Suggestion card — clean, no glow
              Container(
                padding: EdgeInsets.all(DesignSpacing.lg),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(DesignRadius.md),
                  border: Border.all(color: DesignColors.softBorder),
                ),
                child: Column(children: [
                  Row(children: [
                    Icon(Icons.self_improvement, color: DesignColors.lavenderMist, size: 16),
                    SizedBox(width: 6),
                    Text('Gợi ý',
                      style: TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
                  ]),
                  SizedBox(height: DesignSpacing.sm),
                  if (r.suggestedAction != null)
                    Text(r.suggestedAction!,
                      style: const TextStyle(fontSize: 14, color: DesignColors.warmIvory, height: 1.5)),
                ]),
              ),
              SizedBox(height: DesignSpacing.lg),

              // CTA
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push('/calm/breathing'),
                  style: ButtonStyle(
                    padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 15)),
                    shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(DesignRadius.md),
                    )),
                    backgroundColor: const WidgetStatePropertyAll(DesignColors.lavenderMist),
                    foregroundColor: const WidgetStatePropertyAll(DesignColors.ctaText),
                    elevation: const WidgetStatePropertyAll(0),
                    overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.08)),
                  ),
                  child: Text('Thử bài tập thở',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
              SizedBox(height: DesignSpacing.md),
              GestureDetector(
                onTap: () => ShareSheet.show(
                  context: context,
                  body: r.reflectionPrompt ?? 'Hôm nay mình đã check-in cảm xúc.',
                  subtitle: r.suggestedAction,
                  sourceLabel: 'Check-in cảm xúc',
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.share_outlined, color: DesignColors.softMuted, size: 14),
                  SizedBox(width: 6),
                  Text('Chia sẻ thông điệp',
                    style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                ]),
              ),
              SizedBox(height: DesignSpacing.md),
              TextButton(
                onPressed: () => context.safePop(),
                child: Text('Quay lại', style: TextStyle(color: DesignColors.softMuted, fontSize: 13)),
              ),
              Spacer(),
            ]),
          ),
        ),
      ),
    );
  }
}

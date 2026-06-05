import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/notifications/local_reminder_service.dart';
import '../data/sleep_winddown_model.dart';
import '../data/sleep_winddown_store.dart';
import '../data/sleep_copy.dart';

class SleepWinddownScreen extends StatefulWidget {
  const SleepWinddownScreen({super.key});

  @override
  State<SleepWinddownScreen> createState() => _SleepWinddownScreenState();
}

class _SleepWinddownScreenState extends State<SleepWinddownScreen> {
  SleepWinddownLog? _log;
  final _noteCtrl = TextEditingController();
  bool _loading = true;
  bool _complete = false;

  String get _todaySeed => DateFormat('yyyy-MM-dd').format(DateTime.now());

  final _selectedPrompt = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _noteCtrl.dispose();
    _selectedPrompt.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) _load();
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final log = await SleepWinddownStore.today(storage);
    if (log.note != null) _noteCtrl.text = log.note!;
    if (mounted) setState(() { _log = log; _complete = log.isComplete; _loading = false; });
  }

  Future<void> _save(SleepWinddownLog log) async {
    final storage = context.read<LocalStorage>();
    await SleepWinddownStore.save(storage, log);
    if (mounted) setState(() { _log = log; _complete = log.isComplete; });
  }

  void _toggleStep(String key) {
    if (_log == null) return;
    final steps = List<String>.from(_log!.completedSteps);
    if (!steps.contains(key)) steps.add(key);
    final updated = _log!.copyWith(completedSteps: steps, note: _noteCtrl.text.trim().isNotEmpty ? _noteCtrl.text.trim() : null);
    _save(updated);
  }

  void _saveNote() {
    if (_log == null) return;
    final updated = _log!.copyWith(note: _noteCtrl.text.trim().isNotEmpty ? _noteCtrl.text.trim() : null);
    _save(updated);
  }

  Future<void> _toggleReminder(bool v) async {
    if (_log == null) return;
    final updated = _log!.copyWith(reminderEnabled: v);
    await _save(updated);
    if (v) {
      await LocalReminderService().scheduleSleepReminder(updated.reminderHour, updated.reminderMinute);
    } else {
      await LocalReminderService().cancelSleepReminder();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Chuẩn bị ngủ', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: _loading
            ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
            : _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final notePrompts = SleepCopy.notePrompts(seed: _todaySeed);
    final gentlePrompts = SleepCopy.gentlePrompts(seed: _todaySeed);

    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(SleepCopy.introLine(seed: _todaySeed),
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: DesignColors.warmIvory)),
        SizedBox(height: DesignSpacing.sm),
        Text(SleepCopy.introSubtitle(seed: _todaySeed),
          style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5)),
        SizedBox(height: DesignSpacing.xxl),

        _ritualCard(
          step: 1,
          title: 'Thở chậm 1 phút',
          icon: Icons.air,
          done: _log!.completedSteps.contains('breathe'),
          onTap: () => context.push('/calm/breathing').then((_) => _toggleStep('breathe')),
          actionLabel: 'Bắt đầu',
        ),
        SizedBox(height: DesignSpacing.md),

        _ritualCard(
          step: 2,
          title: 'Viết một dòng',
          icon: Icons.edit_note_rounded,
          done: _log!.completedSteps.contains('write'),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: DesignSpacing.sm),
            Wrap(spacing: 6, runSpacing: 6,
              children: notePrompts.map((p) => GestureDetector(
                onTap: () {
                  _noteCtrl.text = p;
                  _saveNote();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: DesignColors.lavenderMist.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.15), width: 0.5),
                  ),
                  child: Text(p, style: TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
                ),
              )).toList(),
            ),
            SizedBox(height: DesignSpacing.sm),
            Container(
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: const Color(0x08FFFFFF),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
              ),
              child: TextField(
                controller: _noteCtrl,
                maxLines: 3,
                onChanged: (_) => _saveNote(),
                decoration: InputDecoration(
                  hintText: SleepCopy.noteHint(seed: _todaySeed),
                  hintStyle: TextStyle(color: DesignColors.softMuted.withValues(alpha: 0.4), fontSize: 13),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isCollapsed: true,
                ),
                style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.6),
                cursorColor: DesignColors.lavenderMist,
              ),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        _ritualCard(
          step: 3,
          title: 'Chọn lời nhắc nhẹ cho tối nay',
          icon: Icons.auto_awesome,
          done: _log!.completedSteps.contains('choose'),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: DesignSpacing.sm),
            Wrap(spacing: 6, runSpacing: 6,
              children: gentlePrompts.map((p) {
                return GestureDetector(
                  onTap: () {
                    _selectedPrompt.value = p;
                    _toggleStep('choose');
                  },
                  child: ValueListenableBuilder<String?>(
                    valueListenable: _selectedPrompt,
                    builder: (_, sel, __) {
                      final active = sel == p;
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: active
                              ? const Color(0x14E8DEF8)
                              : const Color(0x12FFFFFF),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: active
                                ? DesignColors.lavenderMist.withValues(alpha: 0.4)
                                : const Color(0x0CFFFFFF),
                            width: 0.5,
                          ),
                        ),
                        child: Text(p,
                          style: TextStyle(fontSize: 13, color: active ? DesignColors.lavenderMist : DesignColors.mutedBeige)),
                      );
                    },
                  ),
                );
              }).toList(),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xl),

        _reminderToggle(),
        SizedBox(height: DesignSpacing.xl),

        if (_complete) ...[
          _completionCard(),
          SizedBox(height: DesignSpacing.xl),
        ],

        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.md),
          decoration: BoxDecoration(
            color: const Color(0x08FFFFFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 12),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Những gợi ý này không phải hướng dẫn y tế về giấc ngủ. Hãy lắng nghe cơ thể bạn.',
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xxl),
      ]),
    );
  }

  Widget _ritualCard({
    required int step,
    required String title,
    required IconData icon,
    required bool done,
    VoidCallback? onTap,
    String? actionLabel,
    Widget? child,
  }) {
    return _cardSurface(
      glow: !done,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 28, height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done
                  ? DesignColors.lavenderMist.withValues(alpha: 0.15)
                  : const Color(0x08FFFFFF),
              border: Border.all(
                color: done ? DesignColors.lavenderMist : DesignColors.softMuted.withValues(alpha: 0.3),
              ),
            ),
            child: Center(
              child: done
                  ? Icon(Icons.check, size: 14, color: DesignColors.lavenderMist)
                  : Text('$step', style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
            ),
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(child: Text(title,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600,
              color: done ? DesignColors.lavenderMist : DesignColors.warmIvory))),
          if (onTap != null && !done && actionLabel != null)
            GestureDetector(
              onTap: onTap,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(actionLabel, style: TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
              ),
            ),
        ]),
        if (child != null) child,
      ]),
    );
  }

  Widget _cardSurface({required Widget child, bool glow = false}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: glow ? const Color(0x14E8DEF8) : const Color(0x12FFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: glow ? const Color(0x1CE8DEF8) : const Color(0x0CFFFFFF),
          width: 0.5,
        ),
      ),
      child: child,
    );
  }

  Widget _reminderToggle() {
    return _cardSurface(
      child: Row(children: [
        Icon(Icons.nightlight_round, color: DesignColors.softMuted, size: 18),
        SizedBox(width: DesignSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Nhắc mình chuẩn bị ngủ',
              style: TextStyle(fontSize: 14, color: DesignColors.warmIvory)),
            Text('22:30 mỗi tối',
              style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
          ]),
        ),
        Switch(
          value: _log!.reminderEnabled,
          onChanged: _toggleReminder,
          activeColor: DesignColors.lavenderMist,
        ),
      ]),
    );
  }

  Widget _completionCard() {
    return _cardSurface(
      glow: true,
      child: Row(children: [
        Icon(Icons.nightlight_round, color: DesignColors.pearlCTA, size: 24),
        SizedBox(width: DesignSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(SleepCopy.completionMessage(seed: _todaySeed),
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            if (_selectedPrompt.value != null) ...[
              SizedBox(height: DesignSpacing.sm),
              Text('"${_selectedPrompt.value}"',
                style: TextStyle(fontSize: 13, color: DesignColors.lavenderMist, fontStyle: FontStyle.italic)),
            ],
          ]),
        ),
      ]),
    );
  }
}

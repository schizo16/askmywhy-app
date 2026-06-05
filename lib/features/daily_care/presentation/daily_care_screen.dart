import 'package:flutter/foundation.dart';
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
import '../data/daily_care_model.dart';
import '../data/daily_care_store.dart';
import '../data/daily_care_copy.dart';

class DailyCareScreen extends StatefulWidget {
  const DailyCareScreen({super.key});

  @override
  State<DailyCareScreen> createState() => _DailyCareScreenState();
}

class _DailyCareScreenState extends State<DailyCareScreen> {
  DailyCareLog? _log;
  bool _loading = true;
  bool _reminderEnabled = false;

  String get _todaySeed => DateFormat('yyyy-MM-dd').format(DateTime.now());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) _load();
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final log = await DailyCareStore.today(storage);
    final reminder = storage.getBool('daily_care_reminder') ?? false;
    if (mounted) setState(() { _log = log; _reminderEnabled = reminder; _loading = false; });
  }

  Future<void> _addWater(int ml) async {
    if (_log == null) return;
    final updated = _log!.copyWith(waterMl: _log!.waterMl + ml);
    await _save(updated);
  }

  Future<void> _toggleAction(String key) async {
    if (_log == null) return;
    final actions = List<String>.from(_log!.completedActions);
    if (actions.contains(key)) {
      actions.remove(key);
    } else {
      actions.add(key);
    }
    final updated = _log!.copyWith(completedActions: actions);
    await _save(updated);
  }

  Future<void> _save(DailyCareLog log) async {
    final storage = context.read<LocalStorage>();
    await DailyCareStore.save(storage, log);
    if (mounted) setState(() => _log = log);
  }

  Future<void> _toggleReminder(bool v) async {
    setState(() => _reminderEnabled = v);
    final storage = context.read<LocalStorage>();
    await storage.setBool('daily_care_reminder', v);
    if (v) {
      if (!kIsWeb) {
        await LocalReminderService().requestPermission();
        await LocalReminderService().scheduleWaterReminders();
      }
    } else {
      if (!kIsWeb) {
        await LocalReminderService().cancelWaterReminders();
      }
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
          title: Text('Chăm mình hôm nay', style: DesignTypography.title),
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
    final log = _log!;

    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(DailyCareCopy.subtitle(seed: _todaySeed),
          style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5)),
        SizedBox(height: DesignSpacing.xxl),

        _waterCard(log),
        SizedBox(height: DesignSpacing.lg),

        Text('Những điều nhỏ', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist, letterSpacing: 0.5)),
        SizedBox(height: DesignSpacing.md),
        ...CareAction.all.map((a) => Padding(
          padding: EdgeInsets.only(bottom: DesignSpacing.sm),
          child: _actionTile(a, log.completedActions.contains(a.key)),
        )),
        SizedBox(height: DesignSpacing.xl),

        _reminderToggle(),
        SizedBox(height: DesignSpacing.xl),

        GestureDetector(
          onTap: () => context.push('/sleep-winddown'),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(DesignSpacing.lg),
            decoration: BoxDecoration(
              color: const Color(0x12FFFFFF),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
            ),
            child: Row(children: [
              Icon(Icons.nightlight_round, color: DesignColors.lavenderMist, size: 22),
              SizedBox(width: DesignSpacing.md),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Chuẩn bị ngủ',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
                  SizedBox(height: 2),
                  Text('Tắt bớt tiếng ồn trong đầu trước khi nghỉ.',
                    style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                ]),
              ),
              Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
            ]),
          ),
        ),
        SizedBox(height: DesignSpacing.xl),

        Center(
          child: Text(DailyCareCopy.careEncouragement(seed: _todaySeed),
            style: TextStyle(fontSize: 13, color: DesignColors.softMuted, fontStyle: FontStyle.italic)),
        ),
        SizedBox(height: DesignSpacing.md),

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
                'Những gợi ý này không phải hướng dẫn y tế. Hãy lắng nghe cơ thể bạn.',
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xxl),
      ]),
    );
  }

  Widget _waterCard(DailyCareLog log) {
    final pct = log.waterPercent;
    final remaining = (log.waterGoalMl - log.waterMl).clamp(0, log.waterGoalMl);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0x14E8DEF8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x1CE8DEF8), width: 0.5),
      ),
      child: Column(children: [
        Row(children: [
          Icon(Icons.water_drop_outlined, color: DesignColors.lavenderMist, size: 20),
          SizedBox(width: 8),
          Text('Nước', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
          Spacer(),
          Text('${log.waterMl} / ${log.waterGoalMl} ml',
            style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
        ]),
        SizedBox(height: DesignSpacing.lg),

        ClipRRect(
          borderRadius: BorderRadius.circular(DesignRadius.pill),
          child: Container(
            height: 8,
            child: LinearProgressIndicator(
              value: pct,
              backgroundColor: const Color(0x08FFFFFF),
              valueColor: AlwaysStoppedAnimation<Color>(DesignColors.lavenderMist),
            ),
          ),
        ),
        SizedBox(height: DesignSpacing.sm),

        Text(
          remaining > 0
              ? DailyCareCopy.waterRemaining(remaining, seed: _todaySeed)
              : DailyCareCopy.waterComplete(seed: _todaySeed),
          style: TextStyle(fontSize: 12, color: DesignColors.softMuted, fontStyle: FontStyle.italic)),
        SizedBox(height: DesignSpacing.lg),

        Row(children: [
          Expanded(child: _waterBtn('+100', 100)),
          SizedBox(width: DesignSpacing.sm),
          Expanded(child: _waterBtn('+250', 250)),
          SizedBox(width: DesignSpacing.sm),
          Expanded(child: _waterBtn('+500', 500)),
        ]),
      ]),
    );
  }

  Widget _waterBtn(String label, int ml) {
    return GestureDetector(
      onTap: () => _addWater(ml),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: DesignColors.lavenderMist.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Center(
          child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist)),
        ),
      ),
    );
  }

  Widget _actionTile(CareAction action, bool done) {
    return GestureDetector(
      onTap: () => _toggleAction(action.key),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md, vertical: DesignSpacing.sm + 2),
        decoration: BoxDecoration(
          color: done ? const Color(0x14E8DEF8) : const Color(0x12FFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: done ? DesignColors.lavenderMist.withValues(alpha: 0.3) : const Color(0x0CFFFFFF),
            width: 0.5,
          ),
        ),
        child: Row(children: [
          Container(
            width: 22, height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? DesignColors.lavenderMist : Colors.transparent,
              border: Border.all(
                color: done ? DesignColors.lavenderMist : DesignColors.softMuted,
                width: 1.5,
              ),
            ),
            child: done
                ? Icon(Icons.check, size: 14, color: DesignColors.deepAubergine)
                : null,
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(
            child: Text(action.label,
              style: TextStyle(
                fontSize: 14,
                color: done ? DesignColors.lavenderMist : DesignColors.mutedBeige,
                decoration: done ? TextDecoration.lineThrough : null,
              )),
          ),
        ]),
      ),
    );
  }

  Widget _reminderToggle() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md, vertical: DesignSpacing.sm),
      decoration: BoxDecoration(
        color: const Color(0x12FFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
      ),
      child: Row(children: [
        Icon(Icons.notifications_outlined, color: DesignColors.softMuted, size: 18),
        SizedBox(width: DesignSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Nhắc mình uống nước', style: TextStyle(fontSize: 14, color: DesignColors.warmIvory)),
            Text('Nhắc nhẹ mỗi 2 giờ', style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
          ]),
        ),
        Switch(
          value: _reminderEnabled,
          onChanged: _toggleReminder,
          activeColor: DesignColors.lavenderMist,
        ),
      ]),
    );
  }
}

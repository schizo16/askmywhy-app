import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../shared/components/mystic_components.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/data/server_mood_models.dart';
import '../../mood_checkin/domain/mood.dart';

/// Mood calendar — backend API when authenticated, local fallback always.
/// Mood legend + selected-day detail card.
class MoodCalendarScreen extends StatefulWidget {
  const MoodCalendarScreen({super.key});

  @override
  State<MoodCalendarScreen> createState() => _MoodCalendarScreenState();
}

class _MoodCalendarScreenState extends State<MoodCalendarScreen> {
  late DateTime _currentMonth;
  Map<String, MoodType> _moodMap = {};
  String? _selectedDate;
  int _syncedCount = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadMonth();
  }

  Future<void> _loadMonth() async {
    setState(() => _loading = true);
    final storage = context.read<LocalStorage>();
    final auth = context.read<AuthState>();
    final month = DateFormat('yyyy-MM').format(_currentMonth);

    final localCheckins = await LocalMoodStore.forMonth(storage, _currentMonth.year, _currentMonth.month);
    final moodMap = <String, MoodType>{};
    for (final c in localCheckins) {
      moodMap[c.dateKey] = c.mood;
    }
    int synced = 0;
    for (final c in localCheckins) if (c.synced) synced++;

    if (auth.canCallApi) {
      final api = context.read<ApiClient>();
      await apiWithFallback(
        apiCall: () async {
          final svc = MoodHistoryService(api);
          final serverCal = await svc.getCalendar(month);
          for (final day in serverCal.days) {
            if (day.dominantMood != null && !moodMap.containsKey(day.date)) {
              final mt = MoodType.values.firstWhere(
                (m) => m.apiValue == day.dominantMood, orElse: () => MoodType.neutral);
              moodMap[day.date] = mt;
            }
          }
          synced = localCheckins.where((c) => c.synced).length;
        },
        fallback: () async {},
        logLabel: 'mood-calendar',
      );
    }

    if (mounted) setState(() { _moodMap = moodMap; _syncedCount = synced; _loading = false; });
  }

  void _prev() { setState(() { _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1); _selectedDate = null; }); _loadMonth(); }
  void _next() { setState(() { _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1); _selectedDate = null; }); _loadMonth(); }

  Widget _buildEmptyCalendar() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [DesignColors.deepAubergine, DesignColors.nightPlum]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('Lịch cảm xúc', style: DesignTypography.title)),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.calendar_month_outlined, size: 40, color: DesignColors.softMuted.withValues(alpha: 0.4)),
            SizedBox(height: DesignSpacing.lg),
            Text('Chưa có dữ liệu tuần này',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: DesignSpacing.sm),
            Text('Check-in cảm xúc để bắt đầu thấy nhịp của mình.',
              style: TextStyle(fontSize: 14, color: DesignColors.softMuted), textAlign: TextAlign.center),
            SizedBox(height: DesignSpacing.xxl),
            // Mood color legend
            Container(
              padding: EdgeInsets.all(DesignSpacing.lg),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: DesignColors.softBorder),
              ),
              child: Column(children: [
                Text('Màu sắc sẽ hiện trên lịch',
                  style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                SizedBox(height: DesignSpacing.md),
                Wrap(spacing: 8, runSpacing: 6,
                  children: [
                    _legendDot(DesignColors.moodHappy, 'Vui'),
                    _legendDot(DesignColors.moodPeaceful, 'Bình yên'),
                    _legendDot(DesignColors.mutedBeige, 'Bình thường'),
                    _legendDot(DesignColors.moodTired, 'Mệt'),
                    _legendDot(DesignColors.moodStressed, 'Stress'),
                    _legendDot(DesignColors.moodSad, 'Buồn'),
                    _legendDot(DesignColors.moodAnxious, 'Lo lắng'),
                  ],
                ),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
        SizedBox(width: 4),
        Text(label, style: TextStyle(color: DesignColors.softMuted, fontSize: 10)),
      ]),
    );
  }

  Color _moodColor(MoodType m) {
    switch (m) {
      case MoodType.happy: return DesignColors.moodHappy;
      case MoodType.peaceful: return DesignColors.moodPeaceful;
      case MoodType.neutral: return DesignColors.mutedBeige;
      case MoodType.tired: return DesignColors.moodTired;
      case MoodType.anxious: return DesignColors.moodAnxious;
      case MoodType.stressed: return DesignColors.moodStressed;
      case MoodType.sad: return DesignColors.moodSad;
      case MoodType.angry: return DesignColors.pearlCTA;
      case MoodType.empty: return DesignColors.softMuted;
      case MoodType.unmotivated: return DesignColors.moodTired;
    }
  }

  String _moodLabel(MoodType m) => m.uiLabel;

  static const _legendItems = [
    (MoodType.happy, 'Vui'),
    (MoodType.peaceful, 'Bình yên'),
    (MoodType.neutral, 'Bình thường'),
    (MoodType.tired, 'Mệt'),
    (MoodType.stressed, 'Stress'),
    (MoodType.sad, 'Buồn'),
    (MoodType.anxious, 'Lo lắng'),
  ];

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_currentMonth.year, _currentMonth.month, 1).weekday % 7;

    if (_moodMap.isEmpty && !_loading) {
      return _buildEmptyCalendar();
    }

    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('Lịch cảm xúc', style: DesignTypography.title)),
      body: Column(children: [
        // Month nav
        Padding(
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.screen, vertical: DesignSpacing.sm),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            IconButton(icon: Icon(Icons.chevron_left, color: DesignColors.softMuted), onPressed: _prev),
            Column(children: [
              Text(DateFormat('MMMM yyyy', 'vi').format(_currentMonth), style: DesignTypography.title),
              if (_syncedCount > 0)
                Text('$_syncedCount đã đồng bộ', style: DesignTypography.caption.copyWith(color: DesignColors.pearlCTA)),
            ]),
            IconButton(icon: Icon(Icons.chevron_right, color: DesignColors.softMuted), onPressed: _next),
          ]),
        ),
        // Weekday headers
        Padding(
          padding: EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
          child: Row(children: ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7']
            .map((d) => Expanded(child: Center(child: Text(d, style: DesignTypography.caption))))
            .toList()),
        ),
        SizedBox(height: DesignSpacing.sm),
        // Grid
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: DesignSpacing.lg),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, childAspectRatio: 1),
              itemCount: firstWeekday + daysInMonth,
              itemBuilder: (context, index) {
                if (index < firstWeekday) return SizedBox();
                final day = index - firstWeekday + 1;
                final key = DateFormat('yyyy-MM-dd').format(DateTime(_currentMonth.year, _currentMonth.month, day));
                final mood = _moodMap[key];
                final isToday = key == DateFormat('yyyy-MM-dd').format(DateTime.now());
                final isSelected = key == _selectedDate;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = isSelected ? null : key),
                  child: Container(
                    margin: EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: isSelected ? DesignColors.lavenderMist.withValues(alpha: 0.12) : null,
                      borderRadius: BorderRadius.circular(DesignRadius.sm),
                      border: isToday ? Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.2)) : null,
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
                              color: isToday ? DesignColors.lavenderMist : DesignColors.softMuted,
                              fontSize: 12, fontWeight: isToday ? FontWeight.w600 : FontWeight.w400)),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        // Selected day detail card
        if (_selectedDate != null && _moodMap.containsKey(_selectedDate))
          Padding(
            padding: EdgeInsets.fromLTRB(DesignSpacing.screen, 0, DesignSpacing.screen, DesignSpacing.sm),
            child: MysticCard(
              child: Row(children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _moodColor(_moodMap[_selectedDate]!).withValues(alpha: 0.7),
                    boxShadow: [BoxShadow(color: _moodColor(_moodMap[_selectedDate]!).withValues(alpha: 0.2), blurRadius: 8)],
                  ),
                ),
                SizedBox(width: DesignSpacing.md),
                Text(_selectedDate!, style: DesignTypography.body.copyWith(color: DesignColors.mutedBeige)),
                Spacer(),
                Text(_moodLabel(_moodMap[_selectedDate]!), style: DesignTypography.body.copyWith(fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        // Mood legend
        Padding(
          padding: EdgeInsets.fromLTRB(DesignSpacing.screen, 0, DesignSpacing.screen, DesignSpacing.sm),
          child: Wrap(spacing: 8, runSpacing: 6,
            children: _legendItems.map((item) {
              final (mood, label) = item;
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(DesignRadius.pill),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _moodColor(mood).withValues(alpha: 0.7),
                    ),
                  ),
                  SizedBox(width: 4),
                  Text(label, style: TextStyle(color: DesignColors.mutedBeige, fontSize: 10)),
                ]),
              );
            }).toList(),
          ),
        ),
      ]),
    ));
  }
}

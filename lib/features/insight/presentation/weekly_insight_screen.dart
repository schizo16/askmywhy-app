import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../shared/components/mystic_components.dart';
import '../data/local_insight_generator.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/data/server_mood_models.dart';
import '../../mood_checkin/domain/mood.dart';

class WeeklyInsightScreen extends StatefulWidget {
  const WeeklyInsightScreen({super.key});

  @override
  State<WeeklyInsightScreen> createState() => _WeeklyInsightScreenState();
}

class _WeeklyInsightScreenState extends State<WeeklyInsightScreen> {
  bool _loading = true;
  bool _isFromServer = false;
  int _checkinCount = 0;
  MoodType _dominantMood = MoodType.neutral;
  List<String> _topTags = [];
  int _avgStress = 0;
  String _summary = '';
  String _suggestion = '';
  int _streak = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final storage = context.read<LocalStorage>();
    final auth = context.read<AuthState>();

    final streak = await LocalMoodStore.streak(storage);
    final localGen = LocalInsightGenerator(storage);
    final localInsight = await localGen.generate();
    _applyLocal(localInsight, streak);

    if (auth.canCallApi) {
      final api = context.read<ApiClient>();
      await apiWithFallback(
        apiCall: () async {
          final svc = MoodHistoryService(api);
          final server = await svc.getWeeklyInsight();
          if (mounted) setState(() { _applyServer(server, streak); _isFromServer = true; });
        },
        fallback: () async {},
        logLabel: 'weekly-insight',
      );
    }
    if (mounted) setState(() => _loading = false);
  }

  void _applyLocal(LocalInsight insight, int streak) {
    _checkinCount = insight.checkinCount;
    _dominantMood = insight.dominantMood;
    _topTags = insight.topReasonTags;
    _avgStress = insight.avgStressLevel;
    _summary = insight.summary;
    _streak = streak;
    _suggestion = '';
    _isFromServer = false;
  }

  void _applyServer(ServerWeeklyInsight server, int streak) {
    _checkinCount = server.checkinCount;
    _dominantMood = server.dominantMood != null
        ? MoodType.values.firstWhere((m) => m.apiValue == server.dominantMood, orElse: () => MoodType.neutral)
        : MoodType.neutral;
    _topTags = server.topReasonTags;
    _avgStress = server.averageStressLevel ?? 0;
    _summary = server.summary;
    _suggestion = server.suggestion;
    _streak = streak;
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

  String _moodLabel(MoodType m) {
    switch (m) {
      case MoodType.happy: return 'Vui';
      case MoodType.peaceful: return 'Bình yên';
      case MoodType.neutral: return 'Bình ổn';
      case MoodType.tired: return 'Mệt';
      case MoodType.anxious: return 'Lo lắng';
      case MoodType.stressed: return 'Căng';
      case MoodType.sad: return 'Buồn';
      case MoodType.angry: return 'Cáu';
      case MoodType.empty: return 'Trống';
      case MoodType.unmotivated: return 'Thiếu ĐL';
    }
  }

  Widget _buildEmptyInsight() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [DesignColors.deepAubergine, DesignColors.nightPlum]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('Tổng kết tuần', style: DesignTypography.title)),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.insights_outlined, size: 40, color: DesignColors.softMuted.withValues(alpha: 0.4)),
            SizedBox(height: DesignSpacing.lg),
            Text('Chưa có dữ liệu tuần này',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: DesignSpacing.sm),
            Text('Check-in thêm vài ngày nữa để\nbắt đầu thấy nhịp cảm xúc của bạn.',
              style: TextStyle(fontSize: 14, color: DesignColors.softMuted), textAlign: TextAlign.center),
            SizedBox(height: DesignSpacing.xxl),
            Container(
              padding: EdgeInsets.all(DesignSpacing.lg),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: DesignColors.softBorder),
              ),
              child: Column(children: [
                Row(children: [
                  Icon(Icons.check_circle_outline, size: 14, color: DesignColors.softMuted.withValues(alpha: 0.5)),
                  SizedBox(width: 8),
                  Text('Check-in cảm xúc hằng ngày', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                ]),
                SizedBox(height: 8),
                Row(children: [
                  Icon(Icons.spa_outlined, size: 14, color: DesignColors.softMuted.withValues(alpha: 0.5)),
                  SizedBox(width: 8),
                  Text('Xem tâm trạng chính trong tuần', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                ]),
                SizedBox(height: 8),
                Row(children: [
                  Icon(Icons.insights, size: 14, color: DesignColors.softMuted.withValues(alpha: 0.5)),
                  SizedBox(width: 8),
                  Text('Nhận gợi ý nhẹ nhàng', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text('Tổng kết tuần', style: DesignTypography.title)),
      body: _loading
          ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
          : _build(),
    ));
  }

  Widget _build() {
    if (_checkinCount == 0) {
      return _buildEmptyInsight();
    }

    return ListView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      children: [
        // Streak + source
        Center(child: Column(children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: DesignSpacing.lg, vertical: DesignSpacing.sm),
            decoration: BoxDecoration(
              color: DesignColors.pearlCTA.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(DesignRadius.pill),
              border: Border.all(color: DesignColors.pearlCTA.withValues(alpha: 0.2)),
            ),
            child: Text(
              'Bạn đã lắng nghe mình $_streak ngày',
              style: DesignTypography.caption.copyWith(color: DesignColors.pearlCTA),
            ),
          ),
          if (_isFromServer)
            Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text('Đồng bộ từ tài khoản',
                style: DesignTypography.caption.copyWith(color: DesignColors.softMuted, fontSize: 9)),
            ),
        ])),
        SizedBox(height: DesignSpacing.xl),

        // Weekly summary
        RitualCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.insights, color: DesignColors.lavenderMist, size: 18),
              SizedBox(width: 8),
              Text('Tổng quan tuần', style: DesignTypography.caption),
            ]),
            SizedBox(height: DesignSpacing.md),
            Text(_summary, style: DesignTypography.body.copyWith(height: 1.6)),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        // Suggestion (from server)
        if (_suggestion.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.md),
            child: MysticCard(glow: true, child: Row(children: [
              Icon(Icons.auto_awesome, color: DesignColors.pearlCTA, size: 18),
              SizedBox(width: 8),
              Expanded(child: Text(_suggestion, style: DesignTypography.body.copyWith(height: 1.5))),
            ])),
          ),

        // Stats row
        Row(children: [
          _statCard('Check-in', '$_checkinCount', Icons.check_circle_outline),
          SizedBox(width: DesignSpacing.md),
          _statCard('Tâm trạng', _moodLabel(_dominantMood), Icons.spa_outlined),
          SizedBox(width: DesignSpacing.md),
          _statCard('Stress', '$_avgStress/100', Icons.opacity_outlined),
        ]),
        SizedBox(height: DesignSpacing.md),

        // Top reason tags
        if (_topTags.isNotEmpty)
          MysticCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.edit_note_rounded, color: DesignColors.moodStressed, size: 16),
              SizedBox(width: 8),
              Text('Nguyên nhân chính', style: DesignTypography.caption),
            ]),
            SizedBox(height: DesignSpacing.md),
            Wrap(spacing: 8, runSpacing: 8,
              children: _topTags.map((t) => Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(DesignRadius.pill),
                ),
                child: Text(t, style: const TextStyle(color: DesignColors.lavenderMist, fontSize: 12)),
              )).toList(),
            ),
          ])),
        SizedBox(height: DesignSpacing.md),

        // Một điều nên để ý
        MysticCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.lightbulb_outline, color: DesignColors.moodPeaceful, size: 16),
            SizedBox(width: 8),
            Text('Một điều nên để ý', style: DesignTypography.caption),
          ]),
          SizedBox(height: DesignSpacing.md),
          Text(
            _suggestion.isNotEmpty
                ? _suggestion
                : 'Nhìn lại vài ngày gần đây, bạn có thể chọn một điều nhỏ để chăm mình nhẹ hơn.',
            style: DesignTypography.body.copyWith(height: 1.5),
          ),
        ])),
        SizedBox(height: DesignSpacing.xl),

        // Safety note
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.md),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(DesignRadius.sm),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 12),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Tổng kết này dựa trên những gì bạn tự ghi lại, không phải đánh giá tâm lý.',
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4),
              ),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),
        GestureDetector(
          onTap: () => context.push('/calendar'),
          child: Container(
            padding: EdgeInsets.all(DesignSpacing.md),
            decoration: BoxDecoration(
              color: DesignColors.plumTaupe.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
            ),
            child: Row(children: [
              Icon(Icons.calendar_month, color: DesignColors.softMuted, size: 14),
              SizedBox(width: 8),
              Text('Xem lịch cảm xúc', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
              Spacer(),
              Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 14),
            ]),
          ),
        ),
        SizedBox(height: DesignSpacing.xxl),
      ],
    );
  }

  Widget _statCard(String label, String value, IconData icon) {
    return Expanded(child: MysticCard(child: Column(children: [
      Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.6), size: 20),
      SizedBox(height: DesignSpacing.sm),
      Text(value, style: DesignTypography.statNumber.copyWith(fontSize: 20), textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
      Text(label, style: DesignTypography.caption),
    ])));
  }
}

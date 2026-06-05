import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../data/local_insight_generator.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/data/server_mood_models.dart';
import '../../mood_checkin/domain/mood.dart';
import '../../../mock_tools/mock_tool_card.dart';
import '../../../mock_tools/mock_tool_data.dart';

const _glassBg = Color(0x12FFFFFF);
const _glassBorder = Color(0x10FFFFFF);
const _cardBg = Color(0x14E8DEF8);

const _glassRadius = 20.0;
const _tileRadius = 18.0;
const _pillRadius = 22.0;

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
    return Padding(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        _glassShell(
          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Icon(Icons.insights_outlined, size: 36, color: DesignColors.softMuted.withValues(alpha: 0.5)),
        ),
        SizedBox(height: DesignSpacing.xl),
        Text('Chưa có dữ liệu tuần này',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: DesignColors.warmIvory, height: 1.3)),
        SizedBox(height: DesignSpacing.sm),
        Text('Check-in thêm vài ngày nữa để\nbắt đầu thấy nhịp cảm xúc của bạn.',
          style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5), textAlign: TextAlign.center),
        SizedBox(height: DesignSpacing.xxl),
        _glassCard(
          padding: EdgeInsets.all(DesignSpacing.lg),
          child: Column(children: [
            _tipRow(Icons.check_circle_outline, 'Check-in cảm xúc hằng ngày'),
            SizedBox(height: 10),
            _tipRow(Icons.spa_outlined, 'Xem tâm trạng chính trong tuần'),
            SizedBox(height: 10),
            _tipRow(Icons.insights, 'Nhận gợi ý nhẹ nhàng'),
          ]),
        ),
      ]),
    );
  }

  Widget _tipRow(IconData icon, String text) {
    return Row(children: [
      Icon(icon, size: 14, color: DesignColors.softMuted.withValues(alpha: 0.5)),
      SizedBox(width: 10),
      Text(text, style: TextStyle(fontSize: 13, color: DesignColors.softMuted, height: 1.4)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [DesignColors.deepAubergine, DesignColors.nightPlum],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text('Tổng kết tuần', style: DesignTypography.title)),
        body: _loading
            ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
            : _build(),
      ),
    );
  }

  Widget _build() {
    if (_checkinCount == 0) {
      return _buildEmptyInsight();
    }

    return ListView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      children: [
        _buildStreakPill(),
        SizedBox(height: DesignSpacing.xl),

        _glassCard(
          padding: EdgeInsets.all(DesignSpacing.lg),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _cardHeader(Icons.insights, DesignColors.lavenderMist, 'Tổng quan tuần'),
            SizedBox(height: DesignSpacing.md),
            Text(_summary, style: DesignTypography.body.copyWith(height: 1.65)),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        if (_suggestion.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.md),
            child: _glassCard(
              highlight: true,
              padding: EdgeInsets.all(DesignSpacing.lg),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Icon(Icons.auto_awesome, color: DesignColors.pearlCTA, size: 18),
                ),
                SizedBox(width: 10),
                Expanded(child: Text(_suggestion, style: DesignTypography.body.copyWith(height: 1.55))),
              ]),
            ),
          ),

        _buildStatRow(),
        SizedBox(height: DesignSpacing.md),

        if (_topTags.isNotEmpty) _buildTagsCard(),
        SizedBox(height: DesignSpacing.md),

        _buildNoteCard(),
        SizedBox(height: DesignSpacing.xl),

        _buildSafetyNote(),
        SizedBox(height: DesignSpacing.md),

        _buildCalendarLink(),
        SizedBox(height: DesignSpacing.xl),

        Text('Công cụ phân tích',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist, letterSpacing: 0.3)),
        SizedBox(height: DesignSpacing.md),
        ...mockToolsForCategory('Insight').map((tool) => Padding(
          padding: EdgeInsets.only(bottom: DesignSpacing.md),
          child: MockToolCard(tool: tool),
        )),
        SizedBox(height: DesignSpacing.xxl),
      ],
    );
  }

  Widget _buildStreakPill() {
    return Center(child: Column(children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(_pillRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: _glassBg,
              borderRadius: BorderRadius.circular(_pillRadius),
              border: Border.all(color: _glassBorder),
            ),
            child: Text(
              'Bạn đã lắng nghe mình $_streak ngày',
              style: GoogleFonts.manrope(
                fontSize: 13, fontWeight: FontWeight.w500,
                color: DesignColors.pearlCTA, letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ),
      if (_isFromServer)
        Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text('Đồng bộ từ tài khoản',
            style: GoogleFonts.manrope(fontSize: 10, color: DesignColors.softMuted.withValues(alpha: 0.6), letterSpacing: 0.3)),
        ),
    ]));
  }

  Widget _buildStatRow() {
    return Row(children: [
      _statTile('Check-in', '$_checkinCount', Icons.check_circle_outline),
      SizedBox(width: 10),
      _statTile('Tâm trạng', _moodLabel(_dominantMood), Icons.spa_outlined),
      SizedBox(width: 10),
      _statTile('Stress', '$_avgStress/100', Icons.opacity_outlined),
    ]);
  }

  Widget _statTile(String label, String value, IconData icon) {
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_tileRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 8),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(_tileRadius),
              border: Border.all(color: _glassBorder),
            ),
            child: Column(children: [
              Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.65), size: 20),
              SizedBox(height: 10),
              Text(value,
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 22, fontWeight: FontWeight.w600, letterSpacing: -0.3,
                  color: DesignColors.warmIvory,
                ),
                textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
              SizedBox(height: 4),
              Text(label,
                style: GoogleFonts.manrope(fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0.5, color: DesignColors.softMuted),
                textAlign: TextAlign.center),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _buildTagsCard() {
    return _glassCard(
      padding: EdgeInsets.all(DesignSpacing.lg),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _cardHeader(Icons.edit_note_rounded, DesignColors.moodStressed, 'Nguyên nhân chính'),
        SizedBox(height: DesignSpacing.md),
        Wrap(spacing: 8, runSpacing: 8,
          children: _topTags.map((t) => ClipRRect(
            borderRadius: BorderRadius.circular(_pillRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(_pillRadius),
                  border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.1)),
                ),
                child: Text(t, style: TextStyle(color: DesignColors.lavenderMist, fontSize: 12, fontWeight: FontWeight.w500)),
              ),
            ),
          )).toList(),
        ),
      ]),
    );
  }

  Widget _buildNoteCard() {
    return _glassCard(
      padding: EdgeInsets.all(DesignSpacing.lg),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        _cardHeader(Icons.lightbulb_outline, DesignColors.moodPeaceful, 'Một điều nên để ý'),
        SizedBox(height: DesignSpacing.md),
        Text(
          _suggestion.isNotEmpty
              ? _suggestion
              : 'Nhìn lại vài ngày gần đây, bạn có thể chọn một điều nhỏ để chăm mình nhẹ hơn.',
          style: DesignTypography.body.copyWith(height: 1.55),
        ),
      ]),
    );
  }

  Widget _buildSafetyNote() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(_glassRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          padding: EdgeInsets.all(DesignSpacing.md),
          decoration: BoxDecoration(
            color: _glassBg,
            borderRadius: BorderRadius.circular(_glassRadius),
            border: Border.all(color: _glassBorder),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: EdgeInsets.only(top: 1),
              child: Icon(Icons.shield_outlined, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 13),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Tổng kết này dựa trên những gì bạn tự ghi lại, không phải đánh giá tâm lý.',
                style: GoogleFonts.manrope(fontSize: 11, color: DesignColors.softMuted.withValues(alpha: 0.7), height: 1.45, letterSpacing: 0.1),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _buildCalendarLink() {
    return GestureDetector(
      onTap: () => context.push('/calendar'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_glassRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: DesignSpacing.lg, vertical: 14),
            decoration: BoxDecoration(
              color: _glassBg,
              borderRadius: BorderRadius.circular(_glassRadius),
              border: Border.all(color: _glassBorder),
            ),
            child: Row(children: [
              Icon(Icons.calendar_month, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 16),
              SizedBox(width: 10),
              Text('Xem lịch cảm xúc',
                style: GoogleFonts.manrope(fontSize: 13, fontWeight: FontWeight.w500, color: DesignColors.lavenderMist.withValues(alpha: 0.85), letterSpacing: 0.1)),
              Spacer(),
              Icon(Icons.chevron_right, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 18),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _cardHeader(IconData icon, Color color, String title) {
    return Row(children: [
      Icon(icon, color: color.withValues(alpha: 0.8), size: 16),
      SizedBox(width: 8),
      Text(title, style: GoogleFonts.manrope(
        fontSize: 12, fontWeight: FontWeight.w600, letterSpacing: 0.4, color: color.withValues(alpha: 0.8),
      )),
    ]);
  }

  Widget _glassCard({required Widget child, EdgeInsetsGeometry padding = EdgeInsets.zero, bool highlight = false}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(_glassRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: highlight ? DesignColors.pearlCTA.withValues(alpha: 0.06) : _cardBg,
            borderRadius: BorderRadius.circular(_glassRadius),
            border: Border.all(color: highlight ? DesignColors.pearlCTA.withValues(alpha: 0.1) : _glassBorder),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _glassShell({required Widget child, EdgeInsetsGeometry padding = EdgeInsets.zero}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: _glassBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _glassBorder),
          ),
          child: child,
        ),
      ),
    );
  }
}

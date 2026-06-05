import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../domain/birth_profile.dart';
import '../domain/composite_result.dart';
import '../domain/local_chart_usecase.dart';
import '../data/composite_api_service.dart';
import '../data/local_birth_store.dart';

/// Composite chart result screen with freemium preview.
/// - Guest users: always try API, show preview only + login CTA.
/// - Authenticated users: full result from backend.
class CompositeChartResultScreen extends StatefulWidget {
  final BirthProfile? profile;
  const CompositeChartResultScreen({super.key, this.profile});

  @override
  State<CompositeChartResultScreen> createState() => _CompositeChartResultScreenState();
}

class _CompositeChartResultScreenState extends State<CompositeChartResultScreen> {
  CompositeChartResult? _result;
  bool _loading = true;
  bool _isGuest = true;

  // Login-flow state
  String? _loginMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  BirthProfile get _profile => widget.profile ?? BirthProfile(birthDate: '');

  Future<void> _load() async {
    final profile = _profile;
    final storage = context.read<LocalStorage>();

    // Determine auth state for display gating
    final auth = context.read<AuthState>();
    if (mounted) setState(() => _isGuest = auth.isGuest);

    // Save profile locally
    if (profile.birthDate.isNotEmpty) {
      await LocalBirthStore.save(storage, profile);
    }

    // Always try backend API first — guest-accessible endpoint
    if (profile.birthDate.isNotEmpty) {
      final api = context.read<ApiClient>();
      await apiWithFallback(
        apiCall: () async {
          final svc = CompositeChartApiService(api);
          final server = await svc.generate(profile);
          if (mounted) setState(() {
            _result = CompositeChartResult(
              overview: server.overview ?? 'Đã nhận được dữ liệu từ máy chủ.',
              energy: 'Dữ liệu biểu đồ đã được tải.',
              strengths: [],
              watchOut: [],
              reflectionSuggestion: '',
              reflectionQuestion: 'Điều gì trong bản đồ này khiến bạn chú ý nhất?',
              isBackendGenerated: true,
            );
            _loading = false;
          });
        },
        fallback: () async { _generateLocal(profile); },
        logLabel: 'composite-chart',
      );
    } else {
      _generateLocal(profile);
    }
  }

  void _generateLocal(BirthProfile profile) {
    final uc = LocalChartUseCase();
    if (mounted) setState(() {
      _result = uc.generate(profile);
      _loading = false;
    });
  }

  Future<void> _handleLogin() async {
    final auth = context.read<AuthState>();
    final ok = await auth.login();
    if (!mounted) return;
    if (ok) {
      // Reload with Bearer token for full result
      _loginMessage = null;
      _isGuest = false;
      _loading = true;
      _result = null;
      _load();
    } else {
      setState(() {
        _loginMessage = 'Tính năng đăng nhập sẽ khả dụng khi cấu hình tài khoản hoàn tất.';
      });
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
          title: Text('Lá số tổng hợp', style: DesignTypography.title),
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
    final r = _result!;
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Source badge
        _sourceBadge(r),
        SizedBox(height: DesignSpacing.xl),

        // --- Preview sections (guest & authenticated) ---
        _section('Tổng quan nhẹ', r.overview, icon: Icons.spa_outlined),
        SizedBox(height: DesignSpacing.md),

        _section('Năng lượng nổi bật', r.energy, icon: Icons.wb_sunny_outlined),
        SizedBox(height: DesignSpacing.md),

        // Gợi ý phản tư
        if (r.reflectionSuggestion.isNotEmpty)
          _section('Gợi ý phản tư', r.reflectionSuggestion, icon: Icons.auto_awesome, color: DesignColors.pearlCTA),
        if (r.reflectionSuggestion.isNotEmpty) SizedBox(height: DesignSpacing.md),

        // Câu hỏi hôm nay
        if (r.reflectionQuestion.isNotEmpty)
          _section('Câu hỏi hôm nay', r.reflectionQuestion, icon: Icons.edit_note_rounded, color: DesignColors.lavenderMist),
        if (r.reflectionQuestion.isNotEmpty) SizedBox(height: DesignSpacing.xl),

        // --- Full sections (authenticated only) ---
        if (!_isGuest) ...[
          // Điểm mạnh
          if (r.strengths.isNotEmpty)
            _section('Điểm mạnh', r.strengths.join('\n'), icon: Icons.favorite_outline),
          if (r.strengths.isNotEmpty) SizedBox(height: DesignSpacing.md),

          // Điều cần để ý
          if (r.watchOut.isNotEmpty)
            _section('Điều cần để ý', r.watchOut.join('\n'), icon: Icons.edit_note_rounded, color: DesignColors.moodAnxious),
          if (r.watchOut.isNotEmpty) SizedBox(height: DesignSpacing.md),
        ],

        // Missing fields notes
        if (r.missingHour)
          Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.sm),
            child: Text('⚠ Giờ sinh chưa có nên phần phân tích chỉ nên xem như gợi ý rất nhẹ.',
              style: TextStyle(fontSize: 12, color: DesignColors.moodAnxious, height: 1.4)),
          ),
        if (r.missingPlace)
          Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.sm),
            child: Text('Nơi sinh có thể giúp cá nhân hóa thêm trong các phiên bản sau.',
              style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
          ),

        // --- Locked CTA for guest users ---
        if (_isGuest) ...[
          SizedBox(height: DesignSpacing.section),
          _lockedCtaCard(),
          SizedBox(height: DesignSpacing.lg),
        ],

        // Safety note
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.md),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 14),
            SizedBox(width: 8),
            Expanded(
              child: Text(r.safetyNote,
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xl),
      ]),
    );
  }

  /// Source badge indicating where the result came from.
  Widget _sourceBadge(CompositeChartResult r) {
    String text;
    Color color;

    if (r.isBackendGenerated && !_isGuest) {
      text = 'Lá số đầy đủ';
      color = DesignColors.lavenderMist;
    } else if (r.isBackendGenerated) {
      text = 'Bản xem trước từ Ask My Why';
      color = DesignColors.lavenderMist;
    } else {
      text = 'Bản xem trước phản tư · offline';
      color = DesignColors.softMuted;
    }

    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0x12FFFFFF),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
        ),
        child: Text(text,
          style: TextStyle(fontSize: 10, color: color)),
      ),
    );
  }

  /// Locked card prompting guest to log in for full analysis.
  Widget _lockedCtaCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0x14E8DEF8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x1CE8DEF8), width: 0.5),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Icon(Icons.lock_outline, color: DesignColors.lavenderMist.withValues(alpha: 0.5), size: 24),
        SizedBox(height: DesignSpacing.sm),
        Text('Mở bản lá số đầy đủ',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: DesignColors.mutedBeige)),
        SizedBox(height: DesignSpacing.sm),
        Text(
          'Đăng nhập để lưu hồ sơ sinh, xem lại lá số và mở thêm các lớp phân tích cá nhân hóa.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13, color: DesignColors.softMuted, height: 1.5)),
        SizedBox(height: DesignSpacing.lg),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _handleLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignColors.lavenderMist,
              foregroundColor: DesignColors.deepAubergine,
              padding: EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: Text('Đăng nhập để xem thêm',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ),
        if (_loginMessage != null) ...[
          SizedBox(height: DesignSpacing.sm),
          Text(_loginMessage!,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
        ],
      ]),
    );
  }

  Widget _section(String title, String text, {IconData? icon, Color? color}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0x12FFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (icon != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Row(children: [
              Icon(icon, color: color ?? DesignColors.lavenderMist, size: 16),
              SizedBox(width: 8),
              Text(title, style: TextStyle(fontSize: 11, color: color ?? DesignColors.lavenderMist)),
            ]),
          ),
        Text(text, style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.6)),
      ]),
    );
  }
}

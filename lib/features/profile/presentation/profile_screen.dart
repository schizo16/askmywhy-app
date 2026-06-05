import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_typography.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../core/config/app_config.dart';
import '../../../mock_tools/mock_tool_card.dart';
import '../../../mock_tools/mock_tool_data.dart';

const _glassBg = Color(0x0CFFFFFF);
const _glassBorder = Color(0x0CFFFFFF);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthState>();

    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 12)),
            SliverToBoxAdapter(child: _header()),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 40),
              sliver: SliverList(delegate: SliverChildListDelegate([
                SizedBox(height: 28),
                _accountCard(context, auth),
                SizedBox(height: 20),
                _sectionLabel('Cài đặt'),
                SizedBox(height: 12),
                _linkTile(Icons.settings_outlined, 'Cài đặt chung', () => context.push('/settings')),
                _linkTile(Icons.notifications_outlined, 'Thông báo', () => context.push('/settings')),
                _linkTile(Icons.touch_app_outlined, 'Cảm ứng & rung', () => context.push('/settings/sensory')),
                SizedBox(height: 20),
                _sectionLabel('Dữ liệu'),
                SizedBox(height: 12),
                _linkTile(Icons.shield_outlined, 'Quyền riêng tư', () => context.push('/privacy-center')),
                _linkTile(Icons.bookmark_outline, 'Bộ sưu tập', () => context.push('/saved-cards')),
                _linkTile(Icons.palette_outlined, 'Tuỳ chỉnh vibe', () => context.push('/vibe-settings')),
                _linkTile(Icons.psychology_alt_outlined, 'Hồ sơ cảm xúc', () => context.push('/emotional-profile')),
                SizedBox(height: 32),
                _disclaimer(),
              ])),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            color: const Color(0x18E8DEF8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x18E8DEF8), width: 0.5),
          ),
          child: Icon(Icons.person_rounded, color: DesignColors.lavenderMist, size: 30),
        ),
        SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Cá nhân', style: DesignTypography.heading.copyWith(fontSize: 24)),
          SizedBox(height: 4),
          Text('Hồ sơ & cài đặt', style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
        ])),
      ]),
    );
  }

  Widget _accountCard(BuildContext context, AuthState auth) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0x14E8DEF8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x18E8DEF8), width: 0.5),
      ),
      child: AppConfig.prototypeMode
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(width: 36, height: 36, decoration: BoxDecoration(color: DesignColors.lavenderMist.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: Icon(Icons.person_outline_rounded, color: DesignColors.lavenderMist, size: 18)),
                SizedBox(width: 12),
                Text('Tài khoản', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              ]),
              SizedBox(height: 10),
              Text('Tài khoản sẽ dùng để đồng bộ dữ liệu trong bản sau.', style: TextStyle(fontSize: 13, color: DesignColors.softMuted, height: 1.5)),
              SizedBox(height: 10),
              Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: DesignColors.lavenderMist.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)), child: Text('Bản xem trước', style: TextStyle(fontSize: 10, color: DesignColors.lavenderMist, fontWeight: FontWeight.w500))),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Icon(auth.isAuthenticated ? Icons.lock_outline : Icons.person_outline, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                SizedBox(width: 8),
                Text(auth.isAuthenticated ? 'Đã xác thực' : 'Đăng nhập', style: DesignTypography.caption),
              ]),
              SizedBox(height: 12),
              if (auth.isGuest)
                Column(children: [
                  Text('Đăng nhập để đồng bộ dữ liệu.', style: DesignTypography.bodySmall),
                  SizedBox(height: 12),
                  MysticButton(label: 'Đăng nhập', icon: Icons.login, onPressed: () async {
                    final ok = await auth.login();
                    if (context.mounted && !ok) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Không thể đăng nhập.'), backgroundColor: DesignColors.error));
                    }
                  }),
                ])
              else
                GhostButton(label: 'Đăng xuất', icon: Icons.logout, onPressed: () => auth.logout()),
            ]),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist.withValues(alpha: 0.6), letterSpacing: 0.6)),
    );
  }

  Widget _linkTile(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: _glassBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _glassBorder, width: 0.5),
        ),
        child: Row(children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(color: DesignColors.lavenderMist.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18)),
          SizedBox(width: 12),
          Expanded(child: Text(title, style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige))),
          Icon(Icons.chevron_right_rounded, color: DesignColors.softMuted.withValues(alpha: 0.4), size: 18),
        ]),
      ),
    ));
  }

  Widget _disclaimer() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: _glassBg, borderRadius: BorderRadius.circular(16), border: Border.all(color: _glassBorder, width: 0.5)),
      child: Text('Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.',
        style: TextStyle(fontSize: 11, color: DesignColors.softMuted.withValues(alpha: 0.6), height: 1.5),
        textAlign: TextAlign.center),
    );
  }
}

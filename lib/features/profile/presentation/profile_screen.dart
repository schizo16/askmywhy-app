import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../core/design/design_gradients.dart';
import '../../../shared/components/mystic_components.dart';

/// Profile with auth state — login/logout, local or synced birth data.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthState>();

    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Cá nhân', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Icon(Icons.close, color: DesignColors.mutedBeige, size: 22),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(children: [
            SizedBox(height: DesignSpacing.xl),
            // Avatar orb
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: DesignGradients.primary),
                borderRadius: BorderRadius.circular(DesignRadius.lg),
                boxShadow: DesignShadows.glowLavender,
              ),
              child: Icon(Icons.person, color: DesignColors.ctaText, size: 32),
            ),
            SizedBox(height: DesignSpacing.lg),

            // Auth section
            MysticCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(auth.isAuthenticated ? Icons.lock_outline : Icons.person_outline,
                      color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Text(auth.isAuthenticated ? 'Tài khoản' : 'Đăng nhập',
                    style: DesignTypography.caption),
                ]),
                SizedBox(height: DesignSpacing.md),
                if (auth.isGuest)
                  Column(children: [
                    Text('Đăng nhập để đồng bộ hồ sơ và lưu dữ liệu lên đám mây.',
                      style: DesignTypography.bodySmall),
                    SizedBox(height: DesignSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final ok = await auth.login();
                          if (context.mounted && !ok) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Không thể đăng nhập. Vui lòng thử lại sau.'),
                                backgroundColor: DesignColors.error),
                            );
                          }
                        },
                        icon: Icon(Icons.login, size: 18),
                        label: Text('Đăng nhập'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: DesignColors.lavenderMist,
                          foregroundColor: DesignColors.ctaText,
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
                        ),
                      ),
                    ),
                  ])
                else
                  Column(children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Trạng thái', style: DesignTypography.bodySmall),
                        Text('Đã xác thực', style: DesignTypography.body.copyWith(color: DesignColors.moodPeaceful)),
                      ],
                    ),
                    SizedBox(height: DesignSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => auth.logout(),
                        icon: Icon(Icons.logout, size: 16),
                        label: Text('Đăng xuất'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: DesignColors.moodStressed,
                          side: BorderSide(color: DesignColors.moodStressed),
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
                        ),
                      ),
                    ),
                  ]),
              ]),
            ),

            SizedBox(height: DesignSpacing.lg),

            _linkItem(Icons.settings_outlined, 'Cài đặt', () => context.push('/settings')),
            _linkItem(Icons.shield_outlined, 'Quyền riêng tư', () {}),
            _linkItem(Icons.info_outline, 'Giới thiệu', () {}),

            SizedBox(height: DesignSpacing.xxl),
            Container(
              padding: EdgeInsets.all(DesignSpacing.lg),
              decoration: BoxDecoration(
                color: DesignColors.ctaText.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(DesignRadius.md),
              ),
              child: Text(
                'Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.',
                style: DesignTypography.bodySmall.copyWith(color: DesignColors.softMuted, fontSize: 12, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _linkItem(IconData icon, String title, VoidCallback onTap) {
    return MysticCard(
      onTap: onTap,
      child: Row(children: [
        Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 20),
        SizedBox(width: DesignSpacing.md),
        Expanded(child: Text(title, style: DesignTypography.body)),
        Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
      ]),
    );
  }
}

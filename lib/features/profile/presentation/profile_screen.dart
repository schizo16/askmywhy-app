import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/storage/local_storage.dart';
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
    final storage = context.read<LocalStorage>();
    final auth = context.watch<AuthState>();
    final onboardingData = storage.getJson('onboarding_state');

    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Cá nhân', style: DesignTypography.h3),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: const Icon(Icons.close, color: DesignColors.textMist, size: 22),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSpacing.screen),
          child: Column(children: [
            const SizedBox(height: DesignSpacing.xl),
            // Avatar orb
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: DesignGradients.primary),
                borderRadius: BorderRadius.circular(DesignRadius.lg),
                boxShadow: DesignShadows.glowLavender,
              ),
              child: const Icon(Icons.person, color: DesignColors.midnightInk, size: 32),
            ),
            const SizedBox(height: DesignSpacing.lg),
            Text(
              onboardingData?['nickname'] ?? (auth.isAuthenticated ? 'Đã đăng nhập' : 'Hành trình của bạn'),
              style: DesignTypography.h2, textAlign: TextAlign.center),
            const SizedBox(height: DesignSpacing.sm),
            Text(
              auth.isAuthenticated
                  ? 'Đã đồng bộ hồ sơ'
                  : onboardingData != null
                      ? 'Đã hoàn thành thiết lập'
                      : 'Thông tin cá nhân sẽ xuất hiện ở đây sau khi bạn thiết lập hồ sơ.',
              style: DesignTypography.bodySmall,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: DesignSpacing.xxl),

            // Auth section
            MysticCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(auth.isAuthenticated ? Icons.lock_outline : Icons.person_outline,
                      color: DesignColors.moonLavender.withValues(alpha: 0.7), size: 18),
                  const SizedBox(width: 8),
                  Text(auth.isAuthenticated ? 'Tài khoản' : 'Đăng nhập',
                    style: DesignTypography.caption),
                ]),
                const SizedBox(height: DesignSpacing.md),
                if (auth.isGuest)
                  Column(children: [
                    const Text('Đăng nhập để đồng bộ hồ sơ và lưu dữ liệu lên đám mây.',
                      style: DesignTypography.bodySmall),
                    const SizedBox(height: DesignSpacing.md),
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
                        icon: const Icon(Icons.login, size: 18),
                        label: const Text('Đăng nhập'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: DesignColors.moonLavender,
                          foregroundColor: DesignColors.midnightInk,
                          padding: const EdgeInsets.symmetric(vertical: 14),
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
                        const Text('Trạng thái', style: DesignTypography.bodySmall),
                        Text('Đã xác thực', style: DesignTypography.body.copyWith(color: DesignColors.tenderGreen)),
                      ],
                    ),
                    const SizedBox(height: DesignSpacing.md),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => auth.logout(),
                        icon: const Icon(Icons.logout, size: 16),
                        label: const Text('Đăng xuất'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: DesignColors.dustyRose,
                          side: const BorderSide(color: DesignColors.dustyRose),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
                        ),
                      ),
                    ),
                  ]),
              ]),
            ),

            const SizedBox(height: DesignSpacing.lg),

            // Birth profile
            MysticCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(Icons.cake_outlined, color: DesignColors.moonLavender.withValues(alpha: 0.7), size: 18),
                  const SizedBox(width: 8),
                  const Text('Hồ sơ sinh', style: DesignTypography.caption),
                ]),
                const SizedBox(height: DesignSpacing.lg),
                _infoRow('Tên', onboardingData?['nickname'] ?? '—'),
                _infoRow('Ngày sinh', onboardingData?['birth_date'] ?? '—'),
                _infoRow('Giờ sinh', onboardingData?['birth_time'] ?? '—'),
                _infoRow('Nơi sinh', onboardingData?['birth_place'] ?? '—'),
                _infoRow('Giới tính', onboardingData?['gender'] ?? '—'),
                if (onboardingData == null)
                  Padding(
                    padding: const EdgeInsets.only(top: DesignSpacing.md),
                    child: Text('Bạn có thể thêm thông tin sinh để cá nhân hóa thông điệp hơn.',
                      style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted)),
                  ),
              ]),
            ),

            const SizedBox(height: DesignSpacing.lg),
            _linkItem(Icons.settings_outlined, 'Cài đặt', () => context.push('/settings')),
            _linkItem(Icons.shield_outlined, 'Quyền riêng tư', () {}),
            _linkItem(Icons.info_outline, 'Giới thiệu', () {}),

            const SizedBox(height: DesignSpacing.xxl),
            Container(
              padding: const EdgeInsets.all(DesignSpacing.lg),
              decoration: BoxDecoration(
                color: DesignColors.midnightInk.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(DesignRadius.md),
              ),
              child: Text(
                'Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.',
                style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted, fontSize: 12, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: DesignSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted)),
          Text(value, style: DesignTypography.body.copyWith(fontWeight: FontWeight.w500, color: DesignColors.textMist)),
        ],
      ),
    );
  }

  Widget _linkItem(IconData icon, String title, VoidCallback onTap) {
    return MysticCard(
      onTap: onTap,
      child: Row(children: [
        Icon(icon, color: DesignColors.moonLavender.withValues(alpha: 0.7), size: 20),
        const SizedBox(width: DesignSpacing.md),
        Expanded(child: Text(title, style: DesignTypography.body)),
        const Icon(Icons.chevron_right, color: DesignColors.textMuted, size: 16),
      ]),
    );
  }
}

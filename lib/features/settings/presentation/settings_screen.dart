import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';

/// Main settings screen with Warm Lunar UI — sound, haptic, birth profile, etc.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = context.read<LocalStorage>();
    final onboardingData = storage.getJson('onboarding_state');

    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Cài đặt', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(children: [
            // Birth profile section
            _sectionCard(
              children: [
                Row(children: [
                  Icon(Icons.cake_outlined, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Text('Hồ sơ sinh', style: DesignTypography.caption),
                ]),
                SizedBox(height: DesignSpacing.md),
                _infoRow('Tên', onboardingData?['nickname'] ?? '—'),
                _infoRow('Ngày sinh', onboardingData?['birth_date'] ?? '—'),
                _infoRow('Giờ sinh', onboardingData?['birth_time'] ?? '—'),
                _infoRow('Nơi sinh', onboardingData?['birth_place'] ?? '—'),
                _infoRow('Giới tính', onboardingData?['gender'] ?? '—'),
                if (onboardingData == null)
                  Padding(
                    padding: EdgeInsets.only(top: DesignSpacing.sm),
                    child: Text('Thêm thông tin sinh để cá nhân hóa trải nghiệm.',
                      style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                  ),
                SizedBox(height: DesignSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => context.push('/composite-chart/input', extra: 'settings'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: DesignColors.lavenderMist,
                      side: BorderSide(color: DesignColors.softBorder),
                      padding: EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.sm)),
                    ),
                    child: Text('Chỉnh sửa thông tin sinh',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
            SizedBox(height: DesignSpacing.lg),

            // Sensory settings
            _sectionCard(
              onTap: () => context.push('/settings/sensory'),
              children: [
                Row(children: [
                  Icon(Icons.tune, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Cảm biến & Âm thanh', style: DesignTypography.caption)),
                  Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
                ]),
              ],
            ),
            SizedBox(height: DesignSpacing.md),

            // Notification
            _sectionCard(
              onTap: () {},
              children: [
                Row(children: [
                  Icon(Icons.notifications_outlined, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Thông báo', style: DesignTypography.caption)),
                  Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
                ]),
                SizedBox(height: DesignSpacing.sm),
                Text('Nhắc nhở check-in hàng ngày',
                  style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
              ],
            ),
            SizedBox(height: DesignSpacing.md),

            // Privacy
            _sectionCard(
              onTap: () {},
              children: [
                Row(children: [
                  Icon(Icons.shield_outlined, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Quyền riêng tư', style: DesignTypography.caption)),
                  Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
                ]),
                SizedBox(height: DesignSpacing.sm),
                Text('Dữ liệu và bảo mật',
                  style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
              ],
            ),
            SizedBox(height: DesignSpacing.md),

            // About
            _sectionCard(
              onTap: () {},
              children: [
                Row(children: [
                  Icon(Icons.info_outline, color: DesignColors.lavenderMist.withValues(alpha: 0.7), size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Giới thiệu', style: DesignTypography.caption)),
                  Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 16),
                ]),
                SizedBox(height: DesignSpacing.sm),
                Text('Phiên bản 1.0.0',
                  style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
              ],
            ),

            SizedBox(height: DesignSpacing.xxl),
            // Safety note
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(DesignRadius.md),
              ),
              child: Text(
                'Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. '
                'App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.',
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _sectionCard({
    VoidCallback? onTap,
    required List<Widget> children,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: DesignSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: DesignColors.mutedBeige)),
        ],
      ),
    );
  }
}

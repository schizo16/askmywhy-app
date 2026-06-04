import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';

/// Main settings screen with navigation to sub-settings.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildMenuItem(
            context,
            icon: Icons.tune,
            title: 'Cảm biến & Âm thanh',
            subtitle: 'Âm thanh, rung, giao diện',
            onTap: () => context.push('/settings/sensory'),
          ),
          _buildMenuItem(
            context,
            icon: Icons.person,
            title: 'Hồ sơ',
            subtitle: 'Thông tin cá nhân, lá số',
            onTap: () => context.push('/profile'),
          ),
          _buildMenuItem(
            context,
            icon: Icons.notifications_outlined,
            title: 'Thông báo',
            subtitle: 'Nhắc nhở check-in hàng ngày',
            onTap: () {},
          ),
          _buildMenuItem(
            context,
            icon: Icons.shield_outlined,
            title: 'Quyền riêng tư',
            subtitle: 'Dữ liệu và bảo mật',
            onTap: () {},
          ),
          _buildMenuItem(
            context,
            icon: Icons.info_outline,
            title: 'Giới thiệu',
            subtitle: 'Phiên bản 1.0.0',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Nội dung trong app chỉ mang tính tham khảo và hỗ trợ tự nhìn lại bản thân. App không thay thế tư vấn y tế hoặc trị liệu chuyên nghiệp.',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title, style: AppTypography.body.copyWith(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, style: AppTypography.bodySmall),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        onTap: onTap,
      ),
    );
  }
}

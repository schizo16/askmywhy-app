import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/config/app_config.dart';

/// Settings with local persistence — sound, haptic, theme, notifications.
class SensorySettingsScreen extends StatefulWidget {
  const SensorySettingsScreen({super.key});

  @override
  State<SensorySettingsScreen> createState() => _SensorySettingsScreenState();
}

class _SensorySettingsScreenState extends State<SensorySettingsScreen> {
  bool _soundEnabled = true;
  bool _hapticEnabled = true;
  String _selectedSoundscape = 'rain';
  String _selectedTheme = 'system';
  bool _notificationsEnabled = true;
  bool _loaded = false;

  final _soundscapes = ['rain', 'ocean', 'forest', 'night', 'white_noise', 'soft_bell', 'ambient_pad'];
  final _soundscapeLabels = {
    'rain': 'Mưa', 'ocean': 'Đại dương', 'forest': 'Rừng',
    'night': 'Đêm', 'white_noise': 'Tiếng trắng',
    'soft_bell': 'Chuông nhẹ', 'ambient_pad': 'Âm nền',
  };
  final _themeOptions = ['system', 'light', 'dark'];
  final _themeLabels = {'system': 'Hệ thống', 'light': 'Sáng', 'dark': 'Tối'};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _load();
      _loaded = true;
    }
  }

  void _load() {
    final s = context.read<LocalStorage>();
    setState(() {
      _soundEnabled = s.getBool('setting_sound') ?? true;
      _hapticEnabled = s.getBool('setting_haptic') ?? true;
      _selectedSoundscape = s.getString('setting_soundscape') ?? 'rain';
      _selectedTheme = s.getString('setting_theme') ?? 'system';
      _notificationsEnabled = s.getBool('setting_notifications') ?? true;
    });
  }

  void _setBool(String key, bool value) =>
      context.read<LocalStorage>().setBool(key, value);
  void _setString(String key, String value) =>
      context.read<LocalStorage>().setString(key, value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignColors.midnightInk,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Cảm biến & Âm thanh', style: DesignTypography.h3),
      ),
      body: ListView(
        padding: const EdgeInsets.all(DesignSpacing.screen),
        children: [
          // Sound
          Text('Âm thanh', style: DesignTypography.h3),
          const SizedBox(height: DesignSpacing.md),
          _buildGlassCard([
            SwitchListTile(
              title: const Text('Bật âm thanh', style: DesignTypography.body),
              subtitle: const Text('Âm thanh nền khi tập trung', style: DesignTypography.bodySmall),
              value: _soundEnabled,
              onChanged: (v) => setState(() { _soundEnabled = v; _setBool('setting_sound', v); }),
              activeColor: DesignColors.moonLavender,
            ),
            if (_soundEnabled) ...[
              const Divider(height: 1, color: DesignColors.borderSoft),
              Padding(
                padding: const EdgeInsets.all(DesignSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Âm thanh mặc định', style: DesignTypography.body),
                    const SizedBox(height: DesignSpacing.sm),
                    Wrap(spacing: 8, runSpacing: 8,
                      children: _soundscapes.map((s) {
                        final sel = _selectedSoundscape == s;
                        return ChoiceChip(
                          label: Text(_soundscapeLabels[s] ?? s, style: TextStyle(fontSize: 12, color: sel ? DesignColors.moonLavender : DesignColors.textMist)),
                          selected: sel,
                          onSelected: (v) => setState(() { _selectedSoundscape = s; _setString('setting_soundscape', s); }),
                          selectedColor: DesignColors.moonLavender.withValues(alpha: 0.15),
                          backgroundColor: DesignColors.surfaceGlass,
                          side: BorderSide(color: sel ? DesignColors.moonLavender : DesignColors.borderSoft),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ]),
          const SizedBox(height: DesignSpacing.xl),

          // Haptic
          Text('Rung', style: DesignTypography.h3),
          const SizedBox(height: DesignSpacing.md),
          _buildGlassCard([
            SwitchListTile(
              title: const Text('Bật rung', style: DesignTypography.body),
              subtitle: const Text('Rung nhẹ khi tập thở và hoàn thành', style: DesignTypography.bodySmall),
              value: _hapticEnabled,
              onChanged: (v) => setState(() { _hapticEnabled = v; _setBool('setting_haptic', v); }),
              activeColor: DesignColors.moonLavender,
            ),
          ]),
          const SizedBox(height: DesignSpacing.xl),

          // Theme
          Text('Giao diện', style: DesignTypography.h3),
          const SizedBox(height: DesignSpacing.md),
          _buildGlassCard([
            Padding(
              padding: const EdgeInsets.all(DesignSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Chủ đề', style: DesignTypography.body),
                  const SizedBox(height: DesignSpacing.sm),
                  Wrap(spacing: 8,
                    children: _themeOptions.map((t) {
                      final sel = _selectedTheme == t;
                      return ChoiceChip(
                        label: Text(_themeLabels[t] ?? t, style: TextStyle(color: sel ? DesignColors.moonLavender : DesignColors.textMist)),
                        selected: sel,
                        onSelected: (v) => setState(() { _selectedTheme = t; _setString('setting_theme', t); }),
                        selectedColor: DesignColors.moonLavender.withValues(alpha: 0.15),
                        backgroundColor: DesignColors.surfaceGlass,
                        side: BorderSide(color: sel ? DesignColors.moonLavender : DesignColors.borderSoft),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ]),
          const SizedBox(height: DesignSpacing.xl),

          // Notification
          Text('Thông báo', style: DesignTypography.h3),
          const SizedBox(height: DesignSpacing.md),
          _buildGlassCard([
            SwitchListTile(
              title: const Text('Nhắc nhở hàng ngày', style: DesignTypography.body),
              subtitle: const Text('Nhận thông báo check-in cảm xúc mỗi ngày', style: DesignTypography.bodySmall),
              value: _notificationsEnabled,
              onChanged: (v) => setState(() { _notificationsEnabled = v; _setBool('setting_notifications', v); }),
              activeColor: DesignColors.moonLavender,
            ),
          ]),
          const SizedBox(height: DesignSpacing.xl),

          // Reset onboarding
          Center(
            child: TextButton(
              onPressed: () {
                final s = context.read<LocalStorage>();
                s.setOnboardingComplete(false);
                s.remove('onboarding_state');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Đã reset onboarding. Khởi động lại app để thấy thay đổi.')),
                );
              },
              child: Text('Reset onboarding', style: TextStyle(color: DesignColors.textMuted, fontSize: 12)),
            ),
          ),

          const SizedBox(height: DesignSpacing.xl),

          // Disclaimer
          Container(
            padding: const EdgeInsets.all(DesignSpacing.lg),
            decoration: BoxDecoration(
              color: DesignColors.midnightInk.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(DesignRadius.md),
            ),
            child: Text(
              AppConfig().disclaimer,
              style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted, fontSize: 12, height: 1.5),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: DesignColors.surfaceGlass,
        borderRadius: BorderRadius.circular(DesignRadius.lg),
        border: Border.all(color: DesignColors.borderSoft, width: 0.5),
      ),
      child: Column(children: children),
    );
  }
}

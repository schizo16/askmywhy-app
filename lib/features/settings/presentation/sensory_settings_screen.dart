import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/config/app_config.dart';
import '../../../core/notifications/local_reminder_service.dart';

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
  bool _reminderEnabled = false;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 21, minute: 0);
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
    if (!_loaded) { _load(); _loaded = true; }
  }

  void _load() {
    final s = context.read<LocalStorage>();
    setState(() {
      _soundEnabled = s.getBool('setting_sound') ?? true;
      _hapticEnabled = s.getBool('setting_haptic') ?? true;
      _selectedSoundscape = s.getString('setting_soundscape') ?? 'rain';
      _selectedTheme = s.getString('setting_theme') ?? 'system';
      _reminderEnabled = s.getBool('setting_reminder') ?? false;
      final hour = s.getInt('setting_reminder_hour') ?? 21;
      final minute = s.getInt('setting_reminder_minute') ?? 0;
      _reminderTime = TimeOfDay(hour: hour, minute: minute);
    });
    if (_reminderEnabled) _scheduleReminder();
  }

  void _setBool(String key, bool v) => context.read<LocalStorage>().setBool(key, v);
  void _setInt(String key, int v) => context.read<LocalStorage>().setInt(key, v);
  void _setString(String key, String v) => context.read<LocalStorage>().setString(key, v);

  Future<void> _toggleReminder(bool enabled) async {
    setState(() => _reminderEnabled = enabled);
    _setBool('setting_reminder', enabled);

    if (enabled) {
      await LocalReminderService().requestPermission();
      _scheduleReminder();
    } else {
      await LocalReminderService().cancelAll();
    }
  }

  Future<void> _pickReminderTime() async {
    final picked = await showTimePicker(context: context, initialTime: _reminderTime);
    if (picked == null) return;
    setState(() => _reminderTime = picked);
    _setInt('setting_reminder_hour', picked.hour);
    _setInt('setting_reminder_minute', picked.minute);
    if (_reminderEnabled) _scheduleReminder();
  }

  void _scheduleReminder() {
    LocalReminderService().scheduleDaily(_reminderTime.hour, _reminderTime.minute);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Cảm biến & Âm thanh', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: ListView(
          padding: EdgeInsets.all(DesignSpacing.screen),
          children: [
            // Sound
            _sectionHeader('Âm thanh'),
            SizedBox(height: DesignSpacing.md),
            _sectionCard(
              children: [
                SwitchListTile(
                  title: Text('Bật âm thanh', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: DesignColors.warmIvory)),
                  subtitle: Text('Âm thanh nền khi tập trung', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                  value: _soundEnabled,
                  onChanged: (v) => setState(() { _soundEnabled = v; _setBool('setting_sound', v); }),
                  activeColor: DesignColors.lavenderMist,
                ),
                if (_soundEnabled) ...[
                  Divider(height: 1, color: DesignColors.softBorder, indent: DesignSpacing.lg, endIndent: DesignSpacing.lg),
                  Padding(
                    padding: EdgeInsets.fromLTRB(DesignSpacing.lg, DesignSpacing.sm, DesignSpacing.lg, DesignSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Âm thanh mặc định', style: TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
                        SizedBox(height: DesignSpacing.sm),
                        Wrap(spacing: 8, runSpacing: 8,
                          children: _soundscapes.map((s) {
                            final sel = _selectedSoundscape == s;
                            return ChoiceChip(
                              label: Text(_soundscapeLabels[s] ?? s, style: TextStyle(fontSize: 12, color: sel ? DesignColors.lavenderMist : DesignColors.mutedBeige)),
                              selected: sel,
                              onSelected: (v) => setState(() { _selectedSoundscape = s; _setString('setting_soundscape', s); }),
                              selectedColor: DesignColors.lavenderMist.withValues(alpha: 0.15),
                              backgroundColor: DesignColors.plumTaupe,
                              side: BorderSide(color: sel ? DesignColors.lavenderMist : DesignColors.softBorder),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            SizedBox(height: DesignSpacing.xl),

            // Haptic
            _sectionHeader('Rung'),
            SizedBox(height: DesignSpacing.md),
            _sectionCard(
              children: [
                SwitchListTile(
                  title: Text('Bật rung', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: DesignColors.warmIvory)),
                  subtitle: Text('Rung nhẹ khi tập thở và hoàn thành', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                  value: _hapticEnabled,
                  onChanged: (v) => setState(() { _hapticEnabled = v; _setBool('setting_haptic', v); }),
                  activeColor: DesignColors.lavenderMist,
                ),
              ],
            ),
            SizedBox(height: DesignSpacing.xl),

            // Theme
            _sectionHeader('Giao diện'),
            SizedBox(height: DesignSpacing.md),
            _sectionCard(
              children: [
                Padding(
                  padding: EdgeInsets.all(DesignSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Chủ đề', style: TextStyle(fontSize: 13, color: DesignColors.mutedBeige)),
                      SizedBox(height: DesignSpacing.sm),
                      Wrap(spacing: 8,
                        children: _themeOptions.map((t) {
                          final sel = _selectedTheme == t;
                          return ChoiceChip(
                            label: Text(_themeLabels[t] ?? t, style: TextStyle(color: sel ? DesignColors.lavenderMist : DesignColors.mutedBeige)),
                            selected: sel,
                            onSelected: (v) => setState(() { _selectedTheme = t; _setString('setting_theme', t); }),
                            selectedColor: DesignColors.lavenderMist.withValues(alpha: 0.15),
                            backgroundColor: DesignColors.plumTaupe,
                            side: BorderSide(color: sel ? DesignColors.lavenderMist : DesignColors.softBorder),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: DesignSpacing.xl),

            // Notification
            _sectionHeader('Nhắc nhở'),
            SizedBox(height: DesignSpacing.md),
            _sectionCard(
              children: [
                SwitchListTile(
                  title: Text('Nhắc nhở hàng ngày', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: DesignColors.warmIvory)),
                  subtitle: Text('Thông báo nhẹ nhàng vào buổi tối để check-in cảm xúc', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                  value: _reminderEnabled,
                  onChanged: _toggleReminder,
                  activeColor: DesignColors.lavenderMist,
                ),
                if (_reminderEnabled) ...[
                  Divider(height: 1, color: DesignColors.softBorder, indent: DesignSpacing.lg, endIndent: DesignSpacing.lg),
                  ListTile(
                    title: Text('Giờ nhắc', style: TextStyle(fontSize: 14, color: DesignColors.warmIvory)),
                    subtitle: Text(_reminderTime.format(context), style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
                    trailing: Icon(Icons.access_time, color: DesignColors.softMuted, size: 20),
                    onTap: _pickReminderTime,
                  ),
                ],
              ],
            ),
            SizedBox(height: DesignSpacing.xl),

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
                child: Text('Reset onboarding', style: TextStyle(color: DesignColors.softMuted, fontSize: 12)),
              ),
            ),

            SizedBox(height: DesignSpacing.xl),

            // Disclaimer
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(DesignRadius.md),
              ),
              child: Text(
                AppConfig().disclaimer,
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: DesignSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(title,
      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist, letterSpacing: 0.5));
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(DesignRadius.md),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Column(children: children),
    );
  }
}

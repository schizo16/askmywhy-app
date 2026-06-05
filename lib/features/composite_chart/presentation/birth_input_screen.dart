import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../domain/birth_profile.dart';
import '../data/local_birth_store.dart';

/// Birth profile input for composite chart.
/// If the route extra is 'settings', acts as a save-only editor
/// (no lá số generation after save).
class BirthInputScreen extends StatefulWidget {
  const BirthInputScreen({super.key});

  @override
  State<BirthInputScreen> createState() => _BirthInputScreenState();
}

class _BirthInputScreenState extends State<BirthInputScreen> {
  bool _isSettingsMode = false;
  final _nameCtrl = TextEditingController();
  DateTime? _birthDate;
  TimeOfDay? _birthTime;
  String? _gender;
  final _placeCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _placeCtrl.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isSettingsMode = GoRouterState.of(context).extra == 'settings';
  }

  void _submit() {
    if (_birthDate == null) return;
    final profile = BirthProfile(
      name: _nameCtrl.text.isNotEmpty ? _nameCtrl.text : null,
      birthDate: DateFormat('yyyy-MM-dd').format(_birthDate!),
      birthHour: _birthTime?.hour,
      birthMinute: _birthTime?.minute,
      gender: _gender,
      birthPlace: _placeCtrl.text.isNotEmpty ? _placeCtrl.text : null,
    );
    final storage = context.read<LocalStorage>();
    LocalBirthStore.save(storage, profile);
    if (_isSettingsMode) {
      // Save-only: go back to Settings
      context.safePop();
    } else {
      context.push('/composite-chart/result', extra: profile);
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
          title: Text('Thông tin sinh', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Thông tin càng đầy đủ, góc nhìn càng cá nhân hóa hơn.',
              style: TextStyle(fontSize: 14, color: DesignColors.softMuted)),
            SizedBox(height: DesignSpacing.xl),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [
                  _field(
                    child: TextField(
                      controller: _nameCtrl,
                      style: TextStyle(color: DesignColors.warmIvory, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Tên của bạn',
                        hintStyle: TextStyle(color: DesignColors.softMuted),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                  SizedBox(height: DesignSpacing.md),
                  _field(
                    child: InkWell(
                      onTap: () async {
                        final d = await showDatePicker(
                          context: context, initialDate: DateTime(1990),
                          firstDate: DateTime(1920), lastDate: DateTime.now(),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.dark(
                                  primary: DesignColors.lavenderMist,
                                  onPrimary: DesignColors.deepAubergine,
                                  surface: const Color(0x18FFFFFF),
                                  onSurface: DesignColors.warmIvory,
                                ),
                                dialogTheme: DialogThemeData(backgroundColor: const Color(0x18FFFFFF)),
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (d != null) setState(() => _birthDate = d);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(children: [
                          Text('Ngày sinh *', style: TextStyle(color: DesignColors.softMuted, fontSize: 14)),
                          Spacer(),
                          Text(_birthDate != null ? DateFormat('dd/MM/yyyy').format(_birthDate!) : 'Chọn',
                            style: TextStyle(
                              color: _birthDate != null ? DesignColors.warmIvory : DesignColors.softMuted.withValues(alpha: 0.5),
                              fontSize: 14)),
                        ]),
                      ),
                    ),
                  ),
                  SizedBox(height: DesignSpacing.md),
                  _field(
                    child: InkWell(
                      onTap: () async {
                        final t = await showTimePicker(
                          context: context, initialTime: TimeOfDay(hour: 7, minute: 0),
                          builder: (context, child) {
                            return Theme(
                              data: Theme.of(context).copyWith(
                                colorScheme: ColorScheme.dark(
                                  primary: DesignColors.lavenderMist,
                                  onPrimary: DesignColors.deepAubergine,
                                  surface: const Color(0x18FFFFFF),
                                  onSurface: DesignColors.warmIvory,
                                ),
                                dialogTheme: DialogThemeData(backgroundColor: const Color(0x18FFFFFF)),
                              ),
                              child: child!,
                            );
                          },
                        );
                        if (t != null) setState(() => _birthTime = t);
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        child: Row(children: [
                          Text('Giờ sinh', style: TextStyle(color: DesignColors.softMuted, fontSize: 14)),
                          Spacer(),
                          Text(_birthTime != null
                              ? '${_birthTime!.hour.toString().padLeft(2, '0')}:${_birthTime!.minute.toString().padLeft(2, '0')}'
                              : 'Không bắt buộc',
                            style: TextStyle(
                              color: _birthTime != null ? DesignColors.warmIvory : DesignColors.softMuted.withValues(alpha: 0.5),
                              fontSize: 14)),
                        ]),
                      ),
                    ),
                  ),
                  SizedBox(height: DesignSpacing.md),
                  _field(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _gender,
                        dropdownColor: const Color(0x18FFFFFF),
                        hint: Text('Giới tính', style: TextStyle(color: DesignColors.softMuted.withValues(alpha: 0.5), fontSize: 14)),
                        style: TextStyle(color: DesignColors.warmIvory, fontSize: 14),
                        isExpanded: true,
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        items: ['Nam', 'Nữ'].map((g) => DropdownMenuItem(
                          value: g == 'Nam' ? 'nam' : 'nữ',
                          child: Text(g),
                        )).toList(),
                        onChanged: (v) => setState(() => _gender = v),
                      ),
                    ),
                  ),
                  SizedBox(height: DesignSpacing.md),
                  _field(
                    child: TextField(
                      controller: _placeCtrl,
                      style: TextStyle(color: DesignColors.warmIvory, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Nơi sinh (ví dụ: Hà Nội)',
                        hintStyle: TextStyle(color: DesignColors.softMuted),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _birthDate != null ? _submit : null,
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 16)),
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  backgroundColor: WidgetStateProperty.resolveWith((s) =>
                    s.contains(WidgetState.disabled)
                        ? const Color(0x12FFFFFF)
                        : DesignColors.pearlCTA),
                  foregroundColor: WidgetStateProperty.resolveWith((s) =>
                    s.contains(WidgetState.disabled)
                        ? DesignColors.softMuted
                        : DesignColors.ctaText),
                  elevation: WidgetStatePropertyAll(0),
                ),
                child: Text('Lập lá số tổng hợp',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _field({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x12FFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
      ),
      child: child,
    );
  }
}

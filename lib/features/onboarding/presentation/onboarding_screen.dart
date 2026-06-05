import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/design/design_colors.dart';
import '../../../features/mood_checkin/domain/mood.dart';
import '../data/onboarding_repository.dart';
import '../domain/onboarding_state.dart';
import '../../../shared/components/mystic_components.dart';

// ─── WARM LUNAR PALETTE — unique to Ask My Why ─────────
// Aubergine/plum base + warm ivory + pearl CTA.
// Warm, premium, feminine, slightly lunar — not fantasy, not brown.
class _Warm {
  static const Color bg = Color(0xFF261D2B);       // deepAubergine
  static const Color ivory = Color(0xFFF4EDE7);      // warmIvory
  static const Color muted = Color(0xFFBFAFA8);      // muted beige
  static const Color cream = Color(0xFFEEE1D6);      // pearlCTA
  static const Color textDark = Color(0xFF2B2227);   // near-black
  static const Color line = Color(0xFF5A4651);       // plum border
  static const Color accent = Color(0xFFB9A7D8);     // lavenderMist (subtle)
}

/// Warm editorial onboarding — mocha bg, cream CTA, serif heading, premium rows.
class OnboardingScreen extends StatefulWidget {
  final LocalStorage storage;
  const OnboardingScreen({super.key, required this.storage});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  OnboardingRepository get _repo => OnboardingRepository(widget.storage);

  int _page = 0;
  final List<String> _goals = [];
  MoodType? _recentMood;
  final _nicknameCtrl = TextEditingController();
  DateTime? _birthDate;
  TimeOfDay? _birthTime;
  final _birthPlaceCtrl = TextEditingController();
  String? _gender;
  final List<String> _preferredSupport = [];

  final _goalOptions = ['Giảm stress', 'Ngủ tốt hơn', 'Hiểu cảm xúc bản thân',
    'Cân bằng tình cảm', 'Tập trung học tập/công việc',
    'Có nơi để nhìn lại bản thân', 'Khám phá tarot/tử vi'];
  final _moodOptions = ['Bình thường', 'Hay mệt', 'Dễ lo', 'Căng thẳng',
    'Thiếu động lực', 'Khó ngủ', 'Cảm xúc lên xuống thất thường'];
  MoodType? _moodFromLabel(String label) {
    switch (label) {
      case 'Bình thường': return MoodType.neutral;
      case 'Hay mệt': return MoodType.tired;
      case 'Dễ lo': return MoodType.anxious;
      case 'Căng thẳng': return MoodType.stressed;
      case 'Thiếu động lực': return MoodType.unmotivated;
      case 'Khó ngủ': return MoodType.tired;
      case 'Cảm xúc lên xuống thất thường': return MoodType.anxious;
      default: return null;
    }
  }
  final _supportOptions = ['Thở chậm', 'Nhạc thư giãn', 'Câu hỏi reflection',
    'Tarot/tử vi nhẹ nhàng', 'Gợi ý hành động nhỏ', 'Không chắc, app tự đề xuất'];
  final _genderOptions = ['Nam', 'Nữ', 'Khác'];

  @override void dispose() { _ctrl.dispose(); _nicknameCtrl.dispose(); _birthPlaceCtrl.dispose(); super.dispose(); }

  void _next() {
    if (_page < 4) { _ctrl.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut); }
    else { _finish(); }
  }

  void _finish() async {
    final state = OnboardingState(
      goals: _goals, recentMood: _recentMood,
      nickname: _nicknameCtrl.text.isNotEmpty ? _nicknameCtrl.text : null,
      birthDate: _birthDate != null ? DateFormat('yyyy-MM-dd').format(_birthDate!) : null,
      birthTime: _birthTime != null ? '${_birthTime!.hour.toString().padLeft(2, '0')}:${_birthTime!.minute.toString().padLeft(2, '0')}' : null,
      birthPlace: _birthPlaceCtrl.text.isNotEmpty ? _birthPlaceCtrl.text : null,
      gender: _gender, preferredSupport: _preferredSupport,
    );
    await _repo.saveOnboardingState(state);
    if (mounted) context.go('/home');
  }

  // ─── BUILD ──────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return _WarmScaffold(
      currentPage: _page,
      totalPages: 5,
      onBack: _page > 0 ? () => _ctrl.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut) : null,
      child: PageView(
        controller: _ctrl, onPageChanged: (p) => setState(() => _page = p),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          _buildWelcome(), _buildGoals(), _buildMood(),
          _buildBirth(), _buildSupport(),
        ],
      ),
    );
  }

  // ─── WELCOME ─────────────────────────────────────────
  Widget _buildWelcome() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Spacer(flex: 1),
        // Mini ritual preview card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _Warm.line, width: 0.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _miniStep(number: '1', label: 'Cảm xúc', active: true),
              Container(width: 20, height: 1, color: _Warm.muted.withValues(alpha: 0.2)),
              _miniStep(number: '2', label: 'Bình tâm', active: false),
              Container(width: 20, height: 1, color: _Warm.muted.withValues(alpha: 0.2)),
              _miniStep(number: '3', label: 'Thông điệp', active: false),
            ],
          ),
        ),
        SizedBox(height: 32),
        Text(
          'Chào bạn,',
          style: TextStyle(
            fontFamily: 'serif', fontSize: 30, fontWeight: FontWeight.w600,
            color: _Warm.ivory, height: 1.2,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'cùng nhau tạo một khoảng nhỏ\nđể lắng nghe mình mỗi ngày.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'serif', fontSize: 18, fontWeight: FontWeight.w400,
            color: _Warm.muted, height: 1.4,
          ),
        ),
        SizedBox(height: 14),
        Text(
          'Check-in nhanh mỗi ngày.\nNhận một thông điệp nhẹ để hiểu mình hơn.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: _Warm.muted.withValues(alpha: 0.7), height: 1.5),
        ),
        Spacer(flex: 2),
        _WarmCTA(label: 'Bắt đầu', onTap: _next),
        SizedBox(height: 12),
        Text('Không cần tài khoản',
          style: TextStyle(fontSize: 12, color: _Warm.muted.withValues(alpha: 0.5))),
        SizedBox(height: 24),
      ]),
    );
  }

  // ─── GOALS ───────────────────────────────────────────
  Widget _buildGoals() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: 40),
        Text('Bạn muốn app giúp điều gì nhất?',
          style: TextStyle(fontFamily: 'serif', fontSize: 24, fontWeight: FontWeight.w600, color: _Warm.ivory, height: 1.2)),
        SizedBox(height: 6),
        Text('Chọn vài điều để Ask My Why hiểu bạn hơn.',
          style: TextStyle(fontSize: 15, color: _Warm.muted)),
        SizedBox(height: 24),
        Expanded(
          child: ListView.separated(
            itemCount: _goalOptions.length,
            separatorBuilder: (_, __) => SizedBox(height: 10),
            itemBuilder: (_, i) {
              final g = _goalOptions[i];
              final sel = _goals.contains(g);
              return GestureDetector(
                onTap: () => setState(() { if (sel) { _goals.remove(g); } else { _goals.add(g); } }),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  decoration: BoxDecoration(
                    color: sel ? const Color(0x18FFFFFF) : const Color(0x12FFFFFF),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: sel ? _Warm.ivory.withValues(alpha: 0.15) : _Warm.line.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Row(children: [
                    Expanded(
                      child: Text(g,
                        style: TextStyle(
                          fontSize: 15, color: sel ? _Warm.ivory : _Warm.muted,
                          fontWeight: sel ? FontWeight.w500 : FontWeight.w400)),
                    ),
                    Container(
                      width: 22, height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: sel ? _Warm.cream : Colors.transparent,
                        border: Border.all(color: sel ? _Warm.cream : _Warm.muted.withValues(alpha: 0.3)),
                      ),
                      child: sel
                          ? Icon(Icons.check, size: 14, color: _Warm.textDark)
                          : null,
                    ),
                  ]),
                ),
              );
            },
          ),
        ),
        SafeArea(child: Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: _WarmCTA(label: 'Tiếp tục', onTap: _next),
        )),
      ]),
    );
  }

  // ─── MOOD ────────────────────────────────────────────
  Widget _buildMood() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: 40),
        Text('Gần đây bạn thường cảm thấy thế nào?',
          style: TextStyle(fontFamily: 'serif', fontSize: 24, fontWeight: FontWeight.w600, color: _Warm.ivory, height: 1.2)),
        SizedBox(height: 6),
        Text('Chọn một trạng thái.',
          style: TextStyle(fontSize: 15, color: _Warm.muted)),
        SizedBox(height: 24),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              ..._moodOptions.map((m) {
                final sel = _moodFromLabel(m) == _recentMood;
                return Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _recentMood = sel ? null : _moodFromLabel(m)),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: sel ? const Color(0x18FFFFFF) : const Color(0x12FFFFFF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: sel ? _Warm.ivory.withValues(alpha: 0.15) : _Warm.line.withValues(alpha: 0.5),
                          width: 0.5,
                        ),
                      ),
                      child: Row(children: [
                        Expanded(
                          child: Text(m,
                            style: TextStyle(
                              fontSize: 15, color: sel ? _Warm.ivory : _Warm.muted,
                              fontWeight: sel ? FontWeight.w500 : FontWeight.w400)),
                        ),
                        Container(
                          width: 22, height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: sel ? _Warm.cream : Colors.transparent,
                            border: Border.all(color: sel ? _Warm.cream : _Warm.muted.withValues(alpha: 0.3)),
                          ),
                          child: sel
                              ? Icon(Icons.check, size: 14, color: _Warm.textDark)
                              : null,
                        ),
                      ]),
                    ),
                  ),
                );
              }),
            ]),
          ),
        ),
        SafeArea(child: Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: _WarmCTA(label: 'Tiếp tục', onTap: _next),
        )),
      ]),
    );
  }

  // ─── BIRTH PROFILE ───────────────────────────────────
  Widget _buildBirth() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: 40),
        Text('Thông tin sinh',
          style: TextStyle(fontFamily: 'serif', fontSize: 24, fontWeight: FontWeight.w600, color: _Warm.ivory, height: 1.2)),
        SizedBox(height: 6),
        Text('Giúp cá nhân hóa lá số và thông điệp hằng ngày.',
          style: TextStyle(fontSize: 15, color: _Warm.muted)),
        SizedBox(height: 24),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              _warmField(
                child: TextField(
                  controller: _nicknameCtrl,
                  style: const TextStyle(color: _Warm.ivory, fontSize: 15),
                  decoration: const InputDecoration(
                    hintText: 'Tên gọi của bạn',
                    hintStyle: TextStyle(color: _Warm.muted),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 12),
              _warmField(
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
                              surface: DesignColors.deepAubergine,
                              onSurface: DesignColors.warmIvory,
                            ),
                            dialogTheme: DialogThemeData(backgroundColor: DesignColors.deepAubergine),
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
                      Text('Ngày sinh', style: TextStyle(color: _Warm.muted, fontSize: 14)),
                      Spacer(),
                      Text(_birthDate != null ? DateFormat('dd/MM/yyyy').format(_birthDate!) : 'Chọn',
                        style: TextStyle(color: _birthDate != null ? _Warm.ivory : _Warm.muted.withValues(alpha: 0.5), fontSize: 14)),
                    ]),
                  ),
                ),
              ),
              SizedBox(height: 12),
              _warmField(
                child: InkWell(
                  onTap: () async {
                    final t = await showTimePicker(
                      context: context, initialTime: const TimeOfDay(hour: 7, minute: 0),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: ColorScheme.dark(
                              primary: DesignColors.lavenderMist,
                              onPrimary: DesignColors.deepAubergine,
                              surface: DesignColors.deepAubergine,
                              onSurface: DesignColors.warmIvory,
                            ),
                            dialogTheme: DialogThemeData(backgroundColor: DesignColors.deepAubergine),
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
                      Text('Giờ sinh', style: TextStyle(color: _Warm.muted, fontSize: 14)),
                      Spacer(),
                      Text(_birthTime != null ? '${_birthTime!.hour.toString().padLeft(2, '0')}:${_birthTime!.minute.toString().padLeft(2, '0')}' : 'Không bắt buộc',
                        style: TextStyle(color: _birthTime != null ? _Warm.ivory : _Warm.muted.withValues(alpha: 0.5), fontSize: 14)),
                    ]),
                  ),
                ),
              ),
              SizedBox(height: 12),
              _warmField(
                child: TextField(
                  controller: _birthPlaceCtrl,
                  style: const TextStyle(color: _Warm.ivory, fontSize: 15),
                  decoration: const InputDecoration(
                    hintText: 'Nơi sinh (ví dụ: Hà Nội)',
                    hintStyle: TextStyle(color: _Warm.muted),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  ),
                ),
              ),
              SizedBox(height: 12),
              _warmField(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _gender,
                    dropdownColor: const Color(0x18FFFFFF),
                    hint: Text('Giới tính', style: TextStyle(color: _Warm.muted.withValues(alpha: 0.5), fontSize: 14)),
                    style: const TextStyle(color: _Warm.ivory, fontSize: 14),
                    isExpanded: true,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    items: _genderOptions.map((g) => DropdownMenuItem(
                      value: g == 'Nam' ? 'nam' : g == 'Nữ' ? 'nữ' : 'khác',
                      child: Text(g),
                    )).toList(),
                    onChanged: (v) => setState(() => _gender = v),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text('Bạn có thể bỏ qua và cập nhật sau.',
                style: TextStyle(fontSize: 13, color: _Warm.muted.withValues(alpha: 0.6))),
            ]),
          ),
        ),
        SafeArea(child: Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: Row(children: [
            Expanded(child: _WarmOutline(label: 'Bỏ qua', onTap: _next)),
            SizedBox(width: 12),
            Expanded(child: _WarmCTA(label: 'Lưu', onTap: _next)),
          ]),
        )),
      ]),
    );
  }

  // ─── SUPPORT ─────────────────────────────────────────
  Widget _buildSupport() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(height: 40),
        Text('Khi không ổn, bạn muốn\nđược hỗ trợ thế nào?',
          style: TextStyle(fontFamily: 'serif', fontSize: 24, fontWeight: FontWeight.w600, color: _Warm.ivory, height: 1.2)),
        SizedBox(height: 6),
        Text('Chọn tất cả những gì phù hợp với bạn.',
          style: TextStyle(fontSize: 15, color: _Warm.muted)),
        SizedBox(height: 24),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(spacing: 10, runSpacing: 10,
              children: _supportOptions.map((s) {
                final sel = _preferredSupport.contains(s);
                return GestureDetector(
                  onTap: () => setState(() { if (sel) { _preferredSupport.remove(s); } else { _preferredSupport.add(s); } }),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0x18FFFFFF) : const Color(0x12FFFFFF),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: sel ? _Warm.ivory.withValues(alpha: 0.15) : _Warm.line.withValues(alpha: 0.5),
                        width: 0.5,
                      ),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(s,
                        style: TextStyle(
                          fontSize: 14, color: sel ? _Warm.ivory : _Warm.muted,
                          fontWeight: sel ? FontWeight.w500 : FontWeight.w400)),
                      SizedBox(width: 8),
                      Icon(
                        sel ? Icons.check_circle : Icons.add_circle_outline,
                        size: 18,
                        color: sel ? _Warm.cream : _Warm.muted.withValues(alpha: 0.5),
                      ),
                    ]),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        SafeArea(child: Padding(
          padding: EdgeInsets.only(bottom: 16),
          child: _WarmCTA(label: 'Hoàn tất', onTap: _next),
        )),
      ]),
    );
  }
}

// ─── WARM COMPONENTS ─────────────────────────────────────

Widget _miniStep({required String number, required String label, required bool active}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 28, height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? _Warm.cream : Colors.transparent,
          border: Border.all(
            color: active ? _Warm.cream : _Warm.muted.withValues(alpha: 0.2),
          ),
        ),
        child: Center(
          child: Text(number,
            style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w600,
              color: active ? _Warm.textDark : _Warm.muted.withValues(alpha: 0.3),
            )),
        ),
      ),
      SizedBox(height: 6),
      Text(label,
        style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w400,
          color: active ? _Warm.ivory : _Warm.muted.withValues(alpha: 0.3),
        )),
    ],
  );
}

class _WarmScaffold extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final VoidCallback? onBack;
  final Widget child;
  const _WarmScaffold({required this.currentPage, required this.totalPages, this.onBack, required this.child});

  @override
  Widget build(BuildContext context) {
    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(children: [
            if (currentPage > 0)
              Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: Row(children: [
                  if (onBack != null)
                    GestureDetector(
                      onTap: onBack,
                      child: Icon(Icons.chevron_left, color: _Warm.muted.withValues(alpha: 0.7), size: 28),
                    ),
                  Spacer(),
                  // Page dots
                  Row(mainAxisSize: MainAxisSize.min, children:
                    List.generate(totalPages, (i) => Container(
                      width: 6, height: 6,
                      margin: EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == currentPage ? _Warm.cream : _Warm.muted.withValues(alpha: 0.2),
                      ),
                    )),
                  ),
                  Spacer(),
                  SizedBox(width: 28), // balance back button
                ]),
              ),
            Expanded(child: child),
          ]),
        ),
      ),
    );
  }
}

Widget _WarmCTA({required String label, required VoidCallback onTap}) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 16)),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        backgroundColor: const WidgetStatePropertyAll(_Warm.cream),
        foregroundColor: const WidgetStatePropertyAll(_Warm.textDark),
        elevation: const WidgetStatePropertyAll(0),
        overlayColor: WidgetStatePropertyAll(_Warm.textDark.withValues(alpha: 0.05)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    ),
  );
}

Widget _WarmOutline({required String label, required VoidCallback onTap}) {
  return SizedBox(
    width: double.infinity,
    child: OutlinedButton(
      onPressed: onTap,
      style: ButtonStyle(
        padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 16)),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        side: WidgetStatePropertyAll(BorderSide(color: _Warm.muted.withValues(alpha: 0.3), width: 0.5)),
        foregroundColor: const WidgetStatePropertyAll(_Warm.muted),
        overlayColor: WidgetStatePropertyAll(_Warm.muted.withValues(alpha: 0.05)),
      ),
      child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
    ),
  );
}

Widget _warmField({required Widget child}) {
  return Container(
    decoration: BoxDecoration(
      color: const Color(0x12FFFFFF),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: _Warm.line, width: 0.5),
    ),
    child: child,
  );
}

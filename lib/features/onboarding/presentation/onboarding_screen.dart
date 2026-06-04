import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_gradients.dart';
import '../../../core/storage/local_storage.dart';
import '../../../features/mood_checkin/domain/mood.dart';
import '../data/onboarding_repository.dart';
import '../domain/onboarding_state.dart';

class OnboardingScreen extends StatefulWidget {
  final LocalStorage storage;
  const OnboardingScreen({super.key, required this.storage});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  OnboardingRepository get _repo => OnboardingRepository(widget.storage);

  int _currentPage = 0;
  final List<String> _goals = [];
  MoodType? _recentMood;
  final _nicknameCtrl = TextEditingController();
  DateTime? _birthDate;
  TimeOfDay? _birthTime;
  final _birthPlaceCtrl = TextEditingController();
  String? _gender;
  final List<String> _preferredSupport = [];

  final _goalOptions = [
    'Giảm stress', 'Ngủ tốt hơn', 'Hiểu cảm xúc bản thân',
    'Cân bằng tình cảm', 'Tập trung học tập/công việc',
    'Có nơi để nhìn lại bản thân', 'Khám phá tarot/tử vi',
  ];
  final _moodOptions = [
    'Bình thường', 'Hay mệt', 'Dễ lo', 'Căng thẳng',
    'Thiếu động lực', 'Khó ngủ', 'Cảm xúc lên xuống thất thường',
  ];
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
  final _supportOptions = [
    'Thở chậm', 'Nhạc thư giãn', 'Câu hỏi reflection',
    'Tarot/tử vi nhẹ nhàng', 'Gợi ý hành động nhỏ',
    'Không chắc, app tự đề xuất',
  ];
  final _genderOptions = ['Nam', 'Nữ', 'Khác'];

  @override
  void dispose() {
    _controller.dispose();
    _nicknameCtrl.dispose();
    _birthPlaceCtrl.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 4) {
      _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      _finish();
    }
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

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, end: Alignment.bottomCenter,
          colors: DesignGradients.background,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(children: [
            if (_currentPage > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(DesignSpacing.lg, DesignSpacing.lg, DesignSpacing.lg, DesignSpacing.sm),
                child: Row(children: [
                  GestureDetector(
                    onTap: () => _controller.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut),
                    child: const Icon(Icons.arrow_back_rounded, color: DesignColors.textMuted),
                  ),
                  const SizedBox(width: DesignSpacing.sm),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: (_currentPage + 1) / 5,
                        backgroundColor: DesignColors.borderSoft,
                        valueColor: const AlwaysStoppedAnimation(DesignColors.moonLavender),
                        minHeight: 4,
                      ),
                    ),
                  ),
                ]),
              ),
            Expanded(
              child: PageView(
                controller: _controller, onPageChanged: (p) => setState(() => _currentPage = p),
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildWelcomePage(), _buildGoalPage(), _buildMoodPage(),
                  _buildBirthProfilePage(), _buildSupportPage(),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }

  // ─── STEP 1: WELCOME ──────────────────────────────────
  Widget _buildWelcomePage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xxl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          Text('Ask My Why',
            style: DesignTypography.h1.copyWith(color: DesignColors.moonLavender, fontSize: 36)),
          const SizedBox(height: DesignSpacing.lg),
          Text(
            'Hiểu cảm xúc hôm nay.\nTìm ra "vì sao" của chính mình.',
            textAlign: TextAlign.center,
            style: DesignTypography.bodyLarge.copyWith(color: DesignColors.textMist, height: 1.6)),
          const Spacer(flex: 2),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignColors.moonLavender,
                foregroundColor: DesignColors.midnightInk,
                padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
              ),
              child: Text('Bắt đầu', style: DesignTypography.button),
            ),
          ),
          const SizedBox(height: DesignSpacing.xxl),
        ],
      ),
    );
  }

  // ─── STEP 2: GOALS ─────────────────────────────────────
  Widget _buildGoalPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: DesignSpacing.xxl),
        Text('Bạn muốn app giúp điều gì nhất?', style: DesignTypography.h2),
        const SizedBox(height: DesignSpacing.sm),
        Text('Chọn một hoặc nhiều mục tiêu', style: DesignTypography.bodySmall),
        const SizedBox(height: DesignSpacing.xl),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(spacing: 10, runSpacing: 10, children: _goalOptions.map((g) {
              final sel = _goals.contains(g);
              return ChoiceChip(
                label: Text(g, style: TextStyle(fontSize: 13, color: sel ? DesignColors.moonLavender : DesignColors.textMist)),
                selected: sel,
                onSelected: (v) => setState(() { if (v) { _goals.add(g); } else { _goals.remove(g); } }),
                selectedColor: DesignColors.moonLavender.withValues(alpha: 0.15),
                backgroundColor: DesignColors.surfaceGlass,
                side: BorderSide(color: sel ? DesignColors.moonLavender : DesignColors.borderSoft),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
              );
            }).toList()),
          ),
        ),
        SafeArea(child: Padding(
          padding: const EdgeInsets.only(bottom: DesignSpacing.lg),
          child: SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignColors.moonLavender,
              foregroundColor: DesignColors.midnightInk,
              padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
            ),
            child: const Text('Tiếp theo'),
          )),
        )),
      ]),
    );
  }

  // ─── STEP 3: MOOD ──────────────────────────────────────
  Widget _buildMoodPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: DesignSpacing.xxl),
        Text('Gần đây bạn thường cảm thấy thế nào?', style: DesignTypography.h2),
        const SizedBox(height: DesignSpacing.xl),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(spacing: 10, runSpacing: 10, children: _moodOptions.map((m) {
              final sel = _moodFromLabel(m) == _recentMood;
              return ChoiceChip(
                label: Text(m, style: TextStyle(fontSize: 13, color: sel ? DesignColors.moonLavender : DesignColors.textMist)),
                selected: sel,
                onSelected: (v) => setState(() => _recentMood = v ? _moodFromLabel(m) : null),
                selectedColor: DesignColors.moonLavender.withValues(alpha: 0.15),
                backgroundColor: DesignColors.surfaceGlass,
                side: BorderSide(color: sel ? DesignColors.moonLavender : DesignColors.borderSoft),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
              );
            }).toList()),
          ),
        ),
        SafeArea(child: Padding(
          padding: const EdgeInsets.only(bottom: DesignSpacing.lg),
          child: SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: _nextPage,
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignColors.moonLavender,
              foregroundColor: DesignColors.midnightInk,
              padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
            ),
            child: const Text('Tiếp theo'),
          )),
        )),
      ]),
    );
  }

  // ─── STEP 4: BIRTH PROFILE ────────────────────────────
  Widget _buildBirthProfilePage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: DesignSpacing.xxl),
        Text('Thông tin cá nhân', style: DesignTypography.h2),
        const SizedBox(height: DesignSpacing.sm),
        Text(
          'Nếu muốn, bạn có thể nhập thông tin sinh để app cá nhân hóa lá số và thông điệp hằng ngày.',
          style: DesignTypography.bodySmall),
        const SizedBox(height: DesignSpacing.xl),
        Expanded(
          child: SingleChildScrollView(
            child: Column(children: [
              TextField(
                controller: _nicknameCtrl,
                style: const TextStyle(color: DesignColors.textIvory),
                decoration: const InputDecoration(labelText: 'Nickname', hintText: 'Tên gọi của bạn'),
              ),
              const SizedBox(height: DesignSpacing.lg),
              InkWell(
                onTap: () async {
                  final date = await showDatePicker(context: context, initialDate: DateTime(1990), firstDate: DateTime(1920), lastDate: DateTime.now());
                  if (date != null) setState(() => _birthDate = date);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Ngày sinh'),
                  child: Text(_birthDate != null ? DateFormat('dd/MM/yyyy').format(_birthDate!) : 'Chọn ngày sinh',
                    style: const TextStyle(color: DesignColors.textMist)),
                ),
              ),
              const SizedBox(height: DesignSpacing.lg),
              InkWell(
                onTap: () async {
                  final time = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 7, minute: 0));
                  if (time != null) setState(() => _birthTime = time);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Giờ sinh'),
                  child: Text(_birthTime != null ? '${_birthTime!.hour.toString().padLeft(2, '0')}:${_birthTime!.minute.toString().padLeft(2, '0')}' : 'Chọn giờ sinh (không bắt buộc)',
                    style: const TextStyle(color: DesignColors.textMist)),
                ),
              ),
              const SizedBox(height: DesignSpacing.lg),
              TextField(
                controller: _birthPlaceCtrl,
                style: const TextStyle(color: DesignColors.textIvory),
                decoration: const InputDecoration(labelText: 'Nơi sinh', hintText: 'Ví dụ: Hà Nội'),
              ),
              const SizedBox(height: DesignSpacing.lg),
              DropdownButtonFormField<String>(
                value: _gender,
                dropdownColor: DesignColors.deepPlum,
                style: const TextStyle(color: DesignColors.textIvory),
                decoration: const InputDecoration(labelText: 'Giới tính'),
                items: _genderOptions.map((g) => DropdownMenuItem(
                  value: g == 'Nam' ? 'nam' : g == 'Nữ' ? 'nữ' : 'khác',
                  child: Text(g, style: const TextStyle(color: DesignColors.textIvory)),
                )).toList(),
                onChanged: (v) => setState(() => _gender = v),
              ),
              const SizedBox(height: DesignSpacing.lg),
              Text('Bạn có thể bỏ qua và cập nhật sau.', style: DesignTypography.bodySmall),
            ]),
          ),
        ),
        SafeArea(child: Padding(
          padding: const EdgeInsets.only(bottom: DesignSpacing.lg),
          child: Row(children: [
            Expanded(child: OutlinedButton(
              onPressed: _nextPage,
              style: OutlinedButton.styleFrom(
                foregroundColor: DesignColors.moonLavender,
                side: const BorderSide(color: DesignColors.moonLavender),
                padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
              ),
              child: const Text('Bỏ qua'),
            )),
            const SizedBox(width: DesignSpacing.md),
            Expanded(child: ElevatedButton(
              onPressed: _nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignColors.moonLavender,
                foregroundColor: DesignColors.midnightInk,
                padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
              ),
              child: const Text('Tiếp theo'),
            )),
          ]),
        )),
      ]),
    );
  }

  // ─── STEP 5: SUPPORT ───────────────────────────────────
  Widget _buildSupportPage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.xl),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: DesignSpacing.xxl),
        Text('Khi không ổn, bạn muốn app hỗ trợ theo cách nào?', style: DesignTypography.h2),
        const SizedBox(height: DesignSpacing.xl),
        Expanded(
          child: SingleChildScrollView(
            child: Wrap(spacing: 10, runSpacing: 10, children: _supportOptions.map((s) {
              final sel = _preferredSupport.contains(s);
              return ChoiceChip(
                label: Text(s, style: TextStyle(fontSize: 13, color: sel ? DesignColors.moonLavender : DesignColors.textMist)),
                selected: sel,
                onSelected: (v) => setState(() { if (v) { _preferredSupport.add(s); } else { _preferredSupport.remove(s); } }),
                selectedColor: DesignColors.moonLavender.withValues(alpha: 0.15),
                backgroundColor: DesignColors.surfaceGlass,
                side: BorderSide(color: sel ? DesignColors.moonLavender : DesignColors.borderSoft),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
              );
            }).toList()),
          ),
        ),
        SafeArea(child: Padding(
          padding: const EdgeInsets.only(bottom: DesignSpacing.lg),
          child: SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: _finish,
            style: ElevatedButton.styleFrom(
              backgroundColor: DesignColors.ritualGold,
              foregroundColor: DesignColors.midnightInk,
              padding: const EdgeInsets.symmetric(vertical: DesignSpacing.lg),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.lg)),
            ),
            child: Text('Hoàn thành', style: DesignTypography.button),
          )),
        )),
      ]),
    );
  }
}

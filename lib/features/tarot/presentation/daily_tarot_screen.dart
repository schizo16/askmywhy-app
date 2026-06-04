import 'package:flutter/material.dart';
import 'dart:math';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../core/design/design_gradients.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/network/api_fallback.dart';
import '../../../shared/components/mystic_components.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/domain/mood.dart';
import '../data/tarot_service.dart';
import '../data/tarot_model.dart';

/// Pool of tarot reflections for daily variety.
class _TarotPool {
  static final _cards = [
    _CardData('Mặt Trăng', '18', 'Trực giác, tiềm thức, những điều chưa thấy rõ',
      'Lá Mặt Trăng nhắc bạn rằng có những điều chưa rõ ràng ngay lúc này. Không sao cả — hãy quan sát thay vì vội kết luận.',
      ['Trực giác', 'Tiềm thức', 'Quan sát'],
      'Điều gì hôm nay khiến bạn thấy chưa chắc chắn nhất?',
      'Viết ra một điều bạn biết chắc và một điều bạn cần kiểm chứng.'),
    _CardData('Ngôi Sao', '17', 'Hy vọng, chữa lành, niềm tin',
      'Lá Ngôi Sao mang đến năng lượng nhẹ nhàng — hãy tin vào những điều tốt đẹp đang đến với bạn.',
      ['Hy vọng', 'Chữa lành', 'Niềm tin'],
      'Điều gì đang cho bạn hy vọng ngay lúc này?',
      'Viết ra một điều tốt đẹp bạn mong chờ.'),
    _CardData('The Hermit', '09', 'Chiêm nghiệm, tìm kiếm, nội tâm',
      'Lá Ẩn Sĩ gợi ý rằng có thể bạn đang cần một khoảng lặng cho riêng mình. Hãy lắng nghe những gì sâu bên trong.',
      ['Chiêm nghiệm', 'Nội tâm', 'Tự vấn'],
      'Bạn đang tìm kiếm câu trả lời cho điều gì?',
      'Dành 5 phút yên tĩnh chỉ để lắng nghe chính mình.'),
    _CardData('The Empress', '03', 'Nuôi dưỡng, phong phú, chăm sóc',
      'Lá Nữ Hoàng nhắc bạn hãy chăm sóc bản thân như cách bạn chăm sóc người khác.',
      ['Nuôi dưỡng', 'Yêu thương', 'Phong phú'],
      'Hôm nay bạn có thể làm gì để chăm sóc mình?',
      'Làm một điều nhỏ cho bản thân: uống nước ấm, thở sâu, hoặc nghỉ 5 phút.'),
    _CardData('The High Priestess', '02', 'Trực giác, tâm linh, bí ẩn',
      'Lá Nữ Tư Tế mời bạn kết nối với trực giác sâu thẳm — bạn đã biết câu trả lời từ trong lòng mình.',
      ['Trực giác', 'Bí ẩn', 'Tâm linh'],
      'Nếu lắng nghe tiếng nói bên trong, nó đang nói gì với bạn?',
      'Ngồi yên và đặt tay lên tim. Hít thở và cảm nhận.'),
    _CardData('The Sun', '19', 'Niềm vui, thành công, tích cực',
      'Lá Mặt Trời mang năng lượng tươi sáng — hôm nay là ngày để bạn tỏa sáng và tận hưởng những điều giản đơn.',
      ['Niềm vui', 'Năng lượng', 'Tích cực'],
      'Điều gì đang làm bạn mỉm cười hôm nay?',
      'Chia sẻ niềm vui của bạn với một người bạn yêu quý.'),
  ];

  static _CardData get random => _cards[Random().nextInt(_cards.length)];

  /// Pick card based on latest mood context.
  static _CardData pickForMood(String mood) {
    if (mood == 'stressed' || mood == 'angry') {
      // Cards that acknowledge pressure gently
      final pool = [_cards[0], _cards[3], _cards[4]]; // Moon, Empress, High Priestess
      return pool[Random().nextInt(pool.length)];
    }
    if (mood == 'anxious' || mood == 'unmotivated') {
      final pool = [_cards[1], _cards[2], _cards[4]]; // Star, Hermit, High Priestess
      return pool[Random().nextInt(pool.length)];
    }
    if (mood == 'sad' || mood == 'empty') {
      final pool = [_cards[1], _cards[3], _cards[5]]; // Star, Empress, Sun
      return pool[Random().nextInt(pool.length)];
    }
    return random;
  }
}

class _CardData {
  final String name;
  final String number;
  final String meaning;
  final String message;
  final List<String> keywords;
  final String question;
  final String action;
  const _CardData(this.name, this.number, this.meaning, this.message, this.keywords, this.question, this.action);

  /// Create from real API DailyCardResult.
  factory _CardData.fromApi(DailyCardResult r) {
    final c = r.card;
    return _CardData(
      c.nameVi,
      c.number.toString().padLeft(2, '0'),
      r.meaning.isNotEmpty ? r.meaning : c.upright,
      r.reflectionPrompt ?? 'Hãy dành một chút thời gian để lắng nghe điều lá bài này gợi mở.',
      c.keywords,
      'Điều gì hôm nay khiến bạn suy nghĩ nhiều nhất?',
      'Dành một phút yên tĩnh để cảm nhận.',
    );
  }
}

/// Premium tarot reveal — ritual, poetic, safe.
class DailyTarotScreen extends StatefulWidget {
  const DailyTarotScreen({super.key});

  @override
  State<DailyTarotScreen> createState() => _DailyTarotScreenState();
}

class _DailyTarotScreenState extends State<DailyTarotScreen>
    with SingleTickerProviderStateMixin {
  bool _loading = true;
  bool _revealed = false;
  late _CardData _cardData;

  late AnimationController _glowCtrl;
  late Animation<double> _glowAnim;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
      vsync: this, duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _glowAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _glowCtrl, curve: Curves.easeInOutSine),
    );
    _load();
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    // Read latest mood for context
    String moodContext = '';
    try {
      final storage = context.read<LocalStorage>();
      final latest = await LocalMoodStore.latest(storage);
      if (latest != null) moodContext = latest.mood.name;
    } catch (_) {}

    // Try API first, fall back to local pool
    await apiWithFallback(
      apiCall: () async {
        final service = context.read<TarotService>();
        final apiCard = await service.getDailyCard();
        if (mounted) {
          setState(() { _cardData = _CardData.fromApi(apiCard); _loading = false; });
        }
      },
      fallback: () async {
        _cardData = _TarotPool.pickForMood(moodContext);
        await Future.delayed(const Duration(milliseconds: 400));
        if (mounted) setState(() => _loading = false);
        return;
      },
      logLabel: 'daily-card',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.moonLavender))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(DesignSpacing.screen),
                child: Column(children: [
                  _header(),
                  const SizedBox(height: DesignSpacing.xl),
                  _card(),
                  const SizedBox(height: DesignSpacing.xl),
                  if (_revealed) ..._reading(),
                  const SizedBox(height: DesignSpacing.lg),
                  const SafetyNote(),
                  const SizedBox(height: DesignSpacing.xxl),
                ]),
              ),
      ),
    ));
  }

  Widget _header() {
    return Row(children: [
      GestureDetector(
        onTap: () => context.pop(),
        child: const Icon(Icons.close, color: DesignColors.textMuted, size: 22),
      ),
      const Spacer(),
      Text('Lá bài hôm nay',
        style: DesignTypography.caption),
      const Spacer(),
      const SizedBox(width: 40),
    ]);
  }

  Widget _card() {
    return GestureDetector(
      onTap: () => setState(() => _revealed = true),
      child: AnimatedBuilder(
        animation: _glowAnim,
        builder: (context, child) {
          return Container(
            padding: const EdgeInsets.all(DesignSpacing.xxl),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2E1065), Color(0xFF4C1D95)],
                begin: Alignment.topLeft, end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(DesignRadius.xl),
              border: Border.all(color: DesignColors.borderSoft, width: 1),
              boxShadow: [
                BoxShadow(
                  color: DesignColors.moonLavender.withValues(alpha: _glowAnim.value * 0.12),
                  blurRadius: 40, spreadRadius: 8,
                ),
                BoxShadow(
                  color: DesignColors.ritualGold.withValues(alpha: _glowAnim.value * 0.06),
                  blurRadius: 60, spreadRadius: 4,
                ),
              ],
            ),
            child: Column(children: [
              // Card number
              Text(_cardData.number,
                style: DesignTypography.caption.copyWith(
                  color: DesignColors.ritualGold, fontSize: 13, letterSpacing: 4)),
              const SizedBox(height: DesignSpacing.lg),
              // Name
              Text(_cardData.name,
                style: DesignTypography.h1.copyWith(fontSize: 24, color: Colors.white),
                textAlign: TextAlign.center),
              const SizedBox(height: DesignSpacing.sm),
              // Orientation badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: DesignColors.ritualGold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(DesignRadius.pill),
                  border: Border.all(color: DesignColors.ritualGold.withValues(alpha: 0.25)),
                ),
                child: Text('Xuôi',
                  style: DesignTypography.caption.copyWith(color: DesignColors.ritualGold, fontSize: 10)),
              ),
              const SizedBox(height: DesignSpacing.xl),
              Container(height: 1, color: DesignColors.borderSoft),
              const SizedBox(height: DesignSpacing.xl),
              // Meaning / reveal text
              Text(
                _revealed
                    ? _cardData.meaning
                    : 'Chạm để lật bài',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _revealed ? DesignColors.textIvory : DesignColors.textMuted,
                  fontSize: 15, height: 1.6,
                  fontStyle: _revealed ? FontStyle.normal : FontStyle.italic,
                ),
              ),
              if (_revealed) ...[
                const SizedBox(height: DesignSpacing.lg),
                Wrap(spacing: 8, runSpacing: 6, children: 
                  _cardData.keywords.map((k) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: DesignColors.moonLavender.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(DesignRadius.pill),
                  ),
                  child: Text(k,
                    style: const TextStyle(color: DesignColors.moonLavender, fontSize: 12)),
                )).toList()),
              ],
            ]),
          );
        },
      ),
    );
  }

  List<Widget> _reading() {
    return [
      // Thông điệp — most important, elevated card
      RitualCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.auto_awesome, color: DesignColors.ritualGold, size: 16),
          SizedBox(width: 8),
          Text('Thông điệp', style: DesignTypography.caption),
        ]),
        SizedBox(height: DesignSpacing.md),
        Text(_cardData.message,
          style: DesignTypography.body.copyWith(height: 1.6)),
      ])),
      const SizedBox(height: DesignSpacing.md),

      // Câu hỏi để nhìn lại
      MysticCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.edit_note_rounded, color: DesignColors.dustyRose, size: 16),
            SizedBox(width: 8),
            Text('Câu hỏi để nhìn lại', style: DesignTypography.caption),
          ]),
          SizedBox(height: DesignSpacing.md),
          Text(_cardData.question,
            style: DesignTypography.quote.copyWith(height: 1.5)),
        ]),
      ),
      const SizedBox(height: DesignSpacing.md),

      // Một hành động nhỏ
      MysticCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.spa_rounded, color: DesignColors.tenderGreen, size: 16),
            SizedBox(width: 8),
            Text('Một hành động nhỏ', style: DesignTypography.caption),
          ]),
          SizedBox(height: DesignSpacing.md),
          Text(_cardData.action,
            style: DesignTypography.body),
        ],
      ),
    ),
    ];
  }
}

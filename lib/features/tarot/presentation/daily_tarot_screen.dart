import 'package:flutter/material.dart';
import 'dart:math';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/design/design_shadows.dart';
import '../../../core/design/design_gradients.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../../../core/utils/haptic_service.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../shared/visual_assets.dart';
import '../../share/presentation/share_sheet.dart';
import '../../mood_checkin/data/local_mood_checkin.dart';
import '../../mood_checkin/domain/mood.dart';
import '../data/tarot_service.dart';
import '../data/tarot_model.dart';
import '../data/daily_reading_service.dart';

/// Pool of tarot reflections for daily variety.
class _TarotPool {
  static final _cards = [
    _CardData('Mặt Trăng', '18', 'Trực giác, tiềm thức, những điều chưa thấy rõ',
      'Lá Mặt Trăng nhắc bạn rằng có những điều chưa rõ ràng ngay lúc này. Không sao cả — hãy quan sát thay vì vội kết luận.',
      ['Trực giác', 'Tiềm thức', 'Quan sát'],
      'Điều gì hôm nay khiến bạn thấy chưa chắc chắn nhất?',
      'Viết ra một điều bạn biết chắc và một điều bạn cần kiểm chứng.'),
    _CardData('Ngôi Sao', '17', 'Hy vọng, niềm tin, lạc quan',
      'Lá Ngôi Sao mang đến năng lượng nhẹ nhàng — hãy tin vào những điều tốt đẹp đang đến với bạn.',
      ['Hy vọng', 'Niềm tin', 'Lạc quan'],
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

  static _CardData get random {
    final card = _cards[Random().nextInt(_cards.length)];
    final reversed = Random().nextInt(10) < 3;
    return _CardData(card.name, card.number, card.meaning, card.message, card.keywords, card.question, card.action,
      reversed ? 'reversed' : 'upright');
  }

  /// Pick card based on latest mood context.
  static _CardData pickForMood(String mood) {
    _CardData pick(List<_CardData> pool) {
      final card = pool[Random().nextInt(pool.length)];
      final reversed = Random().nextInt(10) < 3;
      return _CardData(card.name, card.number, card.meaning, card.message, card.keywords, card.question, card.action,
        reversed ? 'reversed' : 'upright');
    }
    if (mood == 'stressed' || mood == 'angry') {
      return pick([_cards[0], _cards[3], _cards[4]]);
    }
    if (mood == 'anxious' || mood == 'unmotivated') {
      return pick([_cards[1], _cards[2], _cards[4]]);
    }
    if (mood == 'sad' || mood == 'empty') {
      return pick([_cards[1], _cards[3], _cards[5]]);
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
  final String orientation; // "upright" or "reversed"

  const _CardData(this.name, this.number, this.meaning, this.message, this.keywords, this.question, this.action, [this.orientation = 'upright']);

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
      r.isReversed ? 'reversed' : 'upright',
    );
  }

  /// Create from backend ServerDailyReading response.
  factory _CardData.fromServer(ServerDailyReading r) => _CardData(
    r.tarotCard.displayName,
    '',
    r.message,
    r.message,
    [if (r.reflectionQuestion != null) r.reflectionQuestion!],
    r.reflectionQuestion ?? 'Hãy dành một chút thời gian để lắng nghe.',
    r.suggestedAction ?? 'Dành một phút yên tĩnh để cảm nhận.',
    r.tarotCard.orientation,
  );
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
    String predictedState = '';
    try {
      final storage = context.read<LocalStorage>();
      final latest = await LocalMoodStore.latest(storage);
      if (latest != null) {
        moodContext = latest.mood.name;
        predictedState = latest.predictedState;
      }
    } catch (_) {}

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // Always try backend first — guest-accessible endpoints
    final api = context.read<ApiClient>();
    await apiWithFallback(
      apiCall: () async {
        final svc = DailyReadingApiService(api);
        // Try GET today first
        final existing = await svc.getTodayReading(date: today);
        if (existing != null) {
          if (mounted) setState(() { _cardData = _CardData.fromServer(existing); _loading = false; });
          return;
        }
        // No reading for today yet — create one with mood context
        final created = await svc.createDailyReading(
          mood: moodContext.isNotEmpty ? moodContext : null,
          predictedState: predictedState.isNotEmpty ? predictedState : null,
          localDate: today,
        );
        if (mounted) setState(() { _cardData = _CardData.fromServer(created); _loading = false; });
      },
      fallback: () async {
        _cardData = _TarotPool.pickForMood(moodContext);
        await Future.delayed(const Duration(milliseconds: 400));
        if (mounted) setState(() => _loading = false);
      },
      logLabel: 'daily-reading',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: _loading
            ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
            : SingleChildScrollView(
                padding: EdgeInsets.all(DesignSpacing.screen),
                child: Column(children: [
                  _header(),
                  SizedBox(height: DesignSpacing.xl),
                  _card(),
                  SizedBox(height: DesignSpacing.xl),
                  if (_revealed) ..._reading(),
                  SizedBox(height: DesignSpacing.lg),
                  const SafetyNote(),
                  SizedBox(height: DesignSpacing.xxl),
                ]),
              ),
      ),
    ));
  }

  Widget _header() {
    return Row(children: [
      GestureDetector(
        onTap: () => context.safePop(),
        child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
      ),
      Spacer(),
      Text('Lá bài hôm nay',
        style: DesignTypography.caption),
      Spacer(),
      if (_revealed)
        GestureDetector(
          onTap: () => ShareSheet.show(
            context: context,
            body: _cardData.message,
            title: '${_cardData.name} — ${_cardData.meaning}',
            subtitle: _cardData.question,
            sourceLabel: 'Lá bài hôm nay',
          ),
          child: Icon(Icons.share_outlined, color: DesignColors.lavenderMist, size: 20),
        )
      else
        SizedBox(width: 40),
    ]);
  }

  Widget _card() {
    return DailyReadingVisualCard(
      cardName: _cardData.name,
      cardNumber: _cardData.number,
      meaning: _cardData.meaning,
      revealed: _revealed,
      orientation: _cardData.orientation,
      onTap: () {
        if (!_revealed) {
          final storage = context.read<LocalStorage>();
          HapticService.medium(storage);
        }
        setState(() => _revealed = true);
      },
    );
  }

  List<Widget> _reading() {
    return [
      // Thông điệp — most important, elevated card
      RitualCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.auto_awesome, color: DesignColors.pearlCTA, size: 16),
          SizedBox(width: 8),
          Text('Thông điệp', style: DesignTypography.caption),
        ]),
        SizedBox(height: DesignSpacing.md),
        Text(_cardData.message,
          style: DesignTypography.body.copyWith(height: 1.6)),
      ])),
      SizedBox(height: DesignSpacing.md),

      // Câu hỏi để nhìn lại
      MysticCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.edit_note_rounded, color: DesignColors.moodStressed, size: 16),
            SizedBox(width: 8),
            Text('Câu hỏi để nhìn lại', style: DesignTypography.caption),
          ]),
          SizedBox(height: DesignSpacing.md),
          Text(_cardData.question,
            style: DesignTypography.quote.copyWith(height: 1.5)),
        ]),
      ),
      SizedBox(height: DesignSpacing.md),

      // Một hành động nhỏ
      MysticCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(Icons.spa_rounded, color: DesignColors.moodPeaceful, size: 16),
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_fallback.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../shared/visual_assets.dart';
import '../../share/presentation/share_sheet.dart';
import '../data/daily_reading_service.dart';
import '../domain/tarot_topic.dart';
import '../domain/topic_reading_usecase.dart';

/// Backend-ready Tarot Topic Reading Screen.
/// Authenticated → try backend API. Guest → local fallback.
class TarotTopicReadingScreen extends StatefulWidget {
  final TarotTopic topic;
  const TarotTopicReadingScreen({super.key, required this.topic});

  @override
  State<TarotTopicReadingScreen> createState() => _TarotTopicReadingScreenState();
}

class _TarotTopicReadingScreenState extends State<TarotTopicReadingScreen> {
  TopicReading? _reading;
  bool _revealed = false;
  bool _loading = true;

  static const _topicReadingTypes = {
    TarotTopic.self_: 'topic_self',
    TarotTopic.love: 'topic_love',
    TarotTopic.career: 'topic_work',
    TarotTopic.needToUnderstand: 'topic_clarity',
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final topic = widget.topic;
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final readingType = _topicReadingTypes[topic] ?? 'daily_tarot';

    // Always try backend first — guest-accessible endpoints
    final api = context.read<ApiClient>();
    await apiWithFallback(
      apiCall: () async {
        final svc = DailyReadingApiService(api);
        // Try GET today first
        final existing = await svc.getTodayReading(
          date: today,
          readingType: readingType,
        );
        if (existing != null) {
          if (mounted) setState(() {
            _reading = _fromServer(existing, topic);
            _revealed = true;
            _loading = false;
          });
          return;
        }
        // No reading yet — create one
        final created = await svc.createDailyReading(
          readingType: readingType,
          localDate: today,
        );
        if (mounted) setState(() {
          _reading = _fromServer(created, topic);
          _revealed = true;
          _loading = false;
        });
      },
      fallback: () async {
        _useLocal();
      },
      logLabel: 'topic-reading',
    );
  }

  void _useLocal() {
    final uc = TopicReadingUseCase();
    if (mounted) setState(() {
      _reading = uc.generate(widget.topic);
      _loading = false;
    });
  }

  /// Convert backend ServerDailyReading to TopicReading for UI.
  TopicReading _fromServer(ServerDailyReading r, TarotTopic topic) {
    return TopicReading(
      topic: topic,
      cardName: r.tarotCard.displayName,
      cardNumber: '',
      orientation: r.tarotCard.orientation,
      message: r.message,
      reflectionQuestion: r.reflectionQuestion ?? 'Hãy dành một chút thời gian để nhìn lại.',
      gentleAction: r.suggestedAction ?? 'Dành một phút yên tĩnh để cảm nhận.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(widget.topic.title, style: DesignTypography.title),
        leading: GestureDetector(
          onTap: () => context.safePop(),
          child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
        ),
        actions: [
          if (_revealed)
            GestureDetector(
              onTap: () => ShareSheet.show(
                context: context,
                body: _reading?.message ?? '',
                title: _reading?.cardName,
                subtitle: _reading?.reflectionQuestion,
                sourceLabel: widget.topic.title,
              ),
              child: Padding(
                padding: EdgeInsets.only(right: DesignSpacing.md),
                child: Icon(Icons.share_outlined, color: DesignColors.lavenderMist, size: 20),
              ),
            ),
        ],
      ),
      body: _loading
          ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
          : _buildBody(),
    ));
  }

  Widget _buildBody() {
    final r = _reading!;
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(children: [
        DailyReadingVisualCard(
          cardName: r.cardName,
          cardNumber: r.cardNumber,
          meaning: r.message,
          revealed: _revealed,
          orientation: r.orientation,
          onTap: () => setState(() => _revealed = true),
        ),
        SizedBox(height: DesignSpacing.xl),

        if (_revealed) ...[
          _section(null, r.message),
          SizedBox(height: DesignSpacing.md),
          _section('Câu hỏi để nhìn lại', r.reflectionQuestion, icon: Icons.edit_note_rounded, color: DesignColors.lavenderMist),
          SizedBox(height: DesignSpacing.md),
          _section('Một hành động nhỏ', r.gentleAction, icon: Icons.spa_outlined, color: DesignColors.moodHappy),
          SizedBox(height: DesignSpacing.md),
          _safetyNote(r.safetyNote),
        ],
      ]),
    );
  }

  Widget _section(String? label, String text, {IconData? icon, Color? color}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: const Color(0x12FFFFFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (label != null && icon != null)
          Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Row(children: [
              Icon(icon, color: color ?? DesignColors.lavenderMist, size: 16),
              SizedBox(width: 8),
              Text(label, style: TextStyle(fontSize: 11, color: color ?? DesignColors.lavenderMist)),
            ]),
          ),
        Text(text, style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.6)),
      ]),
    );
  }

  Widget _safetyNote(String text) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.md),
      decoration: BoxDecoration(
        color: const Color(0x08FFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x08FFFFFF), width: 0.5),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 14),
        SizedBox(width: 8),
        Expanded(
          child: Text(text,
            style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
        ),
      ]),
    );
  }
}

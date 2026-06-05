import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../shared/visual_assets.dart';
import '../domain/tarot_topic.dart';
import '../domain/topic_reading_usecase.dart';

/// Shows the result of a topic tarot reading.
class TarotTopicReadingScreen extends StatefulWidget {
  final TarotTopic topic;
  const TarotTopicReadingScreen({super.key, required this.topic});

  @override
  State<TarotTopicReadingScreen> createState() => _TarotTopicReadingScreenState();
}

class _TarotTopicReadingScreenState extends State<TarotTopicReadingScreen> {
  final _uc = TopicReadingUseCase();
  late TopicReading _reading;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _reading = _uc.generate(widget.topic);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text(widget.topic.title, style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.pop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(children: [
            // Card
            DailyReadingVisualCard(
              cardName: _reading.cardName,
              cardNumber: _reading.cardNumber,
              meaning: _reading.message,
              revealed: _revealed,
              orientation: _reading.orientation,
              onTap: () => setState(() => _revealed = true),
            ),
            SizedBox(height: DesignSpacing.xl),

            if (_revealed) ...[
              // Message
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(DesignSpacing.lg),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: DesignColors.softBorder),
                ),
                child: Text(_reading.message,
                  style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.6)),
              ),
              SizedBox(height: DesignSpacing.md),

              // Reflection question
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(DesignSpacing.lg),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: DesignColors.softBorder),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(Icons.edit_note_rounded, color: DesignColors.lavenderMist, size: 16),
                    SizedBox(width: 8),
                    Text('Câu hỏi để nhìn lại', style: TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
                  ]),
                  SizedBox(height: 8),
                  Text(_reading.reflectionQuestion,
                    style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
                ]),
              ),
              SizedBox(height: DesignSpacing.md),

              // Gentle action
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(DesignSpacing.lg),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: DesignColors.softBorder),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.spa_outlined, color: DesignColors.moodHappy, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Một hành động nhỏ', style: TextStyle(fontSize: 11, color: DesignColors.moodHappy)),
                      SizedBox(height: 4),
                      Text(_reading.gentleAction,
                        style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
                    ]),
                  ),
                ]),
              ),
              SizedBox(height: DesignSpacing.md),

              // Safety note
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(DesignSpacing.md),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 14),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(_reading.safetyNote,
                      style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
                  ),
                ]),
              ),
            ],
          ]),
        ),
      ),
    );
  }
}

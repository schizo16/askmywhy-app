import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../domain/entities.dart';
import '../domain/reflection_usecase.dart';
import '../data/reflection_history_store.dart';

/// Relationship Reflection — gentle quiz for self-reflection.
/// No login, no backend, no diagnosis.
class RelationshipReflectionScreen extends StatefulWidget {
  const RelationshipReflectionScreen({super.key});

  @override
  State<RelationshipReflectionScreen> createState() => _RelationshipReflectionScreenState();
}

class _RelationshipReflectionScreenState extends State<RelationshipReflectionScreen> {
  final _uc = ReflectionUseCase();
  String _state = 'topics';
  RefTopic? _selectedTopic;
  List<RefQuestion> _questions = [];
  int _currentQ = 0;
  final List<RefAnswer> _answers = [];
  RefResult? _result;
  List<HistoryEntry> _recentHistory = [];
  bool _showHistory = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_state == 'topics') _loadHistory();
  }

  void _loadHistory() async {
    final storage = context.read<LocalStorage>();
    final items = await ReflectionHistoryStore.latest(storage);
    if (mounted) setState(() => _recentHistory = items);
  }

  void _selectTopic(RefTopic topic) {
    setState(() {
      _selectedTopic = topic;
      _questions = _uc.getQuestions(topic);
      _currentQ = 0;
      _answers.clear();
      _result = null;
      _state = 'quiz';
    });
  }

  void _answer(String choiceId, String tag) {
    _answers.add(RefAnswer(
      questionId: _questions[_currentQ].id,
      choiceId: choiceId,
      tag: tag,
    ));
    if (_currentQ < _questions.length - 1) {
      setState(() => _currentQ++);
    } else {
      _result = _uc.generateResult(_answers);
      _saveResult();
      setState(() => _state = 'result');
    }
  }

  void _saveResult() async {
    if (_result == null || _selectedTopic == null) return;
    final storage = context.read<LocalStorage>();
    await ReflectionHistoryStore.save(storage, _selectedTopic!, _result!);
  }

  void _reset() {
    setState(() {
      _state = 'topics';
      _selectedTopic = null;
      _questions = [];
      _currentQ = 0;
      _answers.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Thấu hiểu kết nối', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: _state == 'topics'
            ? _buildTopics()
            : _state == 'quiz'
                ? _buildQuiz()
                : _buildResult(),
      ),
    );
  }

  // ─── TOPICS ─────────────────────────────────────────────
  Widget _buildTopics() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Một vài câu hỏi nhỏ để nhìn lại cách bạn yêu, kỳ vọng và giao tiếp.',
          style: TextStyle(fontSize: 15, color: DesignColors.softMuted, height: 1.5)),
        SizedBox(height: DesignSpacing.xxl),
        Text('CHỦ ĐỀ', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: DesignColors.softMuted, letterSpacing: 1)),
        SizedBox(height: DesignSpacing.md),
        ..._uc.topics.map((t) => Padding(
          padding: EdgeInsets.only(bottom: DesignSpacing.md),
          child: GestureDetector(
            onTap: () => _selectTopic(t),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              decoration: BoxDecoration(
                color: const Color(0x12FFFFFF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
              ),
              child: Row(children: [
                Icon(Icons.spa_outlined, color: DesignColors.lavenderMist, size: 20),
                SizedBox(width: DesignSpacing.md),
                Expanded(
                  child: Text(t.title,
                    style: TextStyle(fontSize: 15, color: DesignColors.warmIvory, fontWeight: FontWeight.w500)),
                ),
                Icon(Icons.chevron_right, color: DesignColors.softMuted, size: 20),
              ]),
            ),
          ),
        )),

        // Recent history section
        if (_recentHistory.isNotEmpty) ...[
          SizedBox(height: DesignSpacing.xxl),
          Text('KẾT QUẢ GẦN ĐÂY', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: DesignColors.softMuted, letterSpacing: 1)),
          SizedBox(height: DesignSpacing.md),
          ..._recentHistory.map((e) => Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.sm),
            child: GestureDetector(
              onTap: () => setState(() {
                _result = e.toResult();
                _state = 'result';
              }),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(DesignSpacing.lg),
                decoration: BoxDecoration(
                  color: const Color(0x12FFFFFF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(e.topic, style: TextStyle(fontSize: 11, color: DesignColors.lavenderMist)),
                    Spacer(),
                    Text('${e.createdAt.day}/${e.createdAt.month}',
                      style: TextStyle(fontSize: 10, color: DesignColors.softMuted)),
                  ]),
                  SizedBox(height: 4),
                  Text(e.tendencyTitle,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
                ]),
              ),
            ),
          )),
        ] else ...[
          SizedBox(height: DesignSpacing.xxl),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(DesignSpacing.lg),
            decoration: BoxDecoration(
              color: const Color(0x08FFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text('Khi bạn hoàn thành một bài phản tư, kết quả sẽ xuất hiện ở đây.',
              style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
          ),
        ],
      ]),
    );
  }

  // ─── QUIZ ───────────────────────────────────────────────
  Widget _buildQuiz() {
    final q = _questions[_currentQ];
    final progress = (_currentQ + 1) / _questions.length;

    return Padding(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Progress
        Row(children: [
          Container(
            width: 6, height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: DesignColors.pearlCTA,
            ),
          ),
          SizedBox(width: 8),
          Text('${_currentQ + 1} / ${_questions.length}',
            style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
        ]),
        SizedBox(height: DesignSpacing.sm),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: const Color(0x08FFFFFF),
            valueColor: AlwaysStoppedAnimation(DesignColors.pearlCTA),
            minHeight: 3,
          ),
        ),
        SizedBox(height: DesignSpacing.xxl),

        // Question
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.xl),
          decoration: BoxDecoration(
            color: const Color(0x14E8DEF8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x1CE8DEF8), width: 0.5),
          ),
          child: Text(q.text,
            style: TextStyle(fontSize: 16, color: DesignColors.warmIvory, height: 1.5)),
        ),
        SizedBox(height: DesignSpacing.xl),

        // Choices
        ...q.choices.map((c) => Padding(
          padding: EdgeInsets.only(bottom: DesignSpacing.sm),
          child: GestureDetector(
            onTap: () => _answer(c.id, c.tag),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: const Color(0x12FFFFFF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
              ),
              child: Text(c.text,
                style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige)),
            ),
          ),
        )),
      ]),
    );
  }

  // ─── RESULT ──────────────────────────────────────────────
  Widget _buildResult() {
    final r = _result!;
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Tendency
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.xl),
          decoration: BoxDecoration(
            color: const Color(0x14E8DEF8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x1CE8DEF8), width: 0.5),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(r.tendencyTitle,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: DesignSpacing.sm),
            Text(r.tendencyDesc,
              style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.6)),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        // Emotional need
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.favorite_outline, color: DesignColors.lavenderMist, size: 18),
            SizedBox(height: DesignSpacing.sm),
            Text(r.emotionalNeed,
              style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        // Suggestion
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.auto_awesome, color: DesignColors.pearlCTA, size: 16),
            SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Gợi ý', style: TextStyle(fontSize: 11, color: DesignColors.pearlCTA)),
                SizedBox(height: 4),
                Text(r.communicationSuggestion,
                  style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
              ]),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        // Reflection question
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.edit_note_rounded, color: DesignColors.lavenderMist, size: 18),
            SizedBox(height: DesignSpacing.sm),
            Text(r.reflectionQuestion,
              style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
          ]),
        ),
        SizedBox(height: DesignSpacing.md),

        // Gentle action
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: const Color(0x12FFFFFF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x0CFFFFFF), width: 0.5),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.spa_outlined, color: DesignColors.moodHappy, size: 16),
            SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Một hành động nhỏ', style: TextStyle(fontSize: 11, color: DesignColors.moodHappy)),
                SizedBox(height: 4),
                Text(r.gentleAction,
                  style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5)),
              ]),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xl),

        // Safety note
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.md),
          decoration: BoxDecoration(
            color: const Color(0x08FFFFFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 14),
            SizedBox(width: 8),
            Expanded(
              child: Text(r.safetyNote,
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xl),

        // Actions
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _reset,
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 15)),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              backgroundColor: WidgetStatePropertyAll(DesignColors.pearlCTA),
              foregroundColor: WidgetStatePropertyAll(DesignColors.ctaText),
              elevation: WidgetStatePropertyAll(0),
              overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.05)),
            ),
            child: Text('Làm lại', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ),
        SizedBox(height: DesignSpacing.md),
        Center(
          child: TextButton(
            onPressed: () => context.safePop(),
            child: Text('Quay lại', style: TextStyle(color: DesignColors.softMuted, fontSize: 13)),
          ),
        ),
      ]),
    );
  }
}

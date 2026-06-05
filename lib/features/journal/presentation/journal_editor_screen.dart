import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/utils/navigation_utils.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../core/design/design_radius.dart';
import '../../../core/design/design_typography.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/utils/haptic_service.dart';
import '../domain/journal_entry.dart';
import '../data/journal_prompts.dart';
import '../data/local_journal_store.dart';

class JournalEditorScreen extends StatefulWidget {
  final JournalSource? source;
  const JournalEditorScreen({super.key, this.source});

  @override
  State<JournalEditorScreen> createState() => _JournalEditorScreenState();
}

class _JournalEditorScreenState extends State<JournalEditorScreen> {
  final _bodyCtrl = TextEditingController();
  final _tagCtrl = TextEditingController();
  final _bodyFocus = FocusNode();
  final _tagFocus = FocusNode();
  String? _selectedPrompt;
  List<String> _tags = [];
  bool _saving = false;
  bool _bodyFocused = false;
  bool _tagFocused = false;

  @override
  void initState() {
    super.initState();
    _bodyFocus.addListener(() => setState(() => _bodyFocused = _bodyFocus.hasFocus));
    _tagFocus.addListener(() => setState(() => _tagFocused = _tagFocus.hasFocus));
  }

  @override
  void dispose() {
    _bodyCtrl.dispose();
    _tagCtrl.dispose();
    _bodyFocus.dispose();
    _tagFocus.dispose();
    super.dispose();
  }

  void _selectPrompt(String? p) {
    setState(() => _selectedPrompt = p);
  }

  void _addTag() {
    final t = _tagCtrl.text.trim();
    if (t.isEmpty || _tags.contains(t)) return;
    setState(() { _tags.add(t); _tagCtrl.clear(); });
  }

  void _removeTag(String t) {
    setState(() => _tags.remove(t));
  }

  Future<void> _save() async {
    if (_bodyCtrl.text.trim().isEmpty) return;
    setState(() => _saving = true);

    final now = DateTime.now();
    final entry = JournalEntry(
      id: now.millisecondsSinceEpoch.toString(),
      body: _bodyCtrl.text.trim(),
      source: widget.source,
      prompt: _selectedPrompt,
      tags: List.from(_tags),
      createdAt: now,
      updatedAt: now,
    );

    final storage = context.read<LocalStorage>();
    await LocalJournalStore.save(storage, entry);
    await HapticService.medium(storage);
    if (mounted) context.pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final hasBody = _bodyCtrl.text.trim().isNotEmpty;
    final sourceName = widget.source?.name ?? 'free_write';
    final prompts = JournalPrompts.allFor(sourceName);

    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Bài viết mới', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
          actions: [
            GestureDetector(
              onTap: (hasBody && !_saving) ? _save : null,
              child: Padding(
                padding: EdgeInsets.only(right: DesignSpacing.md),
                child: _saving
                    ? SizedBox(
                        width: 20, height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
                    : Text('Lưu lại',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: hasBody ? DesignColors.lavenderMist : DesignColors.softMuted,
                        )),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Gợi ý', style: DesignTypography.bodySmall),
            SizedBox(height: DesignSpacing.sm),
            Wrap(spacing: 6, runSpacing: 6,
              children: prompts.map((text) {
                final sel = _selectedPrompt == text;
                return GestureDetector(
                  onTap: () => _selectPrompt(sel ? null : text),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? DesignColors.lavenderMist.withValues(alpha: 0.12) : DesignColors.plumTaupe,
                      borderRadius: BorderRadius.circular(DesignRadius.md),
                      border: Border.all(
                        color: sel ? DesignColors.lavenderMist.withValues(alpha: 0.4) : DesignColors.softBorder,
                      ),
                    ),
                    child: Text(text,
                      style: TextStyle(fontSize: 12, color: sel ? DesignColors.lavenderMist : DesignColors.mutedBeige)),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: DesignSpacing.lg),

            if (_selectedPrompt != null) ...[
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md, vertical: DesignSpacing.sm),
                decoration: BoxDecoration(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(DesignRadius.sm),
                  border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.15)),
                ),
                child: Row(children: [
                  Icon(Icons.auto_awesome, color: DesignColors.lavenderMist, size: 12),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(_selectedPrompt!,
                      style: TextStyle(fontSize: 12, color: DesignColors.lavenderMist, fontStyle: FontStyle.italic)),
                  ),
                ]),
              ),
              SizedBox(height: DesignSpacing.md),
            ],

            // ─── Writing card ───
            Text('Viết một chút thôi', style: DesignTypography.bodySmall),
            SizedBox(height: DesignSpacing.sm),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.lg + 2),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(DesignRadius.md),
                border: Border.all(
                  color: _bodyFocused
                      ? DesignColors.lavenderMist.withValues(alpha: 0.3)
                      : DesignColors.softBorder.withValues(alpha: 0.5),
                ),
              ),
              child: TextField(
                controller: _bodyCtrl,
                focusNode: _bodyFocus,
                maxLines: 12,
                minLines: 5,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Một câu cũng được. Viết điều đang ở lại trong lòng…',
                  hintStyle: TextStyle(
                    color: DesignColors.softMuted.withValues(alpha: 0.35),
                    fontSize: 14,
                    height: 1.6,
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isCollapsed: true,
                ),
                style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.7),
                cursorColor: DesignColors.lavenderMist,
              ),
            ),

            SizedBox(height: DesignSpacing.lg),

            // ─── Tags ───
            Text('Nhãn', style: DesignTypography.bodySmall),
            SizedBox(height: DesignSpacing.sm),
            Row(children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md),
                  decoration: BoxDecoration(
                    color: DesignColors.plumTaupe,
                    borderRadius: BorderRadius.circular(DesignRadius.pill),
                    border: Border.all(
                      color: _tagFocused
                          ? DesignColors.lavenderMist.withValues(alpha: 0.25)
                          : DesignColors.softBorder.withValues(alpha: 0.4),
                    ),
                  ),
                  child: TextField(
                    controller: _tagCtrl,
                    focusNode: _tagFocus,
                    decoration: InputDecoration(
                      hintText: 'Thêm nhãn…',
                      hintStyle: TextStyle(
                        color: DesignColors.softMuted.withValues(alpha: 0.35),
                        fontSize: 13,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                      isCollapsed: true,
                    ),
                    style: TextStyle(fontSize: 13, color: DesignColors.mutedBeige),
                    cursorColor: DesignColors.lavenderMist,
                    onSubmitted: (_) => _addTag(),
                  ),
                ),
              ),
              SizedBox(width: DesignSpacing.sm),
              GestureDetector(
                onTap: _addTag,
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(DesignRadius.pill),
                    border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.2)),
                  ),
                  child: Icon(Icons.add, color: DesignColors.lavenderMist, size: 18),
                ),
              ),
            ]),
            if (_tags.isNotEmpty) ...[
              SizedBox(height: DesignSpacing.sm),
              Wrap(spacing: 6, runSpacing: 6,
                children: _tags.map((t) => Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: DesignColors.lavenderMist.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(DesignRadius.pill),
                    border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.15)),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(t, style: TextStyle(fontSize: 12, color: DesignColors.lavenderMist)),
                    SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => _removeTag(t),
                      child: Icon(Icons.close, size: 14, color: DesignColors.lavenderMist.withValues(alpha: 0.5)),
                    ),
                  ]),
                )).toList(),
              ),
            ],
            SizedBox(height: DesignSpacing.xl),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(DesignRadius.sm),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.shield_outlined, color: DesignColors.softMuted, size: 12),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Nếu cảm xúc trở nên quá nặng, hãy tìm sự hỗ trợ từ người bạn tin tưởng hoặc chuyên gia phù hợp.',
                    style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
                ),
              ]),
            ),
            SizedBox(height: DesignSpacing.xxl),
          ]),
        ),
      ),
    );
  }
}

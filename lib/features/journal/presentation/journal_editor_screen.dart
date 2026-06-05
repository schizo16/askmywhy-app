import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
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
  String? _selectedPrompt;
  List<String> _tags = [];
  bool _saving = false;

  @override
  void dispose() {
    _bodyCtrl.dispose();
    _tagCtrl.dispose();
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
            onTap: () => context.pop(),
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
            Text('Gợi ý', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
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

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(DesignSpacing.md),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(DesignRadius.md),
                border: Border.all(color: DesignColors.softBorder),
              ),
              child: TextField(
                controller: _bodyCtrl,
                maxLines: 8,
                minLines: 4,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Viết vài dòng...',
                  hintStyle: TextStyle(color: DesignColors.softMuted.withValues(alpha: 0.4), fontSize: 14),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isCollapsed: true,
                ),
                style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.7),
                cursorColor: DesignColors.lavenderMist,
              ),
            ),

            SizedBox(height: DesignSpacing.lg),

            Text('Nhãn', style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
            SizedBox(height: DesignSpacing.sm),
            Row(children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: DesignSpacing.md),
                  decoration: BoxDecoration(
                    color: DesignColors.plumTaupe,
                    borderRadius: BorderRadius.circular(DesignRadius.sm),
                    border: Border.all(color: DesignColors.softBorder),
                  ),
                  child: TextField(
                    controller: _tagCtrl,
                    decoration: InputDecoration(
                      hintText: 'Thêm nhãn...',
                      hintStyle: TextStyle(color: DesignColors.softMuted.withValues(alpha: 0.4), fontSize: 13),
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
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(DesignRadius.sm),
                  ),
                  child: Icon(Icons.add, color: DesignColors.lavenderMist, size: 18),
                ),
              ),
            ]),
            if (_tags.isNotEmpty) ...[
              SizedBox(height: DesignSpacing.sm),
              Wrap(spacing: 4, runSpacing: 4,
                children: _tags.map((t) => Chip(
                  label: Text(t, style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
                  deleteIcon: Icon(Icons.close, size: 14, color: DesignColors.softMuted),
                  onDeleted: () => _removeTag(t),
                  backgroundColor: DesignColors.plumTaupe,
                  side: BorderSide(color: DesignColors.softBorder),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(DesignRadius.pill)),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  visualDensity: VisualDensity.compact,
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

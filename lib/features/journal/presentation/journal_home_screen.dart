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
import '../domain/journal_entry.dart';
import '../data/local_journal_store.dart';

/// Journal home — lists recent entries.
class JournalHomeScreen extends StatefulWidget {
  const JournalHomeScreen({super.key});

  @override
  State<JournalHomeScreen> createState() => _JournalHomeScreenState();
}

class _JournalHomeScreenState extends State<JournalHomeScreen> {
  List<JournalEntry> _entries = [];
  bool _loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) _load();
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final entries = await LocalJournalStore.loadAll(storage);
    if (mounted) setState(() { _entries = entries; _loading = false; });
  }

  Future<void> _deleteEntry(JournalEntry entry) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: DesignColors.plumTaupe,
        title: Text('Xóa bài viết?', style: TextStyle(color: DesignColors.warmIvory)),
        content: Text('Bài viết này sẽ không thể khôi phục.',
          style: TextStyle(color: DesignColors.softMuted)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Hủy', style: TextStyle(color: DesignColors.lavenderMist)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Xóa', style: TextStyle(color: DesignColors.moodStressed)),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    final storage = context.read<LocalStorage>();
    await LocalJournalStore.delete(storage, entry.id);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Nhật ký phản tư', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
          actions: [
            GestureDetector(
              onTap: () => context.push('/journal/new').then((_) => _load()),
              child: Padding(
                padding: EdgeInsets.only(right: DesignSpacing.md),
                child: Icon(Icons.add_rounded, color: DesignColors.lavenderMist, size: 24),
              ),
            ),
          ],
        ),
        body: _loading
            ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
            : _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
          'Một nơi nhỏ để ghi lại điều bạn vừa nhận ra.',
          style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5),
        ),
        SizedBox(height: DesignSpacing.xl),

        if (_entries.isEmpty)
          _emptyState()
        else
          ..._entries.map((e) => Padding(
            padding: EdgeInsets.only(bottom: DesignSpacing.md),
            child: _entryCard(e),
          )),

        SizedBox(height: DesignSpacing.xl),
        _safetyNote(),
        SizedBox(height: DesignSpacing.xxl),
      ]),
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: EdgeInsets.only(top: DesignSpacing.xxl * 2),
      child: Center(
        child: Column(children: [
          Icon(Icons.edit_note_rounded, color: DesignColors.lavenderMist.withValues(alpha: 0.25), size: 40),
          SizedBox(height: DesignSpacing.lg),
          Text(
            'Khi bạn viết một vài dòng sau check-in hoặc một thông điệp, chúng sẽ xuất hiện ở đây.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.6)),
          SizedBox(height: DesignSpacing.xl),
          // New entry button
          GestureDetector(
            onTap: () => context.push('/journal/new').then((_) => _load()),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: DesignColors.lavenderMist.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(DesignRadius.pill),
                border: Border.all(color: DesignColors.lavenderMist.withValues(alpha: 0.3)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.add_rounded, color: DesignColors.lavenderMist, size: 16),
                SizedBox(width: 8),
                Text('Viết vài dòng',
                  style: TextStyle(fontSize: 14, color: DesignColors.lavenderMist)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _entryCard(JournalEntry entry) {
    final dateStr = DateFormat('dd/MM HH:mm').format(entry.createdAt);
    return GestureDetector(
      onTap: () => context.push('/journal/${entry.id}').then((_) => _load()),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.md),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Top row: source badge + date
          Row(children: [
            if (entry.source != null)
              Container(
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: DesignColors.lavenderMist.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(DesignRadius.sm),
                ),
                child: Text(entry.source!.displayName,
                  style: TextStyle(fontSize: 10, color: DesignColors.lavenderMist)),
              ),
            Expanded(child: SizedBox.shrink()),
            Text(dateStr, style: TextStyle(fontSize: 10, color: DesignColors.softMuted)),
          ]),
          SizedBox(height: DesignSpacing.sm),
          // Body
          Text(
            entry.body,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.5),
          ),
          // Tags
          if (entry.tags.isNotEmpty) ...[
            SizedBox(height: DesignSpacing.sm),
            Wrap(spacing: 4, runSpacing: 2,
              children: entry.tags.map((t) => Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: DesignColors.plumTaupe,
                  borderRadius: BorderRadius.circular(DesignRadius.pill),
                  border: Border.all(color: DesignColors.softBorder),
                ),
                child: Text(t, style: TextStyle(fontSize: 10, color: DesignColors.softMuted)),
              )).toList(),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _safetyNote() {
    return Container(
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
            'Đây là không gian ghi lại suy nghĩ cá nhân, không thay thế tư vấn tâm lý hoặc trị liệu chuyên nghiệp.',
            style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
        ),
      ]),
    );
  }
}

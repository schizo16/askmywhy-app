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
import '../../share/presentation/share_sheet.dart';
import '../domain/journal_entry.dart';
import '../data/local_journal_store.dart';

/// Displays a single journal entry.
class JournalDetailScreen extends StatefulWidget {
  final String entryId;

  const JournalDetailScreen({super.key, required this.entryId});

  @override
  State<JournalDetailScreen> createState() => _JournalDetailScreenState();
}

class _JournalDetailScreenState extends State<JournalDetailScreen> {
  JournalEntry? _entry;
  bool _loading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loading) _load();
  }

  Future<void> _load() async {
    final storage = context.read<LocalStorage>();
    final entry = await LocalJournalStore.getById(storage, widget.entryId);
    if (mounted) setState(() { _entry = entry; _loading = false; });
  }

  Future<void> _delete() async {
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
    await LocalJournalStore.delete(storage, widget.entryId);
    if (mounted) context.safePop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Nhật ký', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
          actions: [
            GestureDetector(
              onTap: () {
                final e = _entry;
                if (e == null) return;
                ShareSheet.show(
                  context: context,
                  body: e.body,
                  title: e.title,
                  sourceLabel: e.source?.displayName,
                );
              },
              child: Padding(
                padding: EdgeInsets.only(right: DesignSpacing.sm),
                child: Icon(Icons.share_outlined, color: DesignColors.lavenderMist, size: 20),
              ),
            ),
            GestureDetector(
              onTap: _delete,
              child: Padding(
                padding: EdgeInsets.only(right: DesignSpacing.md),
                child: Icon(Icons.delete_outline, color: DesignColors.softMuted, size: 20),
              ),
            ),
          ],
        ),
        body: _loading
            ? Center(child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.lavenderMist))
            : _entry == null
                ? Center(child: Text('Không tìm thấy bài viết.', style: TextStyle(color: DesignColors.softMuted)))
                : _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    final e = _entry!;
    final dateStr = DateFormat('dd/MM/yyyy HH:mm').format(e.createdAt);

    return SingleChildScrollView(
      padding: EdgeInsets.all(DesignSpacing.screen),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Date + source
        Row(children: [
          Text(dateStr, style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
          if (e.source != null) ...[
            SizedBox(width: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: DesignColors.lavenderMist.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(DesignRadius.sm),
              ),
              child: Text(e.source!.displayName,
                style: TextStyle(fontSize: 10, color: DesignColors.lavenderMist)),
            ),
          ],
        ]),
        SizedBox(height: DesignSpacing.lg),

        // Prompt
        if (e.prompt != null) ...[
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
                child: Text(e.prompt!,
                  style: TextStyle(fontSize: 12, color: DesignColors.lavenderMist, fontStyle: FontStyle.italic, height: 1.4)),
              ),
            ]),
          ),
          SizedBox(height: DesignSpacing.md),
        ],

        // Body
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(DesignSpacing.lg),
          decoration: BoxDecoration(
            color: DesignColors.plumTaupe,
            borderRadius: BorderRadius.circular(DesignRadius.md),
            border: Border.all(color: DesignColors.softBorder),
          ),
          child: Text(e.body,
            style: TextStyle(fontSize: 14, color: DesignColors.mutedBeige, height: 1.8)),
        ),

        // Tags
        if (e.tags.isNotEmpty) ...[
          SizedBox(height: DesignSpacing.md),
          Wrap(spacing: 4, runSpacing: 4,
            children: e.tags.map((t) => Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: DesignColors.plumTaupe,
                borderRadius: BorderRadius.circular(DesignRadius.pill),
                border: Border.all(color: DesignColors.softBorder),
              ),
              child: Text(t, style: TextStyle(fontSize: 11, color: DesignColors.softMuted)),
            )).toList(),
          ),
        ],

        SizedBox(height: DesignSpacing.xl),

        // Safety note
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
                'Đây là không gian ghi lại suy nghĩ cá nhân, không thay thế tư vấn tâm lý hoặc trị liệu chuyên nghiệp.',
                style: TextStyle(fontSize: 11, color: DesignColors.softMuted, height: 1.4)),
            ),
          ]),
        ),
        SizedBox(height: DesignSpacing.xxl),
      ]),
    );
  }
}

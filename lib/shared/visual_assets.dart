import 'package:flutter/material.dart';
import '../core/design/design_colors.dart';
import '../core/design/design_radius.dart';
import '../core/design/design_spacing.dart';
import '../core/design/design_typography.dart';
import '../core/design/design_motion.dart';

// ═══════════════════════════════════════════════════════════
// VISUAL ASSETS — Warm Lunar Editorial
// Reusable components for premium editorial feel.
// No icons, no circles, no generic Material placeholders.
// ═══════════════════════════════════════════════════════════

/// 1. Editorial hero card for Today screen.
/// Shows a composed ritual preview with step indicators.
class WarmLunarHeroCard extends StatelessWidget {
  final VoidCallback onStartCheckin;

  const WarmLunarHeroCard({super.key, required this.onStartCheckin});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.xl),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DesignColors.softBorder),
        boxShadow: [
          BoxShadow(color: DesignColors.deepAubergine.withValues(alpha: 0.3), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Label
        Text('HÀNH TRÌNH HÔM NAY',
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: DesignColors.softMuted, letterSpacing: 1.5)),
        SizedBox(height: DesignSpacing.lg),
        // 3-step ritual
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          _step(num: '1', label: 'Cảm xúc', active: true),
          Container(width: 20, height: 1, color: DesignColors.softMuted.withValues(alpha: 0.3)),
          _step(num: '2', label: 'Bình tâm', active: false),
          Container(width: 20, height: 1, color: DesignColors.softMuted.withValues(alpha: 0.3)),
          _step(num: '3', label: 'Thông điệp', active: false),
        ]),
        SizedBox(height: DesignSpacing.lg),
        // CTA
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onStartCheckin,
            style: ButtonStyle(
              padding: WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 12)),
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
              backgroundColor: WidgetStatePropertyAll(DesignColors.pearlCTA),
              foregroundColor: WidgetStatePropertyAll(DesignColors.ctaText),
              elevation: WidgetStatePropertyAll(0),
              overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.05)),
            ),
            child: Text('Check-in cảm xúc',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ),
      ]),
    );
  }

  Widget _step({required String num, required String label, required bool active}) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? DesignColors.pearlCTA : Colors.transparent,
          border: Border.all(color: active ? DesignColors.pearlCTA : DesignColors.softMuted.withValues(alpha: 0.2)),
        ),
        child: Center(
          child: Text(num,
            style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w600,
              color: active ? DesignColors.ctaText : DesignColors.softMuted.withValues(alpha: 0.3))),
        ),
      ),
      SizedBox(height: 6),
      Text(label,
        style: TextStyle(
          fontSize: 11, fontWeight: FontWeight.w400,
          color: active ? DesignColors.warmIvory : DesignColors.softMuted.withValues(alpha: 0.3))),
    ]);
  }
}

/// 2. Ritual preview card (compact version for inline use)
class RitualPreviewCard extends StatelessWidget {
  final String subtitle;
  const RitualPreviewCard({super.key, this.subtitle = 'Check-in cảm xúc để bắt đầu'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        _dot(active: true),
        Container(width: 16, height: 1, color: DesignColors.softMuted.withValues(alpha: 0.3)),
        _dot(active: false),
        Container(width: 16, height: 1, color: DesignColors.softMuted.withValues(alpha: 0.3)),
        _dot(active: false),
      ]),
    );
  }

  Widget _dot({required bool active}) {
    return Container(
      width: 24, height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? DesignColors.pearlCTA : Colors.transparent,
        border: Border.all(color: active ? DesignColors.pearlCTA : DesignColors.softMuted.withValues(alpha: 0.2)),
      ),
      child: Center(
        child: Icon(
          active ? Icons.spa_outlined : Icons.circle,
          size: active ? 12 : 6,
          color: active ? DesignColors.ctaText : DesignColors.softMuted.withValues(alpha: 0.2),
        ),
      ),
    );
  }
}

/// 3. Editorial quote card — for tarot / daily reflection.
class EditorialQuoteCard extends StatelessWidget {
  final String text;
  final String? attribution;
  const EditorialQuoteCard({super.key, required this.text, this.attribution});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.xl),
      decoration: BoxDecoration(
        color: DesignColors.warmSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.format_quote, color: DesignColors.lavenderMist.withValues(alpha: 0.2), size: 28),
        SizedBox(height: DesignSpacing.sm),
          Text(text,
            style: DesignTypography.quote.copyWith(fontSize: 16, color: DesignColors.warmIvory, height: 1.6)),
        if (attribution != null) ...[
          SizedBox(height: DesignSpacing.md),
          Text(attribution!, style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
        ],
      ]),
    );
  }
}

/// 4. Simple line-art mood mark — abstract visual for moods.
class LineArtMoodMark extends StatelessWidget {
  final double size;
  final Color color;
  final String? label;
  const LineArtMoodMark({super.key, this.size = 48, required this.color, this.label});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.08),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Center(
          child: Container(
            width: size * 0.4, height: size * 0.4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.4),
            ),
          ),
        ),
      ),
      if (label != null) ...[
        SizedBox(height: 6),
        Text(label!, style: TextStyle(fontSize: 10, color: DesignColors.softMuted)),
      ],
    ]);
  }
}

/// 5. Daily reading visual card — for tarot screen.
class DailyReadingVisualCard extends StatefulWidget {
  final String cardName;
  final String cardNumber;
  final String meaning;
  final bool revealed;
  final VoidCallback onTap;
  final String? orientation; // "upright" or "reversed"

  const DailyReadingVisualCard({
    super.key,
    required this.cardName,
    required this.cardNumber,
    required this.meaning,
    required this.revealed,
    required this.onTap,
    this.orientation,
  });

  @override
  State<DailyReadingVisualCard> createState() => _DailyReadingVisualCardState();
}

class _DailyReadingVisualCardState extends State<DailyReadingVisualCard> {
  late bool _prevRevealed;

  @override
  void initState() {
    super.initState();
    _prevRevealed = widget.revealed;
  }

  @override
  void didUpdateWidget(DailyReadingVisualCard old) {
    super.didUpdateWidget(old);
    _prevRevealed = old.revealed;
  }

  @override
  Widget build(BuildContext context) {
    final justRevealed = widget.revealed && !_prevRevealed;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.xxl),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [DesignColors.plumTaupe, DesignColors.warmSurface],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: DesignColors.softBorder, width: 1),
        ),
        child: Column(children: [
          Text(widget.cardNumber,
            style: TextStyle(
              fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 4,
              color: DesignColors.pearlCTA)),
          SizedBox(height: DesignSpacing.lg),
          Text(widget.cardName,
            style: DesignTypography.hero.copyWith(fontSize: 22, color: DesignColors.warmIvory),
            textAlign: TextAlign.center),
          SizedBox(height: DesignSpacing.sm),
          if (widget.orientation != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: DesignColors.pearlCTA.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: DesignColors.pearlCTA.withValues(alpha: 0.2)),
              ),
              child: Text(
                widget.orientation == 'reversed' ? 'Ngược' : 'Xuôi',
                style: TextStyle(fontSize: 10, color: DesignColors.pearlCTA)),
            ),
          SizedBox(height: widget.orientation != null ? DesignSpacing.lg : DesignSpacing.sm),
          Container(height: 1, color: DesignColors.softBorder),
          SizedBox(height: DesignSpacing.lg),
          AnimatedOpacity(
            opacity: widget.revealed ? 1.0 : 0.0,
            duration: Duration(milliseconds: DesignMotion.ritual),
            curve: Curves.easeOut,
            child: AnimatedScale(
              scale: widget.revealed ? 1.0 : 0.92,
              duration: Duration(milliseconds: DesignMotion.ritual),
              curve: Curves.easeOut,
              child: Text(
                widget.revealed ? widget.meaning : 'Chạm để lật bài',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.revealed ? DesignColors.warmIvory : DesignColors.softMuted,
                  fontSize: 15, height: 1.6,
                  fontStyle: widget.revealed ? FontStyle.normal : FontStyle.italic,
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

/// 6. Empty state preview card — for calendar / insight.
class EmptyStatePreviewCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> previewItems;

  const EmptyStatePreviewCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.previewItems = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.plumTaupe,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: DesignColors.softBorder),
      ),
      child: Column(children: [
        Icon(icon, size: 40, color: DesignColors.softMuted.withValues(alpha: 0.4)),
        SizedBox(height: DesignSpacing.md),
        Text(title,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
        SizedBox(height: DesignSpacing.sm),
        Text(subtitle,
          style: TextStyle(fontSize: 14, color: DesignColors.softMuted), textAlign: TextAlign.center),
        if (previewItems.isNotEmpty) ...[
          SizedBox(height: DesignSpacing.lg),
          ...previewItems.map((item) => Padding(
            padding: EdgeInsets.only(bottom: 6),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.check_circle_outline, size: 14, color: DesignColors.softMuted.withValues(alpha: 0.5)),
              SizedBox(width: 8),
              Text(item, style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
            ]),
          )),
        ],
      ]),
    );
  }
}

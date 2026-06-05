import 'package:flutter/material.dart';
import '../../core/design/design_colors.dart';
import '../../core/design/design_gradients.dart';
import '../../core/design/design_radius.dart';
import '../../core/design/design_shadows.dart';
import '../../core/design/design_spacing.dart';
import '../../core/design/design_typography.dart';

// ═══════════════════════════════════════════════════════════════
// PREMIUM COMPONENT LIBRARY — Mystic Calm
// ═══════════════════════════════════════════════════════════════

/// App background with gradient.
class MysticBackground extends StatelessWidget {
  final Widget child;
  const MysticBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: DesignGradients.background,
        ),
      ),
      child: child,
    );
  }
}

/// iOS glass card — frosted translucent surface with subtle border.
class MysticCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final bool glow;
  final VoidCallback? onTap;

  const MysticCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 20,
    this.glow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: glow
            ? const Color(0x14E8DEF8)
            : const Color(0x0CFFFFFF),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: glow
              ? const Color(0x1CE8DEF8)
              : const Color(0x0CFFFFFF),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: child,
    );
    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}

/// Elevated variant — more opacity, for important content.
class RitualCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const RitualCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? EdgeInsets.all(DesignSpacing.xl),
      decoration: DesignGradients.elevatedGlass(radius: DesignRadius.lg),
      child: child,
    );
    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}

/// Primary button — iOS-style glass CTA.
class MysticButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final double? width;

  const MysticButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.isLoading = false,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 16, horizontal: 28),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          elevation: const WidgetStatePropertyAll(0),
          backgroundColor: WidgetStateProperty.resolveWith((s) {
            if (s.contains(WidgetState.disabled)) return DesignColors.pearlCTA.withValues(alpha: 0.2);
            if (s.contains(WidgetState.pressed)) return DesignColors.pearlCTA.withValues(alpha: 0.7);
            return DesignColors.pearlCTA.withValues(alpha: 0.9);
          }),
          foregroundColor: const WidgetStatePropertyAll(DesignColors.ctaText),
          overlayColor: WidgetStatePropertyAll(DesignColors.ctaText.withValues(alpha: 0.05)),
          shadowColor: WidgetStatePropertyAll(DesignColors.pearlCTA.withValues(alpha: 0.08)),
        ),
        child: isLoading
            ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: DesignColors.ctaText))
            : Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (icon != null) ...[Icon(icon, size: 18), SizedBox(width: 8)],
                Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.2)),
              ]),
      ),
    );
  }
}

/// Ghost button — iOS-style subtle outline, never competes with MysticButton.
class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  const GhostButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 14, horizontal: 24)),
          shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          side: WidgetStateProperty.resolveWith((s) => BorderSide(color: s.contains(WidgetState.disabled) ? DesignColors.lavenderMist.withValues(alpha: 0.08) : DesignColors.lavenderMist.withValues(alpha: 0.3), width: 0.5)),
          foregroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.disabled) ? DesignColors.lavenderMist.withValues(alpha: 0.25) : DesignColors.lavenderMist.withValues(alpha: 0.85)),
          backgroundColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.pressed) ? DesignColors.lavenderMist.withValues(alpha: 0.06) : Colors.transparent),
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          elevation: const WidgetStatePropertyAll(0),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (icon != null) ...[Icon(icon, size: 16), SizedBox(width: 8)],
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, letterSpacing: 0.2)),
        ]),
      ),
    );
  }
}

// ─── FLOATING MYSTIC NAV ────────────────────────────────────

class FloatingMysticNav extends StatelessWidget {
  final int activeIndex;
  final List<NavItem> items;

  const FloatingMysticNav({
    super.key,
    required this.activeIndex,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 12),
      decoration: BoxDecoration(
        color: const Color(0x18E8DEF8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0x10FFFFFF), width: 0.5),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final item = items[i];
              final active = i == activeIndex;
              return GestureDetector(
                onTap: item.onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: active ? DesignColors.lavenderMist.withValues(alpha: 0.12) : Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Icon(item.icon, size: 20, color: active ? DesignColors.lavenderMist : DesignColors.softMuted.withValues(alpha: 0.6)),
                    SizedBox(height: 2),
                    Text(item.label, style: TextStyle(fontSize: 10, fontWeight: active ? FontWeight.w600 : FontWeight.w400, color: active ? DesignColors.lavenderMist : DesignColors.softMuted.withValues(alpha: 0.6))),
                  ]),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class NavItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const NavItem({required this.icon, required this.label, required this.onTap});
}

// ─── MOOD AURA ORB ──────────────────────────────────────────

class MoodAuraOrb extends StatelessWidget {
  final Color color;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  const MoodAuraOrb({
    super.key,
    required this.color,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        width: selected ? 72 : 60,
        height: selected ? 72 : 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              color.withValues(alpha: selected ? 0.8 : 0.3),
              color.withValues(alpha: selected ? 0.2 : 0.05),
              Colors.transparent,
            ],
          ),
          boxShadow: selected ? DesignShadows.orb(color) : null,
          border: selected
              ? Border.all(color: color.withValues(alpha: 0.5), width: 1.5)
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: selected ? color : DesignColors.softMuted,
              fontSize: selected ? 16 : 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── RITUAL STEPS ──────────────────────────────────────────

class RitualSteps extends StatelessWidget {
  final List<RitualStepData> steps;
  const RitualSteps({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (i) {
        final s = steps[i];
        return Padding(
          padding: EdgeInsets.only(bottom: i < steps.length - 1 ? DesignSpacing.md : 0),
          child: _step(s),
        );
      }),
    );
  }

  Widget _step(RitualStepData s) {
    return MysticCard(
      glow: !s.done,
      child: Row(
        children: [
          // Step indicator
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: s.done
                  ? LinearGradient(colors: [DesignColors.pearlCTA, Color(0xFFD4A55A)])
                  : LinearGradient(colors: DesignGradients.primary),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              boxShadow: s.done ? DesignShadows.glowGold : DesignShadows.glowLavender,
            ),
            child: Center(
              child: s.done
                  ? Icon(Icons.check_rounded, color: DesignColors.ctaText, size: 20)
                  : Text(s.number, style: DesignTypography.stepNumber),
            ),
          ),
          SizedBox(width: DesignSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.title, style: DesignTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: DesignColors.warmIvory,
                )),
                SizedBox(height: 2),
                Text(s.subtitle, style: DesignTypography.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: s.onTap,
            style: TextButton.styleFrom(
              foregroundColor: s.done ? DesignColors.pearlCTA : DesignColors.lavenderMist,
              backgroundColor: (s.done ? DesignColors.pearlCTA : DesignColors.lavenderMist)
                  .withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(DesignRadius.sm),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: DesignSpacing.lg,
                vertical: DesignSpacing.sm,
              ),
            ),
            child: Text(
              s.action,
              style: DesignTypography.caption.copyWith(
                color: s.done ? DesignColors.pearlCTA : DesignColors.lavenderMist,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RitualStepData {
  final String number;
  final String title;
  final String subtitle;
  final String action;
  final bool done;
  final VoidCallback onTap;

  const RitualStepData({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.action,
    required this.done,
    required this.onTap,
  });
}

// ─── SAFETY NOTE ──────────────────────────────────────────

class SafetyNote extends StatelessWidget {
  final String? text;
  const SafetyNote({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0x0CFFFFFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x08FFFFFF), width: 0.5),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.shield_outlined, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 14),
        SizedBox(width: 10),
        Expanded(child: Text(text ?? 'Đây là một lời mời suy ngẫm, không phải lời tiên tri.', style: TextStyle(fontSize: 12, color: DesignColors.softMuted.withValues(alpha: 0.7), height: 1.5))),
      ]),
    );
  }
}

// ─── PREMIUM EMPTY STATE ─────────────────────────────────

class PremiumEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const PremiumEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
    this.icon = Icons.spa_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(DesignSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: DesignColors.softMuted.withValues(alpha: 0.5)),
            SizedBox(height: DesignSpacing.lg),
            Text(title,
              style: DesignTypography.body.copyWith(color: DesignColors.softMuted),
              textAlign: TextAlign.center),
            SizedBox(height: DesignSpacing.sm),
            Text(subtitle,
              style: DesignTypography.bodySmall.copyWith(color: DesignColors.softMuted.withValues(alpha: 0.7)),
              textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

// ─── REASON TAG CHIP ──────────────────────────────────────

class ReasonTagChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const ReasonTagChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: DesignSpacing.lg,
          vertical: DesignSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? DesignColors.lavenderMist.withValues(alpha: 0.12)
              : DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.pill),
          border: Border.all(
            color: selected
                ? DesignColors.lavenderMist.withValues(alpha: 0.3)
                : DesignColors.softBorder,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: selected ? DesignColors.lavenderMist : DesignColors.mutedBeige,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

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
      decoration: const BoxDecoration(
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

/// Glass card with optional glow.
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
    this.radius = DesignRadius.lg,
    this.glow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: padding ?? EdgeInsets.all(DesignSpacing.lg),
      decoration: glow
          ? DesignGradients.elevatedGlass(radius: radius)
          : DesignGradients.glass(radius: radius),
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
      padding: padding ?? const EdgeInsets.all(DesignSpacing.xl),
      decoration: DesignGradients.elevatedGlass(radius: DesignRadius.lg),
      child: child,
    );
    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}

/// Primary button — warm gold for ritual actions.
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
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignColors.ritualGold,
          foregroundColor: DesignColors.midnightInk,
          disabledBackgroundColor: DesignColors.ritualGold.withValues(alpha: 0.4),
          disabledForegroundColor: DesignColors.midnightInk.withValues(alpha: 0.4),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignRadius.lg),
          ),
          elevation: 0,
          shadowColor: DesignColors.ritualGold.withValues(alpha: 0.2),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20, height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2, color: DesignColors.midnightInk))
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 18),
                    const SizedBox(width: 8),
                  ],
                  Text(label, style: DesignTypography.button),
                ],
              ),
      ),
    );
  }
}

/// Ghost button — subtle lavender border.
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
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignColors.moonLavender,
          side: BorderSide(color: DesignColors.moonLavender.withValues(alpha: 0.3)),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignRadius.lg),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[Icon(icon, size: 16), const SizedBox(width: 8)],
            Text(label, style: DesignTypography.button),
          ],
        ),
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
      margin: const EdgeInsets.fromLTRB(DesignSpacing.lg, 0, DesignSpacing.lg, DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.surfaceRaised,
        borderRadius: BorderRadius.circular(DesignRadius.xl),
        border: Border.all(color: DesignColors.borderSoft),
        boxShadow: DesignShadows.raised,
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: DesignSpacing.sm, vertical: DesignSpacing.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final item = items[i];
              final active = i == activeIndex;
              return GestureDetector(
                onTap: item.onTap,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: DesignSpacing.md,
                    vertical: DesignSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: active ? DesignColors.moonLavender.withValues(alpha: 0.12) : Colors.transparent,
                    borderRadius: BorderRadius.circular(DesignRadius.md),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        size: 20,
                        color: active ? DesignColors.moonLavender : DesignColors.textMuted,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                          color: active ? DesignColors.moonLavender : DesignColors.textMuted,
                        ),
                      ),
                    ],
                  ),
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
              color: selected ? color : DesignColors.textMuted,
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
                  ? const LinearGradient(colors: [DesignColors.ritualGold, Color(0xFFD4A55A)])
                  : const LinearGradient(colors: DesignGradients.primary),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              boxShadow: s.done ? DesignShadows.glowGold : DesignShadows.glowLavender,
            ),
            child: Center(
              child: s.done
                  ? const Icon(Icons.check_rounded, color: DesignColors.midnightInk, size: 20)
                  : Text(s.number, style: DesignTypography.stepNumber),
            ),
          ),
          const SizedBox(width: DesignSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.title, style: DesignTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: DesignColors.textIvory,
                )),
                const SizedBox(height: 2),
                Text(s.subtitle, style: DesignTypography.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: s.onTap,
            style: TextButton.styleFrom(
              foregroundColor: s.done ? DesignColors.ritualGold : DesignColors.moonLavender,
              backgroundColor: (s.done ? DesignColors.ritualGold : DesignColors.moonLavender)
                  .withValues(alpha: 0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(DesignRadius.sm),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: DesignSpacing.lg,
                vertical: DesignSpacing.sm,
              ),
            ),
            child: Text(
              s.action,
              style: DesignTypography.caption.copyWith(
                color: s.done ? DesignColors.ritualGold : DesignColors.moonLavender,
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
  const SafetyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSpacing.lg),
      decoration: BoxDecoration(
        color: DesignColors.midnightInk.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(DesignRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.shield_outlined, color: DesignColors.textMuted, size: 14),
          const SizedBox(width: DesignSpacing.sm),
          Expanded(
            child: Text(
              'Đây là một lời mời suy ngẫm, không phải lời tiên tri. '
              'Những điều bạn đọc được chỉ có giá trị khi nó giúp bạn nhìn rõ hơn về chính mình.',
              style: DesignTypography.bodySmall.copyWith(
                color: DesignColors.textMuted,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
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
        padding: const EdgeInsets.all(DesignSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: DesignColors.textMuted.withValues(alpha: 0.5)),
            const SizedBox(height: DesignSpacing.lg),
            Text(title,
              style: DesignTypography.body.copyWith(color: DesignColors.textMuted),
              textAlign: TextAlign.center),
            const SizedBox(height: DesignSpacing.sm),
            Text(subtitle,
              style: DesignTypography.bodySmall.copyWith(color: DesignColors.textMuted.withValues(alpha: 0.7)),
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
        padding: const EdgeInsets.symmetric(
          horizontal: DesignSpacing.lg,
          vertical: DesignSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: selected
              ? DesignColors.moonLavender.withValues(alpha: 0.12)
              : DesignColors.surfaceGlass,
          borderRadius: BorderRadius.circular(DesignRadius.pill),
          border: Border.all(
            color: selected
                ? DesignColors.moonLavender.withValues(alpha: 0.3)
                : DesignColors.borderSoft,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: selected ? DesignColors.moonLavender : DesignColors.textMist,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

# Calm Secondary Screens — Warm Lunar Fix Report

**Date:** 2026-06-05
**Scope:** grounding_screen.dart + body_scan_screen.dart color system migration
**Reference:** breathing_screen.dart (well-branded calm screen)

---

## Problem

Both `grounding_screen.dart` and `body_scan_screen.dart` were built with the old `AppColors` palette and hardcoded `Colors.white`/`Colors.white70`/`Colors.white54` values. They did not match the Warm Lunar design system used by the rest of the app (including `breathing_screen.dart` which is in the same Calm module).

### Before

| Issue | grounding | body_scan |
|-------|-----------|-----------|
| Color import | `app_colors.dart` | `app_colors.dart` |
| Background | `Color(0xFF1a1a2e)` (hardcoded) | `Color(0xFF1E1B4B)` (hardcoded) |
| Text colors | `Colors.white`, `Colors.white.withValues(alpha: 0.7)` | `Colors.white`, `Colors.white70`, `Colors.white54` |
| Button | `ElevatedButton` with `AppColors.primaryLight` | `ElevatedButton` with `AppColors.primaryLight` |
| Typography | Raw inline `TextStyle` | Raw inline `TextStyle` |
| Spacing | `EdgeInsets.all(24)` (magic number) | `EdgeInsets.all(24)` (magic number) |
| AppBar | Default Material `AppBar` | Default Material `AppBar` |

---

## Fix Applied

Both screens rewritten to match `breathing_screen.dart` Warm Lunar pattern:

### After

| Component | Old | New |
|-----------|-----|-----|
| Background | Hardcoded dark colors | `MysticBackground` (deepAubergine gradient) |
| Colors | `AppColors`/`Colors.white*` | `DesignColors` (lavenderMist, softMuted, warmIvory, mutedBeige) |
| Close button | Default Material AppBar | Custom close icon row (matches breathing) |
| Title | Default AppBar title | `DesignTypography.caption` in top bar |
| Step label | Raw `TextStyle(fontSize: 24/26)` | `DesignTypography.title` |
| Instruction | Raw `TextStyle(color: white70)` | `DesignTypography.body` |
| Button | Raw `ElevatedButton` | `MysticButton` (pearlCTA) |
| Spacing | `24` hardcoded | `DesignSpacing.screen` (24) + layout tokens |
| Progress bar | `Colors.white24` | `DesignColors.softBorder.withValues(alpha: 0.3)` |
| Step counter | `Colors.white54` | `DesignTypography.bodySmall` |
| Step icon | `AppColors.primaryLight` | `DesignColors.lavenderMist` |

---

## What Was NOT Changed

- Exercise step data (5-4-3-2-1 for grounding, 5 body parts for body scan)
- Navigation logic (`_nextStep`, `context.safePop()`)
- Screen flow (incremental step progression)
- Route configuration
- No features added or removed

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors on both files |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

---

## Files Changed

| File | Lines Before | Lines After | Change |
|------|-------------|-------------|--------|
| `lib/features/calm/presentation/grounding_screen.dart` | 121 | 101 | Rewrite |
| `lib/features/calm/presentation/body_scan_screen.dart` | 96 | 94 | Rewrite |

Both files are now consistent with `breathing_screen.dart` — the Warm Lunar reference implementation for the Calm module.

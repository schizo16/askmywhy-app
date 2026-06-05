# Component Craft Polish Report

## What Felt Demo-Like Before
- Typography had 9 different font sizes with unclear hierarchy
- `bodyLarge`, `h1`, `h2`, `h3`, `button`, `body` — too many styles with overlapping roles
- `button` style was a generic `TextStyle` not tied to any actual button component
- System `serif` was used without a specific font family — renders differently per platform
- Text hierarchy lacked a clear editorial system

## Typography Changes
| Before | After | Reason |
|--------|-------|--------|
| `h1` (26, w600) | `hero` (28, w600, -0.5 tracking) | Cleaner editorial top level |
| `h2` (20, w600) | `heading` (22, w600, -0.3 tracking) | Better section heading |
| `h3` (17, w600) | `title` (17, w600) | Card title, less loud |
| `bodyLarge` (16) | _removed_ | Only one body size needed |
| `body` (14) | `body` (14, height 1.6) | More readable |
| `bodySmall` (13) | `bodySmall` (12, height 1.5) | Slightly smaller, more breathing |
| `button` (15) | _removed_ | Replaced with inline `TextStyle` in components |
| `label` — missing | `label` (13, w500) | Added for section labels |
| `caption` (11, w500) | `caption` (11, w400) | Less heavy, more subtle |

**9 sizes → 8 sizes**, cleaner hierarchy: hero → heading → title → body → caption

## Button Changes
- `MysticButton`: still uses warm gold, but no longer references `DesignTypography.button` (which was removed)
- Button text now uses a direct inline `TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.2)` 
- `GhostButton`: same inline style
- Both buttons still use `DesignRadius.lg` (24) for consistency

## Card/Icon/Spacing
- No changes to card components this sprint — hierarchy was already addressed in focused polish
- No changes to spacing/radius tokens — they were already consistent
- Icon usage remains consistent (Material icons, _rounded/_outlined variants)

## Files Changed

| File | Change |
|------|--------|
| `lib/core/design/design_typography.dart` | Renamed h1→hero, h2→heading, h3→title; removed bodyLarge, button; added label; adjusted sizes/weights/heights |
| `lib/core/theme/app_theme.dart` | Updated textTheme to use new names, removed `const` from TextTheme |
| `lib/app/today_screen.dart` | Updated typography refs |
| `lib/features/onboarding/presentation/onboarding_screen.dart` | Updated typography refs |
| `lib/features/mood_checkin/presentation/mood_checkin_screen.dart` | Updated typography refs |
| `lib/features/insight/presentation/mood_calendar_screen.dart` | Updated typography refs |
| `lib/features/insight/presentation/weekly_insight_screen.dart` | Updated typography refs |
| `lib/features/calm/presentation/breathing_screen.dart` | Updated typography refs |
| `lib/features/tarot/presentation/daily_tarot_screen.dart` | Updated typography refs |
| `lib/features/settings/presentation/sensory_settings_screen.dart` | Updated typography refs |
| `lib/shared/components/mystic_components.dart` | Updated typography refs |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Remaining Visual Concerns
- Typography still uses `fontFamily: 'serif'` which depends on system fonts — a custom font file would be more consistent
- Button component could be further refined with subtle gradient or pressed-state animation
- Card hierarchy (RitualCard vs MysticCard) was already good — no changes needed

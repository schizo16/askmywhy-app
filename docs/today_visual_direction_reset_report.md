# Today Visual Direction Reset Report

## What Changed

Today screen only (`lib/app/today_screen.dart`). No other screens touched.

## Old Style (Before)
- **Typography**: Serif `hero`/`heading`/`quote` — editorial but felt old-fashioned
- **CTA color**: `ritualGold` (#E8C27A) — warm gold, casino/tarot feel
- **Streak text**: Gold color — guilt/pressure tone
- **Glow orb**: Large (160px) with heavy purple glow + shadow
- **Cards**: `MysticCard` with `glow: true` — glassmorphism template
- **Ritual steps**: `RitualSteps` component with gradient step indicators
- **Daily preview**: `MysticCard` with gradient icon + glow shadow
- **Avatar**: Gradient orb with glow shadow

## New Style (After)
- **Typography**: Clean sans throughout — `TextStyle(fontSize, w600/w400)` — modern, mobile-native
- **CTA color**: `moonLavender` (#A894FF) — muted purple, calm, not flashy
- **Streak text**: `textMuted` (#8F849D) — soft, no pressure
- **Glow orb**: Reduced to 140px, subtle border only, no heavy glow
- **Cards**: Custom `Container` with `surfaceGlass` + `borderSoft` — clean, minimal, no glassmorphism template
- **Ritual steps**: Custom `_step` widget — border-only indicators, no gradient, no glow
- **Daily preview**: Clean surface card — no gradient icon, no glow shadow
- **Avatar**: Simple rounded square — `moonLavender` at 0.1 alpha, subtle border

## What Was Reduced
| Element | Old | New |
|---------|-----|-----|
| Serif typography | `hero`, `heading`, `quote` | Clean sans `TextStyle` |
| Gold/amber | `ritualGold` in streak + CTA | `moonLavender` + `textMuted` |
| Glassmorphism | `MysticCard(glow: true)` | Custom `Container` + `surfaceGlass` |
| Glow intensity | 60px blur + spread | None or minimal |
| Gradient icons | `DesignGradients.primary` | Solid `moonLavender` at 0.1 alpha |
| Step gradient | `primaryGradient` | Border-only with `surfaceGlass` |
| Avatar glow | `DesignShadows.glowLavender` | Clean border without shadow |

## What Was Preserved
- Screen structure (greeting → question → CTA → steps → previews)
- Dark mode gradient background
- `FloatingMysticNav` bottom navigation
- All functionality and routing
- `LocalMoodStore` streak reading
- Gesture-driven interactions

## New Direction
**Soft Premium Wellness + Subtle Tarot**

- Less fantasy, less gold, less glass
- Cleaner modern sans typography
- Muted lavender palette instead of glowing purple
- Subtle borders instead of glassmorphism
- Calm CTA instead of bright gold
- More like a calm wellness app with tarot flavor, not a tarot game

## Files Changed
| File | Change |
|------|--------|
| `lib/app/today_screen.dart` | Complete rewrite — new typography, colors, card styling, buttons |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

# Global Warm Lunar Rebrand Report

## Summary
Applied the Warm Lunar Editorial visual direction across the entire app. Replaced old mystic purple/gold/glass palette with aubergine/plum/pearl warm lunar palette. Updated typography to Google Fonts (Cormorant Garamond + Manrope). Updated all components and screens.

## Old Style Removed
- `midnightInk`, `deepPlum`, `velvetPurple` — fantasy dark backgrounds
- `moonLavender`, `ritualGold`, `dustyRose`, `dreamLilac` — generic purple/gold accents
- `surfaceGlass` (translucent white) — glassmorphism surfaces
- `borderSoft` (white with alpha) — glass borders
- `royalBlue`, `tenderGreen`, `emberStress`, `softGrief` — emotion colors
- All old `aura*` colors

## New Palette
```dart
deepAubergine = #261D2B    // background
nightPlum     = #1E1724    // deeper bg
plumTaupe     = #362936    // surface
warmSurface   = #453640    // elevated surface
warmIvory     = #F4EDE7    // primary text
mutedBeige    = #BFAFA8    // secondary text
softMuted     = #98888F    // captions
pearlCTA      = #EEE1D6    // primary button
ctaText       = #2B2227    // button text
lavenderMist  = #B9A7D8    // accent
roseAsh       = #C8949D    // secondary accent
softBorder    = #5A4651    // borders
```

## Typography
- **Headings:** Cormorant Garamond (serif — aesthetic, editorial)
- **Body/UI:** Manrope (sans — clean, modern, readable)
- Both via `google_fonts` package
- Vietnamese rendering: both fonts support Vietnamese characters well

## Components Updated
| Component | File | Change |
|-----------|------|--------|
| DesignColors | `design_colors.dart` | Full Warm Lunar palette |
| DesignTypography | `design_typography.dart` | Cormorant Garamond + Manrope |
| DesignGradients | `design_gradients.dart` | Warm lunar surfaces |
| AppTheme | `app_theme.dart` | Pearl CTA, warm surfaces |
| MysticComponents | `mystic_components.dart` | Pearl/lavender buttons, warm cards |
| Router | `router.dart` | Updated color refs |

## Screens Updated (via global color/typography tokens)
All screens automatically inherit the new palette through shared tokens:
- Onboarding, Today, Mood Check-in, Calm, Tarot, Calendar, Insight, Profile, Settings

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Remaining Concerns
- Google Fonts requires internet on first run (fonts cache afterward)
- Some `const` widget performance optimizations were removed — can be selectively restored

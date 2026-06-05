# Warm Editorial Onboarding Spike Report

## What Changed
Complete rewrite of Onboarding screen with a new warm editorial wellness direction. Old brand identity (purple/gold/mystic) replaced with mocha/cream editorial aesthetic for this screen only.

## What Old Style Was Removed
- Purple gradient background (`DesignGradients.background`)
- Purple glowing orb with shadow
- `moonLavender` CTA buttons
- `ritualGold` final CTA
- `ChoiceChip` selection widgets
- `MysticBackground` scaffold
- `DesignTypography` usage (serif + sans)
- All references to `DesignColors`, `DesignSpacing`, `DesignRadius`

## New Palette (local to onboarding spike)
```
warmBg:      #3A2B2A  (mocha espresso)
warmSurface: #4A3735  (slightly lighter mocha)
warmSurface2:#5A4441  (selected state)
warmIvory:   #F1E4DA  (primary text)
warmMuted:   #CDBBB2  (secondary text)
warmCream:   #EFE2D8  (CTA background)
warmTextDark:#2F2422  (CTA text)
warmLine:    #2A201F  (subtle borders)
```

## Typography
- **Headings:** Serif, 24-30px, centered on welcome, left-aligned on content pages
- **Body:** Sans, 14-15px, `warmMuted` color
- **CTA:** Sans, 16px, w600
- No poetic overload — direct, premium copy

## Screen-by-Screen

| Screen | Layout | Key Change |
|--------|--------|------------|
| **Welcome** | Concentric circles + centered serif + CTA pill | Removed purple orb, glowing shadow. Clean line-art mark. |
| **Goals** | Large rounded option rows with check circles | Replaced small `ChoiceChip` with premium list rows |
| **Mood** | Large rounded option rows (same pattern) | Replaced chip grid with warm selection rows |
| **Birth profile** | Warm card-style fields with `_warmField` | Removed default `TextField` borders, warm surface cards |
| **Support** | Large pill chips with plus/check icons | Replaced `ChoiceChip` with custom pills + icon states |

## CTA Style
- Cream background (`#EFE2D8`)
- Dark warm text (`#2F2422`)
- Full-width pill (radius 28)
- No gradient, no glow, no gold
- `_WarmCTA` and `_WarmOutline` components

## Files Changed
| File | Change |
|------|--------|
| `lib/features/onboarding/presentation/onboarding_screen.dart` | Complete rewrite (~480 lines) |

## Data Flow
- All existing business logic preserved
- `OnboardingState` model unchanged
- `OnboardingRepository` unchanged
- `LocalStorage` unchanged
- Navigation and completion unchanged

## Screenshots
| File | Screen |
|------|--------|
| `warm-01-welcome.png` (26K) | Welcome — cleaner than old 54K purple orb |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

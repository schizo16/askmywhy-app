# Warm Lunar Palette Report

## What Changed
Replaced the onboarding `_Warm` color palette from mocha/brown (`#3A2B2A`) to a unique aubergine/plum lunar palette (`#261D2B`).

## Palette Comparison

| Token | Before (Mocha Editorial) | After (Warm Lunar) |
|-------|------------------------|--------------------|
| bg | `#3A2B2A` warm mocha | `#261D2B` deep aubergine |
| surface | `#4A3735` warm taupe | `#362936` plum taupe |
| surface2 | `#5A4441` lighter taupe | `#453640` lighter plum |
| ivory | `#F1E4DA` warm ivory | `#F4EDE7` warm ivory |
| muted | `#CDBBB2` beige | `#BFAFA8` muted beige |
| cream (CTA) | `#EFE2D8` cream | `#EEE1D6` pearl cream |
| textDark | `#2F2422` dark brown | `#2B2227` near-black plum |
| line/border | `#2A201F` dark brown | `#5A4651` plum border |
| accent | — (none) | `#B9A7D8` lavender mist |

## Why It's Unique to Ask My Why
- **Deep aubergine** base instead of mocha/brown — not "I Am clone"
- **Plum taupe** surfaces add subtle lunar/mystic warmth without fantasy
- **Pearl cream** CTA preserves the premium editorial feel
- **Lavender mist accent** adds a hint of the app's tarot/spiritual flavor without being purple/gold
- No brown, no gold, no bright purple, no glassmorphism

## Visual Consistency
- All `_Warm.*` references in the onboarding screen are automatically updated
- Layout, typography, spacing, and component structure unchanged
- CTA remains cream pill, serif heading, warm editorial style

## Screenshot
`warm-lunar-welcome.png` (27K) — welcome screen with new aubergine/plum palette

## File Changed
| File | Change |
|------|--------|
| `lib/features/onboarding/presentation/onboarding_screen.dart` | Updated `_Warm` color constants only |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

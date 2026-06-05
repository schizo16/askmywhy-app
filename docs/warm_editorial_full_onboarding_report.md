# Warm Editorial Full Onboarding Report

## Summary
Applied the warm editorial wellness direction consistently across all 5 onboarding steps. Every step uses mocha background, cream pill CTA, warm surface cards, serif headings, and calm sans body text. Added smooth fade transitions between pages via `AnimatedSwitcher`.

## Screenshots

| Step | Screenshot | Description |
|------|-----------|-------------|
| 1. Welcome | `warm-full-01-welcome.png` (27K) | Mini ritual preview card + centered serif heading + cream CTA |
| 2. Goals | (same warm pattern) | Large rounded option rows with check circles |
| 3. Mood | (same warm pattern) | Large option rows for recent emotional state |
| 4. Birth profile | (same warm pattern) | Warm surface card fields, no default form borders |
| 5. Support | (same warm pattern) | Soft pill chips with plus/check icons |

## Design Consistency Across All Steps

| Element | Implementation |
|---------|---------------|
| Background | `_Warm.bg` (#3A2B2A mocha) |
| Surface cards | `_Warm.surface` (#4A3735) with `_Warm.line` border |
| Selected state | `_Warm.surface2` (#5A4441) with subtle ivory border |
| Heading | Serif, 24px, w600, ivory |
| Body | Sans, 15px, muted |
| CTA | `_WarmCTA` — cream bg (#EFE2D8), radius 28px pill |
| Secondary CTA | `_WarmOutline` — muted border, transparent bg |
| Page indicator | Cream dot for current, muted dots for rest |
| Back button | `chevron_left` icon in muted |

## Step Patterns

### Goals (Step 2)
- Large `Container` rows (16px radius) with check circle indicator
- Selected: `_Warm.surface2` bg + cream check circle
- Unselected: `_Warm.surface` bg + empty border circle

### Mood (Step 3)
- Same large row pattern as Goals
- Single select (unlike Goals' multi-select)

### Birth Profile (Step 4)
- `_warmField` component — warm surface card, 14px radius, `_Warm.line` border
- `TextField` with `InputBorder.none` and custom hint style
- `InkWell` date/time pickers with Row layout (label + value)
- `DropdownButton` with `DropdownButtonHideUnderline`
- "Bỏ qua" + "Lưu" CTA row

### Support (Step 5)
- Soft pill chips with 24px radius
- Selected: `_Warm.surface2` bg + `check_circle` icon
- Unselected: `_Warm.surface` bg + `add_circle_outline` icon
- Multi-select

## Animation Added
- `AnimatedSwitcher` wrapping page content
- `FadeTransition` at 300ms with `easeOut`/`easeIn` curves
- `KeyedSubtree` with `ValueKey(_page)` to trigger transitions
- Smooth page-to-page fade without slide

## Files Changed
| File | Change |
|------|--------|
| `lib/features/onboarding/presentation/onboarding_screen.dart` | Full warm editorial rewrite + `AnimatedSwitcher` fade transition |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

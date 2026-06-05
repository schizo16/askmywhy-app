# Visual Experience QA — MCP Report

**Date:** 2026-06-05
**Method:** Playwright MCP (390x844 mobile viewport) + 3 parallel subagent audits
**App:** Ask My Why v1.0-candidate — Warm Lunar / Soft Lunar Diary

---

## Screenshots Captured (15/15)

| # | Screen | File |
|---|--------|------|
| 01 | Onboarding | `visual_experience_qa/01-onboarding.png` |
| 02 | Today | `visual_experience_qa/02-today.png` |
| 03 | Mood Check-in | `visual_experience_qa/03-mood-checkin.png` |
| 04 | Daily Tarot | `visual_experience_qa/04-daily-tarot.png` |
| 05 | Khám phá hub | `visual_experience_qa/05-reflect-hub.png` |
| 06 | Relationship Reflection | `visual_experience_qa/06-relationship-reflection.png` |
| 07 | Tarot Topics | `visual_experience_qa/07-tarot-topics.png` |
| 08 | Composite Chart | `visual_experience_qa/08-composite-chart.png` |
| 09 | Journal Editor | `visual_experience_qa/09-journal-editor.png` |
| 10 | Daily Care | `visual_experience_qa/10-daily-care.png` |
| 11 | Sleep Wind-down | `visual_experience_qa/11-sleep-winddown.png` |
| 12 | Weekly Insight | `visual_experience_qa/12-weekly-insight.png` |
| 13 | Profile | `visual_experience_qa/13-profile.png` |
| 14 | Settings | `visual_experience_qa/14-settings.png` |
| 15 | Shareable Card | `visual_experience_qa/15-shareable-card.png` |

---

## Issue List by Severity

### Critical (4)

| # | Screen | Issue |
|---|--------|-------|
| C1 | Grounding | Uses old `AppColors` palette instead of `DesignColors` — entirely wrong color system |
| C2 | Body Scan | Same as C1 — uses old `AppColors`, hardcoded colors, not Warm Lunar |
| C3 | Settings | `_sectionCard` with hard `Border.all()` looks like admin form — not Warm Lunar |
| C4 | Sensory Settings | Same anti-pattern as C3 — raw `SwitchListTile` with Material defaults |

### Major (6)

| # | Screen | Issue |
|---|--------|-------|
| M1 | Onboarding + Birth Input | `showDatePicker`/`showTimePicker` use default Material blue dialog |
| M2 | Profile | Primary login CTA uses `lavenderMist` instead of pearlCTA, raw `ElevatedButton.icon` |
| M3 | Onboarding | Inline `fontFamily: 'serif'` instead of `DesignTypography`; raw `DropdownButton` |
| M4 | Reflect Hub | Raw Material `AppBar`; all 5 cards identical visual weight, no hierarchy |
| M5 | Mood Check-in | Empty state is icon + text only, no CTA; `OutlineInputBorder` looks form-like |
| M6 | PremiumEmptyState component | No CTA slot — the empty state component itself has no actionable element |

### Minor (8)

| # | Screen | Issue |
|---|--------|-------|
| m1 | Profile | Disclaimer uses `ctaText.withValues(alpha: 0.5)` instead of `plumTaupe` |
| m2 | Settings | `Container(color: deepAubergine)` instead of `MysticBackground` |
| m3 | Sensory | Same as m2 — bare container instead of MysticBackground |
| m4 | Shareable Card | Hard border, raw inline TextStyles, no DesignTypography |
| m5 | Reflection | Empty state no CTA; result buttons similar visual weight |
| m6 | Composite Result | Locked CTA missing `elevation: 0`, wrong border-radius |
| m7 | Breathing | Well-branded — reference implementation for calm screens |
| m8 | Journal Home | Well-branded — reference implementation for list screens |

---

## Top 3 Fixes Applied

### Fix 1 — Settings + Sensory: Replace admin-form cards with Warm Lunar components

**Before:** Raw `Container` with `Border.all(DesignColors.softBorder)` + `OutlinedButton` + stock `SwitchListTile`
**After:** `MysticCard` + `GhostButton` + `MysticBackground` + softened Material switches with palette inactive colors

**Files:** `settings_screen.dart`, `sensory_settings_screen.dart`
**After screenshot:** `visual_experience_qa_after/01-settings.png`, `visual_experience_qa_after/02-sensory.png`

### Fix 2 — Date/Time Pickers: Warm Lunar theme wrapper

**Before:** Default Material blue dialogs for `showDatePicker`/`showTimePicker`
**After:** `Theme` wrapper with `ColorScheme.dark()` using `DesignColors.lavenderMist`, `plumTaupe`, `warmIvory`

**Files:** `onboarding_screen.dart`, `birth_input_screen.dart`
**After screenshot:** `visual_experience_qa_after/03-onboarding.png`

### Fix 3 — Profile: Proper CTA buttons

**Before:** Raw `ElevatedButton.icon` (lavenderMist) + `OutlinedButton.icon`
**After:** `MysticButton` (pearlCTA) + `GhostButton` + fixed disclaimer background

**Files:** `profile_screen.dart`
**After screenshot:** `visual_experience_qa_after/04-profile.png`

---

## Before/After Screenshots

| Screen | Before | After |
|--------|--------|-------|
| Settings | `visual_experience_qa/14-settings.png` | `visual_experience_qa_after/01-settings.png` |
| Sensory | Not captured (inside settings) | `visual_experience_qa_after/02-sensory.png` |
| Onboarding | `visual_experience_qa/01-onboarding.png` | `visual_experience_qa_after/03-onboarding.png` |
| Profile | `visual_experience_qa/13-profile.png` | `visual_experience_qa_after/04-profile.png` |

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |
| Playwright console errors | 0 |

---

## Remaining Visual Backlog (for v1.1)

| Priority | Item | Effort |
|----------|------|--------|
| High | Rewrite `grounding_screen.dart` using DesignColors (currently old AppColors) | Medium |
| High | Rewrite `body_scan_screen.dart` using DesignColors (currently old AppColors) | Medium |
| Medium | Add CTA slot to `PremiumEmptyState` + update all callers | Small |
| Medium | Reflect hub: add visual hierarchy (primary card with glow accent) | Small |
| Medium | Onboarding: replace inline serif fonts + DropdownButton with Warm Lunar components | Medium |
| Low | Mood check-in: add arrow/pulse indicator to empty state | Small |
| Low | Shareable card: use DesignTypography presets, remove hard border | Small |
| Low | Composite result: fix CTA button radius + elevation | Tiny |

---

## Screens Passing Cleanly (No Issues)

- Today
- Daily Tarot
- Tarot Topics
- Tarot Topic Reading
- Composite Chart Entry
- Journal Editor (polished in prior sprint)
- Journal Home
- Journal Detail
- Daily Care
- Sleep Wind-down
- Weekly Insight (polished in prior sprint)
- Breathing (reference calm screen)

---

**Verdict:** 3 major visual issues fixed. 15 screens captured. 0 errors. Ready for v1.0-candidate tag.

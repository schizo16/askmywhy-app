# Weekly Insight Visual + Clarity Polish Report

**Date:** 2026-06-05
**Scope:** Weekly insight screen visual polish and clarity improvements
**Status:** Complete

---

## Changes

### 1. Mood Label Truncation Fix
**Problem:** Long mood labels ("Bình thường", "Thiếu động lực") caused awkward 2-line breaks in the 3-column stat card.

**Fix:** Created `_moodLabel()` with shorter display names:

| Mood | Before | After |
|------|--------|-------|
| Neutral | Bình thường | Bình ổn |
| Stressed | Căng thẳng | Căng |
| Empty | Trống rỗng | Trống |
| Unmotivated | Thiếu động lực | Thiếu ĐL |

Other mood labels kept short enough already.

### 2. Stress Stat Clarity
**Problem:** Pure number "30" was ambiguous — user doesn't know scale.

**Fix:** Format as "30/100" with `overflow: TextOverflow.ellipsis` and slightly smaller font (20pt instead of 22pt) for better fit in 3-column layout.

### 3. "Một điều nên để ý" Card
**New:** Added insight card below reason tags section:
- Title: "Một điều nên để ý" with lightbulb icon
- Body: Uses server suggestion if available; falls back to safe local copy:
  > "Nhìn lại vài ngày gần đây, bạn có thể chọn một điều nhỏ để chăm mình nhẹ hơn."

### 4. Safety Note
**New:** Added disclaimer at bottom:
> "Tổng kết này dựa trên những gì bạn tự ghi lại, không phải đánh giá tâm lý."

### 5. Spacing Balance
- Moved safety note above the bottom padding to anchor the screen
- Card spacing consistent at `DesignSpacing.md` between cards
- `DesignSpacing.xl` gap before safety note for visual separation

## No Changes To
- Data model (LocalInsight, ServerWeeklyInsight)
- API calls
- Route configuration
- Any other screen
- App-wide design tokens

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

# Navigation IA Optimization Report

**Date:** 2026-06-05
**Scope:** Bottom nav restructure, Care Hub creation, Khám phá cleanup, Insight calendar link
**Status:** Complete

---

## Old vs New Navigation

### Before

| Tab | Label | Route |
|-----|-------|-------|
| 0 | Hôm nay | /home (inline) |
| 1 | Khám phá | /reflect-hub |
| 2 | Calm | /calm/breathing |
| 3 | Insight | /insight |
| 4 | Cá nhân | /profile |

### After

| Tab | Label | Route |
|-----|-------|-------|
| 0 | Hôm nay | /home (inline) |
| 1 | Chăm mình | /care-hub |
| 2 | Khám phá | /reflect-hub |
| 3 | Insight | /insight |
| 4 | Cá nhân | /profile |

---

## Feature Grouping

### Tab 1 — Hôm nay (/home)
- Mood-first hero question + emotion grid
- Latest mood summary
- Listening streak
- Gợi ý hôm nay (recommendation card)
- Daily reading teaser (secondary)

### Tab 2 — Chăm mình (/care-hub) — NEW
| Card | Route |
|------|-------|
| Thở chậm (primary, pearlCTA accent) | /calm/breathing |
| Grounding | /calm/grounding |
| Body scan | /calm/body-scan |
| Chăm mình hôm nay | /daily-care |
| Chuẩn bị ngủ | /sleep-winddown |

### Tab 3 — Khám phá (/reflect-hub)
| Card | Route |
|------|-------|
| Tarot hằng ngày (new — added) | /daily-reading |
| Thấu hiểu kết nối | /relationship-reflection |
| Tarot theo chủ đề | /tarot-topics |
| Lá số tổng hợp | /composite-chart |
| Nhật ký phản tư | /journal |
| ~~Chăm mình hôm nay~~ | ~~Removed → moved to Chăm mình~~ |

### Tab 4 — Insight (/insight)
- Weekly insight
- Calendar entry ("Xem lịch cảm xúc") — was dead route, now reachable

### Tab 5 — Cá nhân (/profile)
- Profile
- Settings
- Birth profile
- Notification settings

---

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/care_hub/presentation/care_hub_screen.dart` | Care Hub screen with 5 self-care cards |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added `/care-hub` route + import |
| `lib/app/today_screen.dart` | Updated bottom nav: 5 tabs, new routes, new icons |
| `lib/features/reflect/presentation/reflect_hub_screen.dart` | Removed daily-care card, added tarot hằng ngày card, updated title/subtitle |
| `lib/features/insight/presentation/weekly_insight_screen.dart` | Added "Xem lịch cảm xúc" link to /calendar |

---

## Routes Status

| Route | Before | After |
|-------|--------|-------|
| /care-hub | Missing | NEW |
| /calendar | Dead (unreachable) | Reachable from Insight |
| /calm | Dead (unreachable) | Reachable from Chăm mình |
| /calm/grounding | Dead (unreachable) | Reachable from Chăm mình |
| /calm/body-scan | Dead (unreachable) | Reachable from Chăm mình |

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

---

## Acceptance

| Criteria | Status |
|----------|--------|
| Bottom nav: Hôm nay / Chăm mình / Khám phá / Insight / Cá nhân | PASS |
| Home remains mood-first | PASS |
| Chăm mình contains calm/daily care/sleep | PASS |
| Khám phá contains tarot/lá số/relationship/journal | PASS |
| Insight contains weekly insight and calendar reachable | PASS |
| Cá nhân still contains profile/settings | PASS |
| No feature deleted | PASS |
| No route broken | PASS |
| Warm Lunar UI preserved | PASS |
| Builds pass | PASS |

# Home Mood-First Reframe Report

**Date:** 2026-06-05
**Scope:** Today screen reframe, mood pre-selection, notification copy
**Status:** Complete

---

## Changes

### 1. Today Screen — Complete Mood-First Reframe

**Before:** Three-step ritual ("Cảm xúc", "Bình tâm", "Thông điệp") with HeroCard CTA. Tarot reading card above mood check-in. Secondary features referenced on home.

**After:** Mood-first emotional check-in experience:

| Section | Content |
|---------|---------|
| Hero question | "Hôm nay bạn đang thấy thế nào?" |
| Subtitle | "Chạm vào cảm xúc gần bạn nhất." |
| Mood grid | 10 emotions as pill cards with icons |
| After check-in | Latest mood badge + "Cảm ơn bạn đã dành một phút cho mình hôm nay." |
| Recommended action | Context-aware suggestion based on predicted state |
| Daily teaser | "Mở thông điệp hôm nay" — secondary, below mood |

**Emotion grid mapping:**

| Label | MoodType | Icon |
|-------|----------|------|
| Bình ổn | neutral | sentiment_satisfied |
| Vui | happy | sentiment_very_satisfied |
| Mệt | tired | sentiment_dissatisfied |
| Căng | stressed | sentiment_very_dissatisfied |
| Lo | anxious | psychology_outlined |
| Buồn | sad | sentiment_dissatisfied |
| Trống rỗng | empty | hourglass_empty |
| Thiếu ĐL | unmotivated | battery_0_bar |
| Bình yên | peaceful | self_improvement |
| Khác | neutral | more_horiz |

**Recommended actions after check-in:**

| Predicted State | Action | Route |
|----------------|--------|-------|
| stress | Thở chậm một chút | /calm/breathing |
| anxiety | Grounding nhẹ nhàng | /calm/grounding |
| sleep_issue | Chuẩn bị nghỉ ngơi | /sleep-winddown |
| low_mood | Viết vài dòng | /journal/new |
| stable (default) | Mở thông điệp hôm nay | /daily-reading |

### 2. Mood Check-in — Pre-selected Mood Support

- Added `GoRouterState.of(context).extra` check in `initState`
- If `extra is MoodType`, auto-selects that mood on entry
- Tapping an emotion on Home navigates: `context.push('/mood-checkin', extra: mood)`
- On return, Home reloads to show check-in status

### 3. Notification Copy — Mood-First

**Before:**
```
'Tối nay, bạn muốn dành 1 phút để lắng nghe mình không?'
'Một thông điệp nhỏ đang chờ bạn mở.'
'Hôm nay bạn đã đi qua những cảm xúc nào?'
'Mình vẫn ở đây khi bạn muốn quay lại.'
'Chỉ một phút để nhìn lại ngày hôm nay thôi...'
```

**After:**
```
'Hôm nay bạn đang thấy thế nào?'
'Mở Ask My Why để check-in một chút với mình.'
'Một phút để ghi nhận cảm xúc hôm nay.'
'Cảm xúc của bạn hôm nay là gì?'
'Mình vẫn ở đây khi bạn muốn quay lại.'
```

- Notification title changed from `'Ask My Why'` to `'Mở Ask My Why để check-in một chút với mình.'`

### 4. Khám Phá Hub — Verified Intact

Secondary features remain in Khám phá hub (tab 2):
- Thấu hiểu kết nối (relationship reflection)
- Tarot theo chủ đề
- Lá số tổng hợp
- Nhật ký phản tư
- Chăm mình hôm nay

No changes needed — already separated from Home.

---

## What Was NOT Changed

- Mood check-in storage (`LocalMoodStore`, `MoodCheckinRepository`)
- All existing routes (no deletions)
- Tarot topics, relationship reflection, composite chart, journal logic
- Calm module exercises
- Notification scheduling/IDs/channels
- Backend/OIDC
- Bottom navigation tabs

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

---

## Files Changed

| File | Change |
|------|--------|
| `lib/app/today_screen.dart` | Rewrite: mood grid, post-checkin summary, recommended action |
| `lib/features/mood_checkin/presentation/mood_checkin_screen.dart` | Added preselected mood via route extra |
| `lib/core/notifications/local_reminder_service.dart` | Updated gentle messages + notification title |

---

## Acceptance

| Criteria | Status |
|----------|--------|
| Home is clearly mood-first | PASS |
| User can start check-in from emotion list | PASS |
| Existing mood check-in still works | PASS |
| Latest mood drives recommended action | PASS |
| Tarot/bói/lá số are secondary in Khám phá | PASS |
| Notification copy is mood-first | PASS |
| Warm Lunar UI preserved | PASS |
| All builds pass | PASS |

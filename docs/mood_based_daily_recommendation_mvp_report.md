# Mood-Based Daily Recommendation Engine MVP Report

**Date:** 2026-06-05
**Scope:** "Gợi ý hôm nay" — local-first recommendation based on latest mood + streak
**Status:** Complete

---

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/recommendation/data/daily_recommendation.dart` | `DailyRecommendation` data model |
| `lib/features/recommendation/data/daily_recommendation_engine.dart` | `DailyRecommendationEngine` — state-to-action mapping |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/today_screen.dart` | Replaced checkin-complete + recommended-action with `_todayRecommendation()` using engine |
| `lib/core/notifications/local_reminder_service.dart` | Added `inactivityCandidates()` + `shouldSendInactivityNudge()` helpers |

---

## Architecture

```
Mood Check-in (existing)
       │
       ▼
  LocalMoodStore.latest()
       │
       ▼
DailyRecommendationEngine.generate()
  input: mood, predictedState, reasonTags, streak, hasBirthProfile
       │
       ├── primaryAction    → breathing | grounding | sleep-winddown | journal | daily-reading
       ├── secondaryAction  → composite-chart (if birth) | tarot-topics (fallback)
       ├── summary          → mood-based gentle copy + streak
       └── unlockHint       → placeholder premium copy
       │
       ▼
  Home screen: "Gợi ý hôm nay" card
```

---

## Recommendation Logic

| Predicted State | Primary Action | Route |
|----------------|---------------|-------|
| stress | Thở chậm một chút | /calm/breathing |
| anxiety | Grounding nhẹ nhàng | /calm/grounding |
| sleep_issue | Chuẩn bị nghỉ ngơi | /sleep-winddown |
| low_mood | Viết vài dòng | /journal/new |
| stable (default) | Mở thông điệp hôm nay | /daily-reading |

### Secondary Actions
- If birth profile exists → "Xem lá số hôm nay" → /composite-chart
- If low_mood or stable → "Tarot chủ đề Bản thân" → /tarot-topics
- Otherwise hidden

---

## Mood Summaries

| Mood | Summary |
|------|---------|
| stressed | Có vẻ hôm nay hơi nhiều áp lực. |
| anxious | Một ngày có chút bồn chồn. |
| tired | Cơ thể đang nói rằng cần nghỉ một chút. |
| sad | Một ngày hơi nặng — cũng ổn thôi. |
| empty | Không rõ cảm giác — cũng là một cảm giác. |
| unmotivated | Không có nhiều năng lượng hôm nay — không sao. |
| angry | Có điều gì đang làm bạn khó chịu. |
| happy | Một ngày có chút năng lượng tích cực. |
| peaceful | Một ngày nhẹ nhàng và bình yên. |
| neutral | Một ngày bình thường — đôi khi là điều tốt. |

---

## Streak / Listening Points

- A completed mood check-in counts as 1 "lắng nghe mình" day
- Shown softly: "Bạn đã lắng nghe mình X ngày."
- No shaming for missed days
- No streak pressure

---

## Unlock Hint

Placeholder copy for future premium features:
> "Bản xem sâu hơn có thể mở bằng điểm lắng nghe trong bản sau."

No actual ads or paywall implemented — pure placeholder.

---

## Inactivity-Aware Notifications

Added to `LocalReminderService`:

```dart
static List<String> inactivityCandidates()
// Returns: [
//   'Mấy hôm rồi mình chưa gặp bạn. Hôm nay chỉ cần chọn một cảm xúc thôi.',
//   'Hôm nay bạn đang thấy thế nào?',
//   'Mình có một gợi ý nhỏ cho hôm nay.',
// ]

static bool shouldSendInactivityNudge(DateTime? lastCheckinDate)
// Returns true if last check-in was 2+ days ago
```

These are helper methods only — no scheduling logic changed.

---

## Home Card Layout

```
┌─────────────────────────────────────┐
│ ✨ Gợi ý hôm nay                    │
│                                     │
│ Có vẻ hôm nay hơi nhiều áp lực.     │
│ Bạn đã lắng nghe mình 5 ngày.       │
│                                     │
│ ┌───┐ Thở chậm một chút    [Mở]    │
│ │ 🫁 │                             │
│ └───┘                             │
│                                     │
│ Xem sâu hơn → Xem lá số hôm nay    │
│                                     │
│ Bản xem sâu hơn có thể mở bằng      │
│ điểm lắng nghe trong bản sau.       │
└─────────────────────────────────────┘
```

---

## What Was NOT Changed

- Mood check-in storage or flow
- Tarot / composite chart / journal logic
- Backend / OIDC
- Khám phá hub (secondary features intact)
- Notification scheduling logic
- Existing routes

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
| Check-in count/streak shown softly | PASS |
| Home shows "Gợi ý hôm nay" after check-in | PASS |
| Recommendation changes by predicted mood state | PASS |
| Tarot/lá số remain secondary | PASS |
| No ads implemented, unlock hint documented | PASS |
| Notification copy is mood-first and non-guilt | PASS |
| Inactivity nudge helper available | PASS |
| Existing flows pass | PASS |

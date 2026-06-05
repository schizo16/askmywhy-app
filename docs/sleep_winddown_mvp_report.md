# Sleep Wind-down MVP Report

## Summary

Added Chuẩn bị ngủ — a gentle bedtime ritual in 3 steps. Helps users close the day with breathing, one-line journaling, and a soft bedtime reminder. Local-first, no backend.

## Route & Entry

- **Route:** `/sleep-winddown`
- **Entry:** Card inside Chăm mình hôm nay (Daily Care screen)
  - Title: "Chuẩn bị ngủ"
  - Subtitle: "Tắt bớt tiếng ồn trong đầu trước khi nghỉ."

## Flow

1. **Intro:** "Không cần khép lại mọi thứ hoàn hảo. Chỉ cần để ngày hôm nay nhẹ hơn một chút."
2. **Step 1 — Thở chậm 1 phút:** Button navigates to `/calm/breathing` (reuses existing). Done check appears after returning.
3. **Step 2 — Viết một dòng:** 3 prompt chips (tap to fill) + text field. Persists locally.
4. **Step 3 — Chọn lời nhắc nhẹ:** 4 gentle reminders (e.g., "Mình đã làm đủ rồi."). Tap to choose.
5. **Reminder toggle:** "Nhắc mình chuẩn bị ngủ" — schedules notification at 22:30 daily.
6. **Completion card:** "Bạn đã dành một chút dịu dàng cho mình rồi." — shows when all 3 steps done.

## Notification

| Channel | ID | Type | Copy |
|---------|----|------|------|
| `sleep_winddown` | `200` | `zonedSchedule` at 22:30 | "Đến lúc để ngày hôm nay nhẹ xuống một chút." |

**No conflict:** ritual (ID 0), water (IDs 100-122), sleep (ID 200) ✅

## Data Model

### SleepWinddownLog

| Field | Type | Default |
|-------|------|---------|
| date | String | yyyy-MM-dd |
| completedSteps | List\<String> | [] |
| note | String? | null |
| reminderEnabled | bool | false |
| reminderHour | int | 22 |
| reminderMinute | int | 30 |
| updatedAt | DateTime | now |

## Local Storage

| Key | Purpose |
|-----|---------|
| `sleep_winddown_yyyy-MM-dd` | Daily log |
| (via LocalReminderService) | Notification state |

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/sleep_winddown/data/sleep_winddown_model.dart` | Data model |
| `lib/features/sleep_winddown/data/sleep_winddown_store.dart` | Local store |
| `lib/features/sleep_winddown/presentation/sleep_winddown_screen.dart` | Main screen |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added `/sleep-winddown` route + import |
| `lib/features/daily_care/presentation/daily_care_screen.dart` | Added "Chuẩn bị ngủ" entry card |
| `lib/core/notifications/local_reminder_service.dart` | Added `scheduleSleepReminder`, `cancelSleepReminder`, `_ensureSleepChannel` |

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |
| `flutter build linux` | ✅ Pass |

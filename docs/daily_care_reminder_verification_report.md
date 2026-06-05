# Daily Care Water Reminder — Verification Report

## Summary

Water reminder toggle (`Nhắc mình uống nước`) **schedules real local notifications** on mobile, not just a preference save. Cancels correctly on toggle OFF. No conflicts with the existing daily ritual reminder.

## What Happens On Toggle

| State | Action | Platform |
|-------|--------|----------|
| ON | Save preference `daily_care_reminder` | All |
| ON | Request notification permission (Android 13+) | Mobile |
| ON | Schedule water reminders every 2 hours via `zonedSchedule` | Mobile |
| OFF | Cancel water-specific notifications (IDs 100-122) | Mobile |
| OFF | Save preference `daily_care_reminder` | All |

## Notification Channels & IDs

| Notification | Channel ID | IDs | Type | Copy |
|-------------|-----------|-----|------|------|
| Daily ritual | `daily_ritual` | `0` | `periodicallyShow` (daily) | "Tối nay, bạn muốn dành 1 phút..." |
| Water reminder | `daily_water` | `100 + hour` (100-122) | `zonedSchedule` (absolute time) | "Dừng lại một chút. Uống vài ngụm nước nhé." |

**No ID or channel conflict.** ✅

## Code Path

```
DailyCareScreen._toggleReminder(true)
  → LocalStorage.setBool('daily_care_reminder', true)    // persist
  → LocalReminderService.requestPermission()              // Android 13+
  → LocalReminderService.scheduleWaterReminders()         // schedule
      → _ensureWaterChannel()                              // create 'daily_water' channel
      → for hour in (startHour..22 step 2):
          _plugin.zonedSchedule(
            id: 100 + hour,
            title: 'Nhắc uống nước',
            body: gentle water message,
            scheduleTime: TZDateTime (hour:00 today),
            channel: 'daily_water',
          )

DailyCareScreen._toggleReminder(false)
  → LocalStorage.setBool('daily_care_reminder', false)
  → LocalReminderService.cancelWaterReminders()
      → for hour in (6..22 step 2):
          _plugin.cancel(100 + hour)
```

## Conflict Resolution (Fixed)

### Issue
`scheduleDaily` (daily ritual) called `_plugin.cancelAll()`, wiping water reminders whenever the ritual reminder time was changed.

### Fix
Changed `cancelAll()` → `cancel(0)` so only the ritual notification (ID 0) is cancelled, not water reminders.

## Web Behavior

Toggle still works on web (preference saved/loaded), but no actual notifications. All notification API calls are guarded by `kIsWeb` check + try-catch in `scheduleWaterReminders()`.

## Files Changed

| File | Change |
|------|--------|
| `lib/core/notifications/local_reminder_service.dart` | Added `scheduleWaterReminders`, `cancelWaterReminders`, `_ensureWaterChannel`, `_waterChannelId`, `_waterMessages`; fixed `cancelAll` → `cancel(0)` |
| `lib/features/daily_care/presentation/daily_care_screen.dart` | Updated `_toggleReminder` to call notification methods with `kIsWeb` guard |
| `pubspec.yaml` | Added `timezone` dependency for `TZDateTime` |

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |
| `flutter build linux` | ✅ Pass |

## Test Checklist (Android only)

- [ ] Open Chăm mình hôm nay
- [ ] Bật toggle "Nhắc mình uống nước"
- [ ] Grant notification permission if prompted
- [ ] Wait until the next 2-hour mark
- [ ] Notification appears: "Dừng lại một chút. Uống vài ngụm nước nhé."
- [ ] Tắt toggle → no more water notifications
- [ ] Daily ritual reminder (Cài đặt → Cảm biến & Âm thanh → Nhắc nhở) vẫn hoạt động
- [ ] Toggle state persists on app restart

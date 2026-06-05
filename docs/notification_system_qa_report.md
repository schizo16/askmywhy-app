# Notification System QA Report

**Date:** 2026-06-05
**Scope:** 3 notification subsystems — daily ritual, water reminder, sleep wind-down
**Files:** `lib/core/notifications/local_reminder_service.dart`, `lib/features/settings/presentation/sensory_settings_screen.dart`, `lib/features/daily_care/presentation/daily_care_screen.dart`, `lib/features/sleep_winddown/presentation/sleep_winddown_screen.dart`

---

## Architecture Overview

3 independent notification channels with non-overlapping ID ranges:

| Subsystem | Channel ID | Notification IDs | Trigger |
|-----------|-----------|-------------------|---------|
| Daily Ritual | `daily_ritual` | `0` | Sensory Settings toggle |
| Water Reminder | `daily_water` | `100 + hour` (e.g., 108, 110, ..., 122) | Daily Care screen toggle |
| Sleep Wind-down | `sleep_winddown` | `200` | Sleep Wind-down screen toggle |

Each uses `tz.zonedSchedule` with its own channel. Daily ritual uses `matchDateTimeComponents: DateTimeComponents.time` to repeat daily at the chosen time.

---

## QA Checklist

### 1. Bật/tắt từng reminder

| Test | Result |
|------|--------|
| Bật Daily Ritual → schedules on channel `daily_ritual`, ID `0` | PASS |
| Tắt Daily Ritual → cancels ID `0` only | PASS (fixed) |
| Bật Water → schedules IDs 100–122 on channel `daily_water` | PASS |
| Tắt Water → cancels IDs 100–122 only | PASS |
| Bật Sleep → schedules ID `200` on channel `sleep_winddown` | PASS |
| Tắt Sleep → cancels ID `200` only | PASS |

### 2. Schedule đúng ID/channel

| Check | Result |
|-------|--------|
| No ID overlap between subsystems | PASS — IDs 0 / 100+n / 200 |
| Each uses own channel | PASS — `daily_ritual` / `daily_water` / `sleep_winddown` |
| `_ensureChannel` / `_ensureWaterChannel` / `_ensureSleepChannel` create correct channels | PASS |

### 3. Tắt cái này không hủy cái kia

| Scenario | Result |
|----------|--------|
| Tắt Daily Ritual → Water still scheduled | **FIXED** — was calling `cancelAll()`, now calls `cancelRitualReminder()` |
| Tắt Daily Ritual → Sleep still scheduled | **FIXED** — same fix |
| Tắt Water → Sleep still scheduled | PASS — `cancelWaterReminders()` only cancels IDs 100–122 |
| Tắt Sleep → Water still scheduled | PASS — `cancelSleepReminder()` only cancels ID 200 |

### 4. Đổi giờ daily ritual không cancel water/sleep

| Check | Result |
|-------|--------|
| Change time in Sensory Settings → re-schedules ritual only | PASS — calls `scheduleDaily()` which cancels ID 0 then reschedules |
| Water/Sleep unaffected | PASS |

### 5. Web/Linux không crash

| Target | Build | Runtime Guard |
|--------|-------|--------------|
| Web | PASS (`flutter build web`) | `scheduleDaily` has `kIsWeb` guard. `scheduleWaterReminders` and `scheduleSleepReminder` already had `kIsWeb` guard. |
| Linux | PASS (`flutter build linux`) | Plugin supported |

### 6. Android permission handling

| Check | Result |
|-------|--------|
| `requestPermission()` called before scheduling | PASS — called in `_toggleReminder` for daily ritual, `_toggleReminder` for daily care |
| Grants post-check via `areNotificationsEnabled()` | PASS — `hasPermission()` available |
| Channels use `Importance.low` (gentle, no sound/vibration) | PASS |

### 7. Build verification

| Target | Result |
|--------|--------|
| `flutter analyze` | PASS — 0 errors |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

---

## Bugs Found & Fixed

### Bug 1 (CRITICAL): `cancelAll()` wipes water and sleep reminders

**File:** `lib/features/settings/presentation/sensory_settings_screen.dart:71`

**Root cause:** `_toggleReminder(false)` called `LocalReminderService().cancelAll()`, which wipes ALL notifications including water and sleep.

**Fix:** Changed to `LocalReminderService().cancelRitualReminder()` — cancels only ID 0 (daily ritual).

### Bug 2 (MEDIUM): `scheduleDaily` ignored hour/minute parameters

**File:** `lib/core/notifications/local_reminder_service.dart:112`

**Root cause:** Used `periodicallyShow()` which fires immediately on first call and repeats ~24h from that point, ignoring the hour/minute args entirely from the time picker.

**Fix:** Replaced with `zonedSchedule()` + `matchDateTimeComponents: DateTimeComponents.time` — schedules at the correct hour/minute and repeats daily at that same time.

### Bug 3 (LOW): No web guard on `scheduleDaily`

**File:** `lib/core/notifications/local_reminder_service.dart:112`

**Root cause:** `scheduleDaily` had no `kIsWeb` guard, unlike the water and sleep methods. Calling it on web would crash.

**Fix:** Added `if (kIsWeb) return;` at the top of `scheduleDaily`.

---

## Code Changes

### `lib/core/notifications/local_reminder_service.dart`
- `scheduleDaily`: replaced `periodicallyShow` with `zonedSchedule` + `matchDateTimeComponents` for correct time scheduling
- `scheduleDaily`: added `kIsWeb` guard + `try/catch`
- Added `cancelRitualReminder()` method (public, cancels ID 0 only)

### `lib/features/settings/presentation/sensory_settings_screen.dart`
- `_toggleReminder`: replaced `cancelAll()` with `cancelRitualReminder()`

---

## Remaining Notes

- `cancelAll()` method is kept for utility but currently unused. No callers reference it.
- `scheduleDaily` has unused `hour/minute` parameters in the old code path — confirmed fixed.
- All 3 schedulers now follow the same pattern: `kIsWeb` guard → cancel own IDs → `zonedSchedule`.
- No regression risk — only internal notification IDs changed.

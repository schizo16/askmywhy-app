# Daily Ritual Notification Report

## Summary
Added gentle local daily reminder notifications to bring users back to the daily ritual. Uses `flutter_local_notifications` (already in pubspec). Settings persist via LocalStorage. Copy is gentle, non-guilt, emotionally safe.

## Package Used
- `flutter_local_notifications: ^17.0.0` (already in pubspec, no new dependency)

## Settings Added
- **Toggle:** Bật/tắt nhắc nhở hàng ngày
- **Time picker:** Chọn giờ nhắc (default 21:00)
- Both persist to `LocalStorage` under keys:
  - `setting_reminder` (bool)
  - `setting_reminder_hour` (int)
  - `setting_reminder_minute` (int)

## Notification Permission Behavior
- Permission requested only when user **enables the reminder toggle**
- Not requested at app startup
- Not requested immediately after onboarding
- Android 13+ shows system dialog; older versions grant automatically
- Permission denied → reminder simply won't fire, no error shown

## Copy Examples
Random rotation of 5 gentle messages:
- "Tối nay, bạn muốn dành 1 phút để lắng nghe mình không?"
- "Một thông điệp nhỏ đang chờ bạn mở."
- "Hôm nay bạn đã đi qua những cảm xúc nào?"
- "Mình vẫn ở đây khi bạn muốn quay lại."
- "Chỉ một phút để nhìn lại ngày hôm nay thôi..."

No guilt, no streak pressure, no "bạn quên".

## Files Changed

| File | Change |
|------|--------|
| `lib/core/notifications/local_reminder_service.dart` | **NEW** — LocalReminderService (init, schedule, cancel, permission) |
| `lib/main.dart` | Added `LocalReminderService().init()` after storage init |
| `lib/features/settings/presentation/sensory_settings_screen.dart` | Replaced basic notification toggle with reminder toggle + time picker + scheduling |

## Manual Test Steps

1. Open app → Settings → Cảm biến & Âm thanh
2. Toggle "Nhắc nhở hàng ngày" ON
3. System permission dialog appears → Allow
4. Default time shows 21:00
5. Tap time → pick 20:00
6. Close app
7. Wait for 20:00 → notification appears with gentle message
8. Tap notification → app opens safely
9. Reopen settings → toggle is still ON, time is 20:00
10. Toggle OFF → notification cancelled
11. Restart app → setting persists

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

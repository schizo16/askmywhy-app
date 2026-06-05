# Daily Care + Water Reminder MVP Report

## Summary

Added Chăm mình hôm nay — a soft daily care screen with water tracking and care checklist. Local-first, no backend, no guilt copy.

## Feature Name

- **User-facing:** Chăm mình hôm nay
- **Route:** `/daily-care`
- **Entry:** Khám phá hub card

## Data Model

### DailyCareLog

| Field | Type | Default | Notes |
|-------|------|---------|-------|
| date | String | — | yyyy-MM-dd |
| waterMl | int | 0 | Total ml today |
| waterGoalMl | int | 1500 | Daily goal |
| completedActions | List\<String> | [] | Action keys |
| updatedAt | DateTime | now | Last update |

### CareAction

| Key | Label |
|-----|-------|
| drink_water | Uống nước |
| breathe | Thở chậm 1 phút |
| write | Viết một dòng |
| relax_shoulders | Thả lỏng vai |
| rest_eyes | Nghỉ mắt 5 phút |

## Local Storage

- **Key pattern:** `daily_care_yyyy-MM-dd`
- **Format:** JSON via `LocalStorage.getJson/setJson`
- **Persistence:** Per date, unlimited history (no cleanup needed for MVP)

## Screen Layout

1. **Header:** "Chăm mình hôm nay" + close
2. **Subtitle:** "Một vài điều nhỏ để cơ thể và cảm xúc được nhẹ hơn."
3. **Water card:** Icon + ml count + progress bar + quick-add buttons (+100, +250, +500)
4. **Checklist:** 5 actions with circle checkmarks
5. **Reminder toggle:** "Nhắc mình uống nước" / "Nhắc nhẹ mỗi 2 giờ"
6. **Gentle copy:** "Bạn đã chăm mình thêm một chút hôm nay."
7. **Safety note:** "Những gợi ý này không phải hướng dẫn y tế."

## Copy

- "Một ngụm nước nhỏ cũng tính." (when below goal)
- "Đủ nước rồi! Tuyệt vời." (when at/above goal)
- "Bạn đã chăm mình thêm một chút hôm nay." (footer)

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/daily_care/data/daily_care_model.dart` | Data model + care actions |
| `lib/features/daily_care/data/daily_care_store.dart` | Local storage CRUD |
| `lib/features/daily_care/presentation/daily_care_screen.dart` | Main screen |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added `/daily-care` route + import |
| `lib/features/reflect/presentation/reflect_hub_screen.dart` | Added "Chăm mình hôm nay" card |

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Manual Test

1. Open Khám phá → see "Chăm mình hôm nay" card
2. Tap → daily care screen loads
3. Tap water buttons → ml increases, progress bar updates
4. Water persists on reload
5. Tap checklist items → circle fills, text strikethrough
6. Toggle reminder → preference saved
7. Close + reopen → state restored
8. Gentle footer copy visible

## Next Sprint (if approved)

- Separate water reminder from main notification channel
- Persist weekly water summary
- Health connect integration (optional)

# Reflect Hub Navigation — Report

## Summary

Repositioned "Reflect" tab into "Khám phá" — a discovery hub for self-reflection tools. Tarot Topics becomes one tool inside the hub, not a standalone tab. Today is decluttered.

## Changes

### 1. Bottom Nav: Reflect → Khám phá

| Before | After |
|--------|-------|
| `label: 'Reflect'` → `/daily-reading` | `label: 'Khám phá'` → `/reflect-hub` |

- File: `lib/app/today_screen.dart` — line 352 label, line 60 route mapping

### 2. Khám phá Hub Screen (new)

- **File:** `lib/features/reflect/presentation/reflect_hub_screen.dart`
- **Title:** "Khám phá bản thân"
- **Subtitle:** "Chọn một cách nhẹ nhàng để nhìn lại mình hôm nay."
- **3 feature cards:**
  | Card | Subtitle | Route |
  |------|----------|-------|
  | Thấu hiểu kết nối | Quiz ngắn để nhìn lại cách bạn yêu, kỳ vọng và giao tiếp. | `/relationship-reflection` |
  | Tarot theo chủ đề | Rút một lá bài như một biểu tượng phản tư. | `/tarot-topics` |
  | Lá số tổng hợp | Một bản đồ biểu tượng từ thông tin sinh của bạn. | `/composite-chart` |

### 3. Router

- **New route:** `/reflect-hub` → `ReflectHubScreen`
- **File:** `lib/app/router.dart`

### 4. Tarot Topics Microcopy

- **Old:** "Chọn một chủ đề để mở lá bài phản tư hôm nay."
- **New:** "Không phải để dự đoán chắc chắn. Hãy xem lá bài như một biểu tượng để mở ra một góc nhìn mới."

### 5. Today Decluttered

Removed from Today (moved to Khám phá hub):
- Thấu hiểu kết nối (relationship reflection)
- Tarot theo chủ đề
- Lá số tổng hợp

Today keeps only:
- Check-in cảm xúc (WarmLunarHeroCard)
- Mở thông điệp hôm nay / Thông điệp hôm nay (daily tarot)

## Files Changed

| File | Change |
|------|--------|
| `lib/app/today_screen.dart` | Nav label, route, removed extra cards |
| `lib/app/router.dart` | Added `/reflect-hub` route, import |
| `lib/features/reflect/presentation/reflect_hub_screen.dart` | **New** — hub screen |
| `lib/features/tarot/presentation/tarot_topics_screen.dart` | Updated microcopy |

## Validation

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Screens

```
┌─ Bottom Nav ──────────────────────────┐
│ Hôm nay │ Khám phá │ Calm │ Insight │ Cá nhân │
└───────────────────────────────────────┘

┌─ Khám phá bản thân ───────────────────┐
│ Chọn một cách nhẹ nhàng để nhìn lại   │
│                                       │
│ [❤️] Thấu hiểu kết nối                │
│      Quiz ngắn để nhìn lại...          │
│                                       │
│ [📖] Tarot theo chủ đề                 │
│      Rút một lá bài...                 │
│                                       │
│ [✨] Lá số tổng hợp                    │
│      Một bản đồ biểu tượng...          │
└───────────────────────────────────────┘
```

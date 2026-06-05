# Tarot Topics MVP Report

## Summary
Added topic-based tarot readings. 4 topics with topic-specific copy, one card draw, orientation, reflection question, gentle action, and safety note. Works in guest mode using local card pool.

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/tarot/domain/tarot_topic.dart` | `TarotTopic` enum + `TopicReading` entity |
| `lib/features/tarot/domain/topic_reading_usecase.dart` | Topic-specific message generator (6-card pool, 4 topic types) |
| `lib/features/tarot/presentation/tarot_topics_screen.dart` | Topic selection screen |
| `lib/features/tarot/presentation/tarot_topic_reading_screen.dart` | Reading result with card reveal + reflection |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added 2 routes + `TarotTopic` import |
| `lib/app/today_screen.dart` | Added "Tarot theo chủ đề" entry card |

## Review Checklist

| Item | Status |
|------|--------|
| ✅ Có 4 topic: Bản thân / Tình cảm / Công việc / Điều mình cần hiểu | `TarotTopic` enum with 4 values |
| ✅ Chọn topic được | `TarotTopicsScreen` → tap → route với extra |
| ✅ Có reading riêng theo topic | `_buildMessage()` switches on topic |
| ✅ Có card + Xuôi/Ngược | `DailyReadingVisualCard` with orientation |
| ✅ Có reflection question | `_buildQuestion()` per topic |
| ✅ Có gentle action | `_buildAction()` per topic |
| ✅ Có safety note | `TopicReading.safetyNote` on result |
| ✅ Không phán chắc / không dự đoán người khác | "Lá bài này gợi ý...", không nói về đối phương |
| ✅ Daily Tarot cũ không hỏng | Unchanged |
| ✅ Guest mode chạy | Local-only, no auth |
| ✅ Warm Lunar UI | plumTaupe, pearlCTA, lavenderMist |
| ✅ `flutter analyze` pass | 0 errors |
| ✅ `flutter build apk --debug` pass | ✅ |
| ✅ `flutter build web` pass | ✅ |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

# Tarot Topics MVP Report

## Summary
Topic-based tarot readings with backend-ready architecture. 4 topics, topic-specific copy, card + orientation, reflection, safety note. Guest mode via local pool. Authenticated mode via backend API.

## Backend-Ready Architecture

| Check | Status |
|-------|--------|
| baseUrl | `https://askmywhy.com` (production) — no hardcode |
| Endpoint paths | `/api/v1/readings/today` + `/api/v1/readings/daily` — no double prefix |
| Auth gating | `canCallApi` → backend-first, `apiWithFallback` → local fallback |
| 401 handling | `apiWithFallback` catches all exceptions, no crash |
| Reading types | `topic_self`, `topic_love`, `topic_work`, `topic_clarity` |
| Local fallback | 6-card pool, 4 topic types, 30% reversed, safety note always present |

## Files

| File | Purpose |
|------|---------|
| `lib/features/tarot/domain/tarot_topic.dart` | `TarotTopic` enum + `TopicReading` entity |
| `lib/features/tarot/domain/topic_reading_usecase.dart` | Topic-specific message generator |
| `lib/features/tarot/presentation/tarot_topics_screen.dart` | Topic selection screen |
| `lib/features/tarot/presentation/tarot_topic_reading_screen.dart` | Reading result with backend-ready flow |

## Flow

```
TarotTopicReadingScreen._load():
  1. If canCallApi:
       GET /readings/today?reading_type=topic_xxx
       → found: display backend reading (mapped via _fromServer)
       → not found: POST /readings/daily with reading_type
       → error: apiWithFallback → local _useLocal()
  2. If guest:
       Local TopicReadingUseCase.generate()
```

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
| ✅ Daily Tarot cũ không hỏng | `TarotService` unchanged |
| ✅ Guest mode chạy | Local pool, no auth |
| ✅ Base URL đúng | `https://askmywhy.com` + `/api/v1/...` — không double prefix |
| ✅ 401 không crash UI | `apiWithFallback` — silent fallback |
| ✅ Reading types đúng | `topic_self`, `topic_love`, `topic_work`, `topic_clarity` |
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

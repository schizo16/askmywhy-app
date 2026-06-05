# Relationship Reflection MVP Report

## Summary
Added a new local-first self-reflection feature: Relationship Reflection. A gentle quiz that helps users understand relationship patterns and communication needs. No login, no backend, no diagnosis.

## Module
`lib/features/relationship_reflection/`

## Architecture
```
domain/
  entities.dart      — RefTopic, RefQuestion, RefChoice, RefAnswer, RefResult
  question_pool.dart — 10+ questions across 4 topics
  reflection_usecase.dart — result generation logic

presentation/
  reflection_screen.dart — full 3-state screen: topics → quiz → result
```

## Flow
1. **Entry** — "Thấu hiểu kết nối" card on Today screen (before check-in)
2. **Topic selection** — 4 topics: Mình trong mối quan hệ, Khi có xung đột, Điều mình cần được lắng nghe, Cách mình thể hiện tình cảm
3. **Quiz** — 2-3 questions per topic, multiple choice, progress bar
4. **Result** — tendencyTitle + tendencyDesc + emotionalNeed + communicationSuggestion + reflectionQuestion + gentleAction + safetyNote

## Result Tendencies
| Tendency | Trigger tags |
|----------|-------------|
| Kết nối bằng lời nói | clarity, words, expressive |
| Cần không gian riêng | retreat, space, independent |
| Kết nối cảm xúc sâu | empathy, emotions, presence |
| Yêu bằng hành động | actions, acts, gesture |
| Default (fallback) | any other combination |

## Safety
- Safety note on every result: "Đây là gợi ý phản tư, không phải kết luận chắc chắn về bạn hay người khác."
- No deterministic claims
- No diagnosis
- No prediction

## UI
- Warm Lunar palette
- Pearl CTA
- Warm surface cards
- No purple/gold/glass
- No default Material look

## Files Changed

| File | Change |
|------|--------|
| `lib/features/relationship_reflection/domain/entities.dart` | **NEW** — domain entities |
| `lib/features/relationship_reflection/domain/question_pool.dart` | **NEW** — 12 questions across 4 topics |
| `lib/features/relationship_reflection/domain/reflection_usecase.dart` | **NEW** — result generation logic |
| `lib/features/relationship_reflection/presentation/reflection_screen.dart` | **NEW** — full screen (topics → quiz → result) |
| `lib/app/router.dart` | Added route `/relationship-reflection` |
| `lib/app/today_screen.dart` | Added "Thấu hiểu kết nối" entry card |

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

# Tarot Topics Backend Gap

## Backend Contract Status

| Question | Answer |
|----------|--------|
| Does backend support arbitrary `reading_type`? | ✅ Yes — `reading_type` is a free string, stored in DB |
| Can we send `topic_self/topic_love/topic_work/topic_clarity`? | ✅ Yes — any string works |
| Can we send mood context? | ✅ Yes — `mood` + `predicted_state` fields |
| What if API returns 401? | 401 = auth required. Flutter catches and falls back to local |
| Backend endpoint path | `POST /api/v1/readings/daily`, `GET /api/v1/readings/today` |

## Auth Requirement
Both endpoints require 🔒 JWT. Since OIDC redirect URI is not registered, guest users always get 401. The Flutter app handles this gracefully via `apiWithFallback` → local topic reading generator.

## Reading Types Used
| UI Topic | reading_type |
|----------|-------------|
| Bản thân | `topic_self` |
| Tình cảm | `topic_love` |
| Công việc | `topic_work` |
| Điều mình cần hiểu | `topic_clarity` |

## When Auth Is Available
1. `GET /api/v1/readings/today?reading_type=topic_love&date=2026-06-05`
2. If found → display existing backend reading
3. If not found → `POST /api/v1/readings/daily` with `reading_type: topic_love`
4. Backend generates card + message (rule-based, not AI)
5. Flutter maps response via `_fromServer()`

## When Auth Is Unavailable
- Local `TopicReadingUseCase.generate()` picks a random card + generates topic-specific copy
- 6-card pool, 4 topic types, 30% chance reversed
- Safety note always present

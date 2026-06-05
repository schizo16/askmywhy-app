# Tarot Topics Backend Gap

## Backend Contract Status

| Question | Answer |
|----------|--------|
| Does backend support arbitrary `reading_type`? | ✅ Yes — `reading_type` is a free string, stored in DB |
| Can we send `topic_self/topic_love/topic_work/topic_clarity`? | ✅ Yes — any string works |
| Can we send mood context? | ✅ Yes — `mood` + `predicted_state` fields |
| What if API returns 401? | 401 = auth required. Flutter catches → local fallback |
| Current production API | `https://askmywhy.com/api/v1/` |

## Verified Endpoint Paths (no double /api/v1)

| Service | Endpoint |
|---------|----------|
| Daily reading (today) | `GET /api/v1/readings/today` |
| Daily reading (create) | `POST /api/v1/readings/daily` |
| Reading history | `GET /api/v1/readings/history` |

All paths join with `baseUrl = https://askmywhy.com` to produce `https://askmywhy.com/api/v1/...`. No duplication.

## Reading Types Used

| UI Topic | reading_type |
|----------|-------------|
| Bản thân | `topic_self` |
| Tình cảm | `topic_love` |
| Công việc | `topic_work` |
| Điều mình cần hiểu | `topic_clarity` |

## When Auth Is Available
1. `GET /api/v1/readings/today?reading_type=topic_love&date=YYYY-MM-DD`
2. If found → display existing backend reading
3. If not found → `POST /api/v1/readings/daily` with `reading_type`
4. Flutter maps response via `_fromServer()` → `TopicReading`

## When Auth Is Unavailable
- Local `TopicReadingUseCase.generate()` — 6-card pool, 4 topic types
- 30% chance reversed orientation
- Safety note always present

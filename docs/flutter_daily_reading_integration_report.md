# Flutter Daily Reading Integration Report

## Summary
Connected Flutter Daily Tarot screen to backend reading APIs (`POST /api/v1/readings/daily`, `GET /api/v1/readings/today`). Authenticated users get server-generated readings with mood context. Guest users and backend failures fall back to the local 6-card `_TarotPool`.

## Backend Endpoints Used

| Endpoint | Method | Auth | Flutter fallback |
|----------|--------|------|-----------------|
| `/api/v1/readings/today?date=&reading_type=` | GET | 🔒 OIDC | Local `_TarotPool.pickForMood()` |
| `/api/v1/readings/daily` | POST | 🔒 OIDC | Local `_TarotPool.pickForMood()` |
| `/api/v1/readings/history` | GET | 🔒 OIDC | Empty state |

## Backend vs Local Behavior

| Mode | Flow |
|------|------|
| **Authenticated** | 1. GET `/readings/today` → if exists, display<br>2. If not found → POST `/readings/daily` with mood context → display<br>3. If any API fails → local `_TarotPool.pickForMood()` |
| **Guest** | 1. Local `_TarotPool.pickForMood()` with latest local mood |

## Duplicate Prevention
- Backend `UNIQUE KEY (user_id, local_date, reading_type)` prevents duplicates
- Flutter always calls GET first before POST
- Same day + same user → returns existing reading

## Mood Context Mapping
When creating a daily reading, Flutter sends:
- `mood` = latest check-in's mood (e.g., "stressed")
- `predicted_state` = latest check-in's predicted state (e.g., "stress")
- `local_date` = today's date in YYYY-MM-DD
- `reading_type` = "daily_tarot"

If no mood exists, the backend generates a neutral reading.

## Files Changed

| File | Change |
|------|--------|
| `lib/features/tarot/data/daily_reading_service.dart` | **NEW** — `DailyReadingApiService` + `ServerDailyReading`, `ServerTarotCard`, `ServerReadingHistoryResponse` |
| `lib/features/tarot/presentation/daily_tarot_screen.dart` | Updated `_load()`: added auth check, GET today → POST daily → local fallback, mood context, `_CardData.fromServer()` factory |

## Safety Note
The `SafetyNote` widget remains visible on the tarot screen regardless of whether the reading comes from backend or local fallback.

## Manual Test Steps

1. **Guest:** Open Daily Tarot → local card shown with mood tone
2. **Authenticated:** Open Daily Tarot → GET today → if no reading → POST with mood → server card shown
3. **Reopen same day:** Existing backend reading returned, no duplicate
4. **Backend failure:** Local fallback shown, safety note visible
5. **Reading history:** Can be fetched via `DailyReadingApiService.getHistory()` for authenticated users

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

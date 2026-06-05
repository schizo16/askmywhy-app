# Flutter Mood History + Calendar Report

## Summary
Added backend API integration for mood history and calendar. Calendar screen now tries backend when authenticated, falls back to local data. Guest mode remains local-only. No duplicate records on merge.

## Backend Endpoints Used

| Endpoint | Method | Auth | Flutter fallback |
|----------|--------|------|-----------------|
| `/api/v1/mood/calendar?month=YYYY-MM` | GET | 🔒 OIDC | Local `LocalMoodStore.forMonth()` |
| `/api/v1/mood/history?from=&to=&limit=&offset=` | GET | 🔒 OIDC | Local data |

## Local Fallback Behavior
- Guest mode: always uses `LocalMoodStore.forMonth()` — no API call
- Authenticated: calls backend, merges with unsynced local data
- Backend failure: `apiWithFallback` catches error, shows local data silently
- Pending local items appear regardless of sync status

## Merge Logic
1. Load all local check-ins for the month (always)
2. If authenticated, fetch backend calendar data
3. For each backend day with a dominant_mood NOT already in local map, add it
4. Local data takes priority (unsynced items might not yet be on backend)
5. Result: combined map with no duplicate dates

## Sync Status
- Calendar header shows `"X đã đồng bộ"` count
- Profile screen shows pending count via `LocalMoodStore.pendingSync()`

## Files Changed

| File | Change |
|------|--------|
| `lib/features/mood_checkin/data/server_mood_models.dart` | **NEW** — `ServerMoodHistoryItem`, `ServerCalendarDay`, `ServerCalendarResponse`, `ServerMoodHistoryResponse`, `MoodHistoryService` |
| `lib/features/insight/presentation/mood_calendar_screen.dart` | Updated `_loadMonth()` to try backend API when authenticated, merge with local, show sync count |

## Manual Test Steps

1. **Guest:** Open calendar → local data shown
2. **Guest check-in:** Calendar updates immediately
3. **Authenticated:** Calendar tries backend API → merge with local
4. **Backend down:** Calendar falls back to local silently
5. **Pending sync:** Unsynced local items still appear
6. **No duplicates:** Same date from backend + local only shows once

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

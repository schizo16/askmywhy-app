# Flutter Mood Sync Report

## Summary
Connected Flutter local mood check-ins to the new backend `POST /api/v1/mood/check-in` API. Sync is background-only, never blocks UI, and preserves guest mode.

## Backend Endpoint Used
`POST /api/v1/mood/check-in` (🔒 OIDC auth required)

## Local Model Changes
`LocalMoodCheckin` now includes:
- `synced` (bool) — whether record has been synced to backend
- `serverId` (String?) — backend-assigned ID after sync
- `syncedAt` (DateTime?) — when sync succeeded
- `syncError` (String?) — error message if sync failed
- `soundscape`, `hapticPattern`, `visualTheme` — new optional fields from recommendation

Helper getters:
- `needsSync` — `!synced && syncError == null`
- `hasSyncError` — `syncError != null`

`LocalMoodStore` now includes:
- `update()` — replace a check-in in-place (for marking sync status)
- `pendingSync()` — returns all check-ins needing sync
- `syncedCount()` — count of successfully synced items

## Sync Flow

### After check-in (mood_checkin_screen.dart)
1. Save mood check-in to `LocalMoodStore` (always — guest + auth)
2. If `AuthState.canCallApi`:
   - Create `MoodSyncService`
   - Call `syncOne()` with the local check-in
   - Send `client_id` = local `id` for idempotency
3. Never block UI — sync is fire-and-forget

### On app start / auth restore (app.dart)
1. `_AuthSyncGate` widget listens to `AuthState`
2. When `sessionRestored && canCallApi`, call `MoodSyncHelper.triggerPendingSync()`
3. Syncs all pending check-ins sequentially

### On login (auth_state.dart)
- AuthState.notifyListeners() triggers `_AuthSyncGate._onAuthChanged()`
- Pending sync fires in background

## Pending Sync Behavior
- Pending items survive app restart (stored in SharedPreferences)
- Successful sync marks item as `synced` with `serverId` and `syncedAt`
- Failed sync stores error in `syncError` (item can be retried)
- Items with `syncError` are NOT returned by `pendingSync()` (avoids infinite retry of fatal errors)

## Idempotency
- `client_id` = local `id` (millisecond timestamp)
- Backend has `UNIQUE KEY (user_id, client_id(64))`
- Same local check-in submitted twice returns existing record without duplicate

## Files Changed

| File | Change |
|------|--------|
| `lib/features/mood_checkin/data/local_mood_checkin.dart` | Added sync fields + `update()`, `pendingSync()`, `syncedCount()` |
| `lib/features/mood_checkin/data/mood_sync_service.dart` | **NEW** — `MoodSyncService.syncOne()`, `syncPending()`, `MoodSyncHelper.triggerPendingSync()` |
| `lib/features/mood_checkin/presentation/mood_checkin_screen.dart` | Added mood sync trigger after local save + attendance sync |
| `lib/app/app.dart` | Added `_AuthSyncGate` widget + `MoodSyncHelper` import |

## Manual Test Steps

1. **Guest mode:** Complete mood check-in → Calendar shows it → No API call
2. **Authenticated:** Login → Complete mood check-in → Local save → API call with `client_id`
3. **Idempotency:** Same check-in posted twice → Backend returns existing (no duplicate)
4. **Backend failure:** Stop backend → Complete check-in → Local save works → Item marked with `syncError`
5. **Restart:** Check-in while guest → Login → Restart app → Pending items sync automatically
6. **Calendar:** Check-in visible in calendar regardless of sync status

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

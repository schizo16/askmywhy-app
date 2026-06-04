# Local-First Product Reality Report

## Summary
Completed 8/8 priorities transforming the app from mock/static to local-first. The app now remembers users, persists settings, and generates real insight from local mood data.

## Completed

| Priority | Status | Key change |
|----------|--------|-----------|
| P1: Onboarding persist | ✅ | `router.dart` verifies data exists + `sensory_settings.dart` has reset button |
| P2: Settings persist | ✅ | 5 settings (sound, haptic, soundscape, theme, notifications) saved to SharedPreferences |
| P3: Local mood storage | ✅ | `LocalMoodCheckin` + `LocalMoodStore` JSON list wrapper |
| P4: Mood calendar | ✅ | Reads from `LocalMoodStore.forMonth()`, premium empty state when no data |
| P5: Weekly insight | ✅ | `LocalInsightGenerator` aggregates 7-day check-ins, natural language copy |
| P6: Streak | ✅ | `LocalMoodStore.streak()` counts consecutive days, soft wording |
| P7: Tarot mood context | ✅ | `_TarotPool.pickForMood()` selects card based on latest check-in mood |
| P8: Profile shows birth data | ✅ | Reads `onboarding_state` from LocalStorage, shows nickname + birth fields |

## Local Data Models Added
- `LocalMoodCheckin` — `lib/features/mood_checkin/data/local_mood_checkin.dart`
- `LocalMoodStore` — static CRUD methods in same file
- `LocalInsight` + `LocalInsightGenerator` — `lib/features/insight/data/local_insight_generator.dart`

## LocalStorage Keys
`onboarding_complete`, `onboarding_state`, `local_mood_checkins`, `setting_sound`, `setting_haptic`, `setting_soundscape`, `setting_theme`, `setting_notifications`

## Screens Updated
- `sensory_settings_screen.dart` — full rewrite with persistence
- `mood_checkin_screen.dart` — saves to `LocalMoodStore` after submission
- `mood_calendar_screen.dart` — reads from `LocalMoodStore.forMonth()`
- `weekly_insight_screen.dart` — reads from `LocalInsightGenerator`
- `today_screen.dart` — shows real streak from `LocalMoodStore.streak()`
- `daily_tarot_screen.dart` — `pickForMood()` reads latest mood
- `profile_screen.dart` — shows saved `onboarding_state` data

## Remaining Mock Features
- Tarot card pool (6 cards) — acceptable until real API connected
- Horoscope/Tử Vi/Bát Tự — not implemented, requires API
- Daily recommendation — not implemented, requires API

## Backend Features Still Pending
- `GET /api/v1/tarot/daily-card`
- `POST /api/v1/tarot/reading`
- `POST /api/v1/attendance/check-in`
- `POST /api/v1/tuvi/cast`
- `POST /api/v1/users/profile`
- OIDC Auth

## How to Test Manually
1. Fresh install → Onboarding appears
2. Complete onboarding → Today screen
3. Force close app → Open again → Still at Today (no onboarding)
4. Check-in mood "Stress" with "Công việc" → Saved locally
5. Open Calendar → Today shows stress dot
6. Open Insight → Shows real summary
7. Check in next day → Streak updates to "2 ngày"
8. Open Tarot → Card tone matches mood context
9. Settings → Toggle sound off → Restart → Still off
10. Settings → "Reset onboarding" → Restart → Onboarding appears

## Build Result
- `flutter analyze` → ✅ 0 errors
- `flutter build apk --debug` → ✅ Pass
- `flutter build web` → ✅ Pass

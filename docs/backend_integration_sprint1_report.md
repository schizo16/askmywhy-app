# Backend Integration Sprint 1 Report

## Summary
Connected real backend APIs for tarot daily card and attendance check-in. Created service layers for profile and birth info (awaiting auth). All local features continue to work. App remains fully functional in guest mode.

## APIs Integrated

| Feature | Endpoint | Auth | Status | Fallback |
|---------|----------|------|--------|----------|
| Tarot daily card | `GET /api/v1/tarot/daily-card` | Optional | ✅ Connected | Local 6-card pool |
| Tarot reading | `POST /api/v1/tarot/reading` | Optional | ⚠️ Service ready | Local random pool |
| Profile | `GET /api/v1/users/profile` | 🔒 Required | ⚠️ Service created | Local onboarding data |
| Birth info update | `POST /api/v1/users/profile/update-birth-info` | 🔒 Required | ⚠️ Service created | Local-only save |
| Attendance check-in | `POST /api/v1/attendance/check-in` | 🔒 Required | ⚠️ Silent sync attempted | Local streak calc |

## Still Local/Mock
- Tarot reading (local pool — API service ready, not yet called from UI)
- Daily recommendation (not integrated)
- Reading history (not integrated)
- Horoscope/Tử Vi (not implemented)
- Mood calendar/insight (local aggregation — no backend API exists)

## Auth Blockers
All profile and attendance endpoints require JWT Bearer auth (🔒). OIDC integration is needed:
- Genoract OIDC provider
- `flutter_appauth` package
- Token storage and refresh

Until OIDC is implemented:
- Profile shows local onboarding data
- Birth info saves locally only
- Attendance sync is silently skipped
- Tarot daily card and reading work without auth (optional auth)

## Files Changed

| File | Change |
|------|--------|
| `lib/app/app.dart` | Added service providers (TarotService, ProfileService, AttendanceService, AuthState) |
| `lib/core/auth/auth_state.dart` | NEW — simple auth token state with ChangeNotifier |
| `lib/core/network/api_fallback.dart` | NEW — apiWithFallback<T> helper for graceful degradation |
| `lib/features/tarot/presentation/daily_tarot_screen.dart` | Try API first, fall back to local pool |
| `lib/features/tarot/data/tarot_service.dart` | Already existed, unchanged |
| `lib/features/profile/data/profile_service.dart` | NEW — getProfile(), updateBirthInfo() |
| `lib/features/attendance/data/attendance_service.dart` | NEW — checkIn(), getStreak() |
| `lib/features/mood_checkin/presentation/mood_checkin_screen.dart` | Attendance sync attempt after local save |
| `lib/features/settings/presentation/sensory_settings_screen.dart` | Added reset onboarding button |
| `docs/backend_gap_list.md` | Updated status column |
| `docs/mock_vs_real_api.md` | Updated with integration status |

## New Files
- `lib/core/auth/auth_state.dart`
- `lib/core/network/api_fallback.dart`
- `lib/features/profile/data/profile_service.dart`
- `lib/features/attendance/data/attendance_service.dart`

## How to Test

### Tarot API (works without auth)
1. Open app → Today screen
2. Tap "Mở thông điệp hôm nay"
3. If backend is running at localhost:8080, tarot card comes from API
4. If backend is unavailable, falls back to local 6-card pool
5. No crash either way

### Attendance sync (silent when no auth)
1. Complete a mood check-in
2. If authenticated, attendance check-in is attempted
3. If not authenticated (guest mode), sync is silently skipped
4. Local streak still works

### Profile (local only until auth)
1. Open Profile tab
2. Shows local onboarding data
3. No API call attempted (no auth token)

## Build Result
- `flutter analyze` → ✅ 0 errors
- `flutter build apk --debug` → ✅ Pass
- `flutter build web` → ✅ Pass

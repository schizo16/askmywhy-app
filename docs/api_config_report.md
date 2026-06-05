# API Configuration Report

## Base URL

Updated production API base URL from `https://api.askmewhy.com` to `https://askmywhy.com`.

All API endpoints use the `/api/v1/...` prefix, so the combined URL pattern is:

```
https://askmywhy.com/api/v1/{module}/{endpoint}
```

No double-prefix. No hardcoded URLs in screens.

## Config Source

`lib/core/config/app_config.dart`

```dart
String get baseUrl {
  if (isProduction) return 'https://askmywhy.com';
  if (isStaging) return 'https://staging-api.askmewhy.com';
  return 'http://localhost:8080';
}
```

Env override via `--dart-define=PRODUCTION=true` or `--dart-define=STAGING=true`.

## Endpoint List (16 total)

| Service | Endpoint |
|---------|----------|
| Mood check-in | `POST /api/v1/mood/check-in` |
| Mood history | `GET /api/v1/mood/history` |
| Mood calendar | `GET /api/v1/mood/calendar` |
| Weekly insight | `GET /api/v1/mood/insights/weekly` |
| Daily reading (create) | `POST /api/v1/readings/daily` |
| Daily reading (today) | `GET /api/v1/readings/today` |
| Reading history | `GET /api/v1/readings/history` |
| Tarot daily card | `GET /api/v1/tarot/daily-card` |
| Tarot reading | `POST /api/v1/tarot/reading` |
| Tarot spreads | `GET /api/v1/tarot/spreads` |
| Tarot history | `GET /api/v1/tarot/history` |
| Attendance check-in | `POST /api/v1/attendance/check-in` |
| Attendance streak | `GET /api/v1/attendance/streak` |
| User profile | `GET /api/v1/users/profile` |
| Update birth info | `POST /api/v1/users/profile/update-birth-info` |
| Profiling mood | `POST /api/v1/profiling/mood` |

## File Changed

| File | Change |
|------|--------|
| `lib/core/config/app_config.dart` | Production URL: `https://api.askmewhy.com` → `https://askmywhy.com` |

## Verification

- No endpoint hardcoded inside screens → all in service files
- No `api/v1` duplication → baseUrl is domain-only, endpoints include `/api/v1/`
- Dio combines them correctly: `https://askmywhy.com` + `/api/v1/mood/check-in` = `https://askmywhy.com/api/v1/mood/check-in`
- Local fallback unchanged → guest mode still works
- `flutter analyze` → 0 errors
- `flutter build apk --debug` → Pass
- `flutter build web` → Pass

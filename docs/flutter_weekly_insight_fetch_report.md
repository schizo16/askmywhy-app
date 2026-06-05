# Flutter Weekly Insight Fetch Report

## Summary
Connected Flutter weekly insight screen to backend `GET /api/v1/mood/insights/weekly`. Authenticated users get server-generated insight with gentle summary and suggestion. Guest users and backend failures fall back to local `LocalInsightGenerator`.

## Backend Endpoint Used
`GET /api/v1/mood/insights/weekly?week_start=YYYY-MM-DD` (🔒 OIDC auth)

## Auth Behavior
- **Authenticated:** Try backend API → if success, render server insight with "Đồng bộ từ tài khoản" label
- **Guest:** Use local `LocalInsightGenerator` only
- **Backend failure:** `apiWithFallback` catches error, local insight shown silently

## Data Quality Handling
| Quality | Backend response | Flutter handling |
|---------|-----------------|-----------------|
| `empty` (0 check-ins) | `checkin_count: 0`, friendly empty copy | PremiumEmptyState shown |
| `low` (1-2 check-ins) | Insight with limited data | Rendered as-is |
| `enough` (3+ check-ins) | Full insight with summary + suggestion | Rendered with suggestion card |

## Mapping
Backend `ServerWeeklyInsight` → UI display fields:
- `dominant_mood` (string) → `MoodType` via `MoodType.apiValue`
- `summary` → main insight text
- `suggestion` → optional suggestion card
- `average_stress_level` → stress stat
- `top_reason_tags` → tag bubbles
- `data_quality` → empty/low/enough

## Files Changed

| File | Change |
|------|--------|
| `lib/features/mood_checkin/data/server_mood_models.dart` | Added `ServerWeeklyInsight` model + `getWeeklyInsight()` method |
| `lib/features/insight/presentation/weekly_insight_screen.dart` | Added backend fetch with `apiWithFallback`, `_applyServer()`/`_applyLocal()` mapping, source label |

## Manual Test Steps

1. **Guest:** Open weekly insight → local insight shown
2. **Guest with no data:** Premium empty state
3. **Authenticated:** Backend insight shown with "Đồng bộ từ tài khoản" label
4. **Backend failure:** Local insight shown silently
5. **Suggestion:** When present, renders in a card below summary

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

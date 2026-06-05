# Composite Chart MVP Report

## Summary
Added Lá Số Tổng Hợp MVP — a reflective composite chart feature. Guest-accessible. Tries backend `POST /api/v1/lap-la-so/generate` when auth available, falls back to local reflective placeholder. Birth profile saved locally. Safety note on every result.

## Flow
1. Profile → "Lá số tổng hợp" → Entry screen with intro + safety
2. Birth input (name, date*, time, gender, place)
3. Result with 6 sections

## Result Sections
1. Tổng quan nhẹ
2. Năng lượng nổi bật
3. Điểm mạnh
4. Điều cần để ý
5. Gợi ý phản tư
6. Câu hỏi hôm nay
+ Safety note

## Backend Integration
- Endpoint: `POST /api/v1/lap-la-so/generate`
- Auth: optional (guest-accessible)
- Flutter service: `CompositeChartApiService` through `ApiClient`
- When `canCallApi` → try API → fallback local
- When guest → local `LocalChartUseCase`

## Backend Audit
See `docs/composite_chart_backend_audit.md`.

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/composite_chart/domain/birth_profile.dart` | Birth profile entity |
| `lib/features/composite_chart/domain/composite_result.dart` | Result entity with safety |
| `lib/features/composite_chart/domain/local_chart_usecase.dart` | Local placeholder generator |
| `lib/features/composite_chart/data/local_birth_store.dart` | Local birth profile storage |
| `lib/features/composite_chart/data/composite_api_service.dart` | Backend API service |
| `lib/features/composite_chart/presentation/entry_screen.dart` | Entry screen with CTA |
| `lib/features/composite_chart/presentation/birth_input_screen.dart` | Birth input form |
| `lib/features/composite_chart/presentation/result_screen.dart` | Result display |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added 3 routes + `BirthProfile` import |
| `lib/features/profile/presentation/profile_screen.dart` | Added "Lá số tổng hợp" entry |

## Safety
- Safety note on every result
- No deterministic claims about fate/future
- Missing field warnings shown gently
- "Bản xem trước phản tư · chế độ khách" badge for local results

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

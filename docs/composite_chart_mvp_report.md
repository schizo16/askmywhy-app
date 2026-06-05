# Composite Chart MVP Report

## Summary
Added Lá Số Tổng Hợp MVP — a reflective composite chart feature. Freemium model: guest-accessible preview, full result for authenticated users. Always tries backend `POST /api/v1/lap-la-so/generate` (guest-accessible), falls back to local reflective placeholder. Birth profile saved locally. Safety note on every result.

## Flow
1. Today or Profile → "Lá số tổng hợp" → Entry screen with intro + safety
2. Birth input (name, date*, time, gender, place)
3. Generate → always try API first
4. Guest: preview sections + login CTA. Auth'd: full result.

## Result Sections
### Preview (guest & authenticated)
1. Tổng quan nhẹ
2. Năng lượng nổi bật
3. Gợi ý phản tư
4. Câu hỏi hôm nay
+ Locked CTA for full (guest only)

### Full (authenticated only, shown after preview sections)
5. Điểm mạnh
6. Điều cần để ý
+ Safety note

## Backend Integration
- Endpoint: `POST /api/v1/lap-la-so/generate`
- Auth: optional (guest-accessible, no JWT required)
- Flutter service: `CompositeChartApiService` through `ApiClient`
- Always try API first (guest or auth'd)
- If API succeeds: show result (preview for guest, full for auth'd)
- If API fails: `LocalChartUseCase` fallback

## Backend Audit
See `docs/composite_chart_backend_audit.md`.

## Freemium Preview (v2)
See `docs/composite_chart_freemium_preview_report.md` for full details.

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
| `lib/features/profile/presentation/profile_screen.dart` | Added "Thông tin sinh" entry (profile management, not feature entry) |
| `lib/app/today_screen.dart` | Added "Lá số tổng hợp" as Today content card |

## Safety
- Safety note on every result
- No deterministic claims about fate/future
- Missing field warnings shown gently
- Source badge: "Bản xem trước từ Ask My Why" (API preview), "Bản xem trước phản tư · offline" (local preview), "Lá số đầy đủ" (auth full)

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

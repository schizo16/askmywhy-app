# Composite Chart Freemium Preview — Report

## Summary

Repositioned Lá số tổng hợp into a freemium preview model. Guest users can generate a preview from the production API (or local fallback) and are prompted to log in for the full analysis.

## Changes

### `result_screen.dart`

| Aspect | Before | After |
|--------|--------|-------|
| API gating | Only called when `AuthState.canCallApi == true` | Always tries `POST /api/v1/lap-la-so/generate` (guest-accessible) |
| Guest flow | Skipped API entirely, used local fallback only | Calls API without token; if API fails, local fallback |
| Auth check | Gated API call | Only used for display gating (`_isGuest` flag) |
| Source badge | "Bản xem trước phản tư · chế độ khách" / "Từ máy chủ" | Three states: "Bản xem trước từ Ask My Why" (API preview), "Bản xem trước phản tư · offline" (local preview), "Lá số đầy đủ" (auth full) |
| Sections shown | All sections always | Guest: Tổng quan nhẹ, Năng lượng nổi bật, Gợi ý phản tư, Câu hỏi hôm nay, Safety note. Auth'd: all sections including Điểm mạnh, Điều cần để ý |
| Login CTA | None | Locked card with "Đăng nhập để xem thêm" button; on failure, shows "Tính năng đăng nhập sẽ khả dụng khi cấu hình tài khoản hoàn tất." |

### Flow

```
Guest enters birth info
  → API call (no token) to POST /api/v1/lap-la-so/generate
    → Success: show API preview with source badge "Bản xem trước từ Ask My Why"
    → Failure: fall back to local preview with source badge "Bản xem trước phản tư · offline"
  → Locked CTA card: "Đăng nhập để mở bản phân tích đầy đủ"
    → User taps login → OIDC redirect → on failure show gentle message
```

```
Authenticated user enters birth info
  → API call (with Bearer token) to POST /api/v1/lap-la-so/generate
    → Success: show full result with source badge "Lá số đầy đủ"
    → Failure: fall back to local (should not happen in production)
```

## Files Changed

- `lib/features/composite_chart/presentation/result_screen.dart` — rewritten `_load()` flow, `_buildBody()` sections, added `_lockedCtaCard()`, `_sourceBadge()`

## Validation

- `flutter analyze` — 0 errors (pre-existing warnings only)
- `flutter build apk --debug` — ✓
- `flutter build web` — ✓

## Key Decisions

- `AuthState` is now only used for display gating, not API gating. The API call no longer requires `canCallApi`.
- Guest mode is the primary path; login is promoted as a value unlock, not a requirement.
- OIDC login attempt handles the known redirect URI blocking gracefully — if login fails, a gentle non-blocking message is shown instead of an error.
- No changes to `CompositeChartResult` model (no new fields needed — the display logic lives in the widget state).

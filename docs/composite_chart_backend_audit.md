# Composite Chart Backend Audit

## Endpoint Found

`POST /api/v1/lap-la-so/generate`

## Auth
`optionalOIDC` — guest-accessible (free tier). No JWT required for basic usage.

## Request
```json
{
  "name": "Nguyễn Văn A",
  "birth_date": "1990-06-15",
  "birth_hour": 10,
  "birth_minute": 30,
  "gender": "nam",
  "phone_number": "0912345678",
  "spread_id": "three-card",
  "question": "Sự nghiệp năm nay thế nào?",
  "seed": 42,
  "daily_date": "2026-06-05"
}
```

All fields optional. Backend skips modules if input missing.

## Response
Full composite chart with `raw.profile`, `raw.horoscope`, `raw.battu`, `raw.tuvi`, `raw.sim`, `raw.tarot`, `raw.themes`, `raw.overview`, etc.

## Flutter Integration

| Item | Status |
|------|--------|
| Can call now (production) | ✅ `POST https://askmywhy.com/api/v1/lap-la-so/generate` |
| No auth required | ✅ Guest-accessible |
| Flutter service created | ✅ `CompositeChartApiService` |
| Local fallback | ✅ `LocalChartUseCase` when API unavailable |
| Auth gating | ✅ `canCallApi` → backend, else local |
| Safety copy | ✅ On every result |

## Reading Types for Topics
Not applicable — lap-la-so is a unified chart, not topic-based.

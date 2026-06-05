# Post Navigation QA Report

## Summary
Full navigation audit after Reflect hub restructure, Settings sync, and API flow changes. All routes verified.

## Tab Navigation

| Tab | Label | Route | Status |
|-----|-------|-------|--------|
| 0 | Hôm nay | `/home` (stays on Today) | ✅ |
| 1 | Khám phá | `/reflect-hub` → ReflectHubScreen | ✅ |
| 2 | Calm | `/calm/breathing` → BreathingScreen | ✅ |
| 3 | Insight | `/insight` → WeeklyInsightScreen | ✅ |
| 4 | Cá nhân | `/profile` → ProfileScreen | ✅ |

## Khám phá Hub Routes

| Card | Route | Target | Status |
|------|-------|--------|--------|
| Thấu hiểu kết nối | `/relationship-reflection` | RelationshipReflectionScreen | ✅ |
| Tarot theo chủ đề | `/tarot-topics` | TarotTopicsScreen | ✅ |
| Lá số tổng hợp | `/composite-chart` | CompositeChartEntryScreen | ✅ |

## Back/Close Navigation

| Screen | Close button | Status |
|--------|-------------|--------|
| ReflectHubScreen | `context.pop()` via close icon | ✅ |
| SettingsScreen | `context.pop()` via close icon | ✅ |
| ProfileScreen | `context.pop()` via close icon | ✅ |
| TarotTopicsScreen | `context.pop()` via close icon | ✅ |
| TarotTopicReadingScreen | `context.pop()` via close icon | ✅ |
| DailyTarotScreen | `context.pop()` via close icon | ✅ |
| CompositeChartEntryScreen | `context.pop()` via close icon | ✅ |
| RelationshipReflectionScreen | `context.pop()` (2 places: close + done) | ✅ |
| BreathingScreen | `context.pop()` (close + after complete) | ✅ |
| GroundingScreen | `context.pop()` | ✅ |
| BodyScanScreen | `context.pop()` | ✅ |

## Today Screen

| Element | Location | Status |
|---------|----------|--------|
| Mood check-in (WarmLunarHeroCard) | `_ritualCTA` | ✅ |
| Mở thông điệp hôm nay → `/daily-reading` | `_ritualCTA` (before check-in) | ✅ |
| 3-step ritual | `_cleanRitualSteps` (after check-in) | ✅ |
| Thông điệp hôm nay → `/daily-reading` | `_dailyPreview` (after check-in) | ✅ |
| Extra cards (relationship/tarot/composite) | Removed | ✅ |

## Feature Flows

### Composite Chart (Lá số tổng hợp)
- API always called first (no `canCallApi` gate) ✅
- Guest: preview sections + login CTA ✅
- Authenticated: full result ✅
- Local fallback on API failure ✅
- Source badges: 3 states ✅

### Tarot Topics
- API always called first (no `canCallApi` gate) ✅
- `apiWithFallback` → `TopicReadingUseCase` for local ✅
- Microcopy updated ✅

### Daily Tarot
- API always called first (no `canCallApi` gate) ✅
- `apiWithFallback` → `_TarotPool` for local ✅

### Relationship Reflection
- History loaded from `ReflectionHistoryStore.latest()` ✅
- History entry saves on completion ✅
- Close/done buttons present ✅

## Settings

| Section | Status |
|---------|--------|
| Birth profile (hiển thị + chỉnh sửa) | ✅ |
| Cảm biến & Âm thanh (Warm Lunar UI) | ✅ |
| Nhắc nhở | ✅ |
| Disclaimer | ✅ |

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Notes
- `AppConfig.baseUrl` defaults to `https://askmywhy.com` (production) — no flag needed
- `BirthInputScreen` has 2 modes: normal → "Lập lá số", settings → "Lưu" + pop
- All API calls use `ApiClient` with correct `/api/v1/` paths — no double prefix

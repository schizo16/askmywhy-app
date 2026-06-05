# Post Journal Full App QA Report

## Summary

Full app QA after adding Nhật ký phản tư (Reflection Journal). All 11 flows verified. 0 critical issues. 1 minor fix applied.

## Routes — All 21 Routes Exist & Reachable

| Route | Screen | Status |
|-------|--------|--------|
| `/onboarding` | OnboardingScreen | ✅ |
| `/home` | TodayScreen | ✅ |
| `/reflect-hub` | ReflectHubScreen | ✅ |
| `/mood-checkin` | MoodCheckinScreen | ✅ |
| `/daily-reading` | DailyTarotScreen | ✅ |
| `/calm` | CalmHubScreen | ✅ |
| `/calm/breathing` | BreathingScreen | ✅ |
| `/calm/grounding` | GroundingScreen | ✅ |
| `/calm/body-scan` | BodyScanScreen | ✅ |
| `/calendar` | MoodCalendarScreen | ✅ |
| `/insight` | WeeklyInsightScreen | ✅ |
| `/profile` | ProfileScreen | ✅ |
| `/settings` | SettingsScreen | ✅ |
| `/settings/sensory` | SensorySettingsScreen | ✅ |
| `/relationship-reflection` | RelationshipReflectionScreen | ✅ |
| `/tarot-topics` | TarotTopicsScreen | ✅ |
| `/tarot-topics/reading` | TarotTopicReadingScreen | ✅ |
| `/composite-chart` | CompositeChartEntryScreen | ✅ |
| `/composite-chart/input` | BirthInputScreen | ✅ |
| `/composite-chart/result` | CompositeChartResultScreen | ✅ |
| `/journal` | JournalHomeScreen | ✅ |
| `/journal/new` | JournalEditorScreen | ✅ |
| `/journal/:id` | JournalDetailScreen | ✅ |

## Flow Tests

### 1. Onboarding
- Route: `/onboarding`
- Entry: depends on `isOnboardingComplete + onboarding_state != null` ✅
- Uses: `LocalStorage` directly via `storage` parameter ✅
- Safety: gentle copy, no medical/therapy claims ✅

### 2. Today → Mood Check-in
- WarmLunarHeroCard → `/mood-checkin` ✅
- 3-step ritual → `/mood-checkin` ✅
- Mood store key: `local_mood_checkins` ✅
- No auth gating ✅

### 3. Daily Tarot
- `/daily-reading` → DailyTarotScreen ✅
- Always tries API (`apiWithFallback`), no `canCallApi` gate ✅
- Fallback to `_TarotPool` if API fails ✅
- SafetyNote widget at bottom ✅
- Close button (`context.pop()`) ✅

### 4. Khám phá Hub
| Card | Route | Status |
|------|-------|--------|
| Thấu hiểu kết nối | `/relationship-reflection` | ✅ |
| Tarot theo chủ đề | `/tarot-topics` | ✅ |
| Lá số tổng hợp | `/composite-chart` | ✅ |
| Nhật ký phản tư | `/journal` | ✅ |
| Close button | `context.pop()` | ✅ |

### 5. Relationship Reflection + History
- Topics screen → quiz → result ✅
- History: loaded from `ReflectionHistoryStore.latest()` ✅
- Tappable entries re-show result ✅
- Store key: `reflection_history` ✅
- Safety note on result ✅
- Close + Done buttons ✅

### 6. Tarot Topics
- 4 topics displayed ✅
- Microcopy: "Không phải để dự đoán chắc chắn..." ✅
- API always tried first ✅
- Fallback: `TopicReadingUseCase` ✅
- Safety note on reading ✅

### 7. Lá số tổng hợp
- Entry → input → result ✅
- API always tried (no `canCallApi` gate) ✅
- Guest: preview + login CTA ✅
- Local fallback on API failure ✅
- Source badges: 3 states ✅
- Safety note on every result ✅
- Birth profile store key: `composite_birth_profile` ✅

### 8. Nhật ký phản tư
- Home: entry list, empty state, safety note ✅
- Editor: prompt chips, text area, tags, Lưu lại ✅
- Detail: full body, source, date, delete ✅
- Store key: `journal_entries` (max 100) ✅
- New-entry reloads list (`.then(_load)`) ✅
- Close buttons on all 3 screens ✅

### 9. Calm
- Tab → `/calm/breathing` ✅
- Hub → 3 exercises ✅
- Back/close on all exercises ✅

### 10. Insight
- `/insight` → WeeklyInsightScreen ✅
- `/calendar` → MoodCalendarScreen ✅
- Close buttons present ✅

### 11. Profile / Settings
- Profile: auth + links (settings, privacy, about) ✅
- Settings: Warm Lunar UI ✅
- Settings: birth profile editor (with `extra: 'settings'` fix) ✅
- Sensory: Warm Lunar UI ✅
- Notification toggle + time picker ✅

## Safety Copy Audit

| Feature | Safety Copy | Status |
|---------|-------------|--------|
| Daily Tarot | SafetyNote widget | ✅ |
| Tarot Topic | "Đây là một góc nhìn... không phải lời tiên tri" | ✅ |
| Composite Chart | "không phải kết luận chắc chắn về tương lai" | ✅ |
| Relationship | "không phải kết luận chắc chắn về bạn" | ✅ |
| Journal | "không thay thế tư vấn tâm lý" | ✅ |

No deterministic fate claims found ✅

## Local Storage Keys — No Conflicts

| Key | Feature | Status |
|-----|---------|--------|
| `journal_entries` | Journal | ✅ unique |
| `composite_birth_profile` | Composite chart | ✅ unique |
| `reflection_history` | Relationship | ✅ unique |
| `local_mood_checkins` | Mood check-in | ✅ unique |
| `setting_*` | Settings | ✅ namespaced |

## Issues Found & Fixed

| Severity | Issue | Fix |
|----------|-------|-----|
| **Minor** | Settings "Chỉnh sửa thông tin sinh" didn't pass `extra: 'settings'` | Added `extra: 'settings'` so birth input screen saves-and-pops instead of navigating to result |

No critical/major issues found.

## Pre-existing Observations (not fixed — UI only, not Critical)

- Calm hub screen (`_CalmHubScreen`) uses Material `Card`/`ListTile` with old theme, not Warm Lunar
- Some unused imports remain (`design_radius.dart` in birth_input, entry screens)
- `flutter analyze` shows info-level hints only (prefer_const_constructors)

## Build Result

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors (info-level hints only) |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

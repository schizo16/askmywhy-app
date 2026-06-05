# Backend Product Gap Audit — Ask My Why

> **Auditor:** Flutter App Backend Engineer
> **Date:** 2026-06-05
> **Goal:** Identify gaps between Flutter app needs and existing backend APIs.
> **No code changes in this task.**

---

## 1. Backend Overview

| Attribute | Value |
|-----------|-------|
| **Language** | Go (Golang) |
| **Router** | `gorilla/mux` |
| **Architecture** | Clean-ish: `delivery/http` → `usecase` → `domain`/`repository` |
| **Auth** | OIDC (Genoract JWT verification) + legacy HS256 JWT |
| **Database** | MySQL (optional — app works without DB) |
| **AI** | Groq/OpenRouter (optional — tarot AI, mascot) |
| **Response format** | `{"success": true/false, "data": {...}, "error": "...", "timestamp": "..."}` |
| **Error format** | `{"success": false, "error": "Vietnamese message"}` |
| **Port** | `8080` |
| **OIDC Issuer** | `https://accounts.genoract.com` |

### Auth Model
- Frontend obtains `id_token` directly from Genoract
- Backend verifies JWT signature via JWKS (EdDSA/Ed25519)
- Protected endpoints use `OIDCAuthMiddleware`
- Some endpoints use `OptionalOIDCAuthMiddleware` (guest-accessible, better when auth available)
- Guest endpoints: tarot, daily recommendation, knowledge, assets

---

## 2. Existing APIs

| Feature | Endpoint | Method | Auth | Flutter Usage |
|---------|----------|--------|------|-------------|
| **User Profile** | `/api/v1/users/profile` | GET | 🔒 OIDC | Profile screen (local fallback) |
| **Update Birth Info** | `/api/v1/users/profile/update-birth-info` | POST | 🔒 OIDC | Onboarding birth info (local fallback) |
| **Tarot Daily Card** | `/api/v1/tarot/daily-card` | GET | Optional | Today screen daily reading |
| **Tarot Spreads** | `/api/v1/tarot/spreads` | GET | Public | — |
| **Tarot Reading** | `/api/v1/tarot/reading` | POST | Optional | Tarot reading screen |
| **Tarot Save Reading** | `/api/v1/tarot/reading/save` | POST | 🔒 OIDC | — |
| **Tarot History** | `/api/v1/tarot/history` | GET | 🔒 OIDC | — |
| **Tarot Cards** | `/api/v1/tarot/cards` | GET | Public | — |
| **Tử Vi Cast** | `/api/v1/tuvi/cast` | POST | Optional | Horoscope (not yet implemented) |
| **Tử Vi Interpret** | `/api/v1/tuvi/interpret` | POST | 🔒 OIDC | — |
| **Bát Tự Analyze** | `/api/v1/battu/analyze` | POST | Optional | Horoscope (not yet implemented) |
| **Bát Tự Auspicious** | `/api/v1/battu/auspicious-dates` | GET | Optional | — |
| **Bát Tự Luck Cycles** | `/api/v1/battu/luck-cycles` | GET | Optional | — |
| **Lá Số Generate** | `/api/v1/lap-la-so/generate` | POST | Optional | — |
| **Daily Recommendation** | `/api/v1/daily-recommendation` | GET | Optional | Today screen (not yet integrated) |
| **Daily Weekly** | `/api/v1/daily-recommendation/weekly` | GET | Optional | Weekly insight (not yet integrated) |
| **Attendance Check-in** | `/api/v1/attendance/check-in` | POST | 🔒 OIDC | Streak sync |
| **Attendance Streak** | `/api/v1/attendance/streak` | GET | 🔒 OIDC | Streak display |
| **Profiling Mood** | `/api/v1/profiling/mood` | POST | 🔒 OIDC | Mood sync |
| **Profiling Segment** | `/api/v1/profiling/segment` | GET | 🔒 OIDC | — |
| **Readings Generate** | `/api/v1/readings/generate` | POST | 🔒 OIDC | — |
| **Readings History** | `/api/v1/readings` | GET | 🔒 OIDC | — |
| **Knowledge List** | `/api/v1/knowledge` | GET | Public | — |
| **I Ching Cast** | `/api/v1/iching/cast` | POST | Optional | — |
| **Love Language Result** | `/api/v1/love-language/result` | POST | Optional | — |
| **Compatibility Analyze** | `/api/v1/compatibility/analyze` | POST | Optional | — |
| **Health Cycles** | `/api/v1/health/cycles` | POST/GET | 🔒 OIDC | — |
| **Health Prediction** | `/api/v1/health/prediction` | GET | 🔒 OIDC | — |
| **Weather Advice** | `/api/v1/weather/advice` | POST | Optional | — |
| **Game Scores** | `/api/v1/games/scores` | POST | 🔒 OIDC | — |

---

## 3. Flutter App Needs vs Backend Reality

| App Feature | App Needs | Backend Status | Gap | Priority |
|-------------|-----------|---------------|-----|----------|
| **OIDC Auth** | Login/logout, token attach, session restore | ✅ All middleware ready. Redirect URI must be registered at Genoract. | Register `com.genoract.askmywhy://callback` in Genoract client. | P0 |
| **User Profile** | `GET /api/v1/users/profile` → show name, email | ✅ Exists, 🔒 auth. | Needs OIDC login to work first. | P0 |
| **Birth Info** | Save birth_date, birth_time, gender from onboarding | ✅ `POST /api/v1/users/profile/update-birth-info` exists, 🔒 auth. | Needs OIDC login. | P0 |
| **Tarot Daily Card** | Daily card with mood context | ✅ `GET /api/v1/tarot/daily-card` exists, optional auth. | No mood context param. App handles mood context locally. | P1 |
| **Tarot Reading** | Reading with cards, positions, meanings | ✅ `POST /api/v1/tarot/reading` exists, optional auth. | App uses local pool. No mood param yet. | P1 |
| **Mood Check-in** | Save mood + reason_tags + note + recommendation | ❌ `POST /api/v1/profiling/mood` exists but: 🔒 auth, no reason_tags, no recommendation response, minimal fields. | **Major gap.** Need dedicated mood check-in API with: mood enum, reason_tags[], note, return recommendation. | P1 |
| **Mood History** | List check-ins by user for calendar | ❌ **Does not exist.** No `GET /api/v1/mood/history` or similar. | Need new endpoint. | P2 |
| **Mood Calendar** | Mood data by month | ❌ **Does not exist.** No aggregation endpoint. | Need new endpoint or use mood history client-side. | P2 |
| **Weekly Insight** | Aggregated mood stats + copy | ❌ **Does not exist.** `GET /api/v1/daily-recommendation/weekly` returns horoscope data, not mood insight. | Need new `GET /api/v1/mood/insights/weekly` endpoint. | P2 |
| **Attendance/Streak** | Check-in, get streak | ✅ `POST /api/v1/attendance/check-in` and `GET /api/v1/attendance/streak` exist, 🔒 auth. | Needs OIDC login. | P1 |
| **Tử Vi Cast** | Birth chart | ✅ `POST /api/v1/tuvi/cast` exists, optional auth. | App doesn't have horoscope screen yet. | P3 |
| **Bát Tự Analyze** | BaZi chart analysis | ✅ `POST /api/v1/battu/analyze` exists, optional auth. | App doesn't have horoscope screen yet. | P3 |
| **Reading History** | User's past readings | ✅ `GET /api/v1/tarot/history` exists, 🔒 auth. | Needs OIDC login. | P2 |
| **Local-first Sync** | Sync local data to backend when auth available | ❌ **No sync endpoint** for mood check-ins, calendar data, or insight. | Need batch sync endpoint. | P3 |
| **Daily Recommendation** | Today's advice for home screen | ✅ `GET /api/v1/daily-recommendation` exists, optional auth. | Not yet integrated in Flutter. | P2 |

---

## 4. Missing APIs (Proposed)

### 4.1 `POST /api/v1/mood/check-in` — Dedicated Mood Check-in

**Current problem:** `POST /api/v1/profiling/mood` is for user segmentation, not mood tracking. It has no `reason_tags` field and returns no recommendation.

**Proposed request:**
```json
{
  "mood": "stressed",
  "reason_tags": ["workStudy", "sleep"],
  "note": "Hôm nay hơi mệt",
  "local_time": "2026-06-05T21:30:00+07:00"
}
```

**Proposed response:**
```json
{
  "checkin_id": "uuid",
  "predicted_state": "stress",
  "stress_level": 72,
  "energy_level": "low",
  "recommended_module": "breathing",
  "module_duration_seconds": 60,
  "soundscape": "rain",
  "haptic_pattern": "slow_breathing",
  "visual_theme": "calm_dark",
  "reflection_prompt": "...",
  "suggested_action": "..."
}
```

**Auth:** Optional (guest can check in anonymously, auth links to user).

### 4.2 `GET /api/v1/mood/history` — Mood History

**Proposed query:**
```
?from=2026-05-01&to=2026-06-05&limit=50
```

**Proposed response:**
```json
{
  "checkins": [ { ... same as check-in response ... } ],
  "total": 42
}
```

**Auth:** 🔒 OIDC (for authenticated users). Guest: return empty.

### 4.3 `GET /api/v1/mood/insights/weekly` — Weekly Mood Insight

**Proposed response:**
```json
{
  "week_range": "2026-05-30_to_2026-06-05",
  "checkin_count": 4,
  "dominant_mood": "stressed",
  "top_reason_tags": ["workStudy", "sleep"],
  "avg_stress_level": 65,
  "dominant_state": "stress",
  "summary": "Tuần này bạn đã lắng nghe mình 4 lần..."
}
```

**Auth:** 🔒 OIDC. Guest: return empty/sample.

### 4.4 `POST /api/v1/mood/sync` — Local-first Batch Sync

**Purpose:** Sync local mood data from guest mode to backend after login.

**Proposed request:**
```json
{
  "checkins": [ { ... }, { ... } ]
}
```

**Auth:** 🔒 OIDC.

### 4.5 `POST /api/v1/tarot/daily-card` (extend with mood param)

**Proposed additional optional field:**
```
?mood=stressed
```

Backend uses mood to adjust reflection tone in the daily card response. Currently the daily card is fixed per user+date.

---

## 5. Data Model Proposals

### `user_profiles` (exists in backend)
| Field | Type | Notes |
|-------|------|-------|
| id | uint64 | PK |
| genoract_id | string | Unique from OIDC |
| email | string | |
| name | string | |
| display_name | string | From onboarding nickname |
| created_at | timestamp | |

### `birth_profiles` (exists as part of user profile)
| Field | Type | Notes |
|-------|------|-------|
| user_id | uint64 | FK → user_profiles |
| birth_date | date | |
| birth_time | time | |
| gender | string | "nam"/"nữ"/"khác" |
| birth_place | string | |
| edit_count | int | Limit edits |

### `mood_checkins` (proposed — new table)
| Field | Type | Notes |
|-------|------|-------|
| id | uint64 | PK |
| user_id | uint64 | FK → user_profiles (nullable for guest) |
| guest_id | string | Anonymous identifier |
| mood | enum | happy/peaceful/neutral/tired/anxious/stressed/sad/angry/empty/unmotivated |
| reason_tags | JSON | Array of reason tag enums |
| note | text | |
| predicted_state | string | From rule engine |
| stress_level | int | 0-100 |
| energy_level | string | low/medium/high |
| recommended_module | string | breathing/grounding/body_scan/reflection |
| local_time | datetime | User's local time |
| created_at | datetime | Server time |

### `daily_readings` (proposed — extends tarot_history)
| Field | Type | Notes |
|-------|------|-------|
| id | uint64 | PK |
| user_id | uint64 | FK → user_profiles |
| card_id | string | Tarot card ID |
| orientation | string | upright/reversed |
| mood_context | string | User's mood when reading |
| reflection_note | text | User's journal entry |
| created_at | datetime | |

### `weekly_insights` (proposed — cached aggregation)
| Field | Type | Notes |
|-------|------|-------|
| id | uint64 | PK |
| user_id | uint64 | FK |
| week_start | date | |
| dominant_mood | string | |
| top_reason_tags | JSON | |
| avg_stress_level | int | |
| checkin_count | int | |
| summary | text | Generated copy |
| created_at | datetime | |

### `attendance_logs` (exists in backend)
| Field | Type | Notes |
|-------|------|-------|
| id | uint64 | PK |
| user_id | uint64 | FK |
| checkin_date | date | Unique per day |
| streak_count | int | Calculated |
| total_days | int | |
| created_at | datetime | |

---

## 6. Priority Roadmap

### BE Sprint 1: Mood Check-in API
- Create `POST /api/v1/mood/check-in` endpoint
- Define `mood_checkins` table
- Support mood enum, reason_tags, note
- Return recommendation (can be rule-based on backend or accept from client)
- Auth: optional (guest OK, better when auth)
- **Unlocks:** App mood sync, backend-backed recommendations

### BE Sprint 2: Mood History + Calendar + Weekly Insight
- Create `GET /api/v1/mood/history` endpoint
- Create `GET /api/v1/mood/insights/weekly` endpoint
- Implement aggregation logic for dominant mood, top tags, avg stress
- Generate summary copy (can mirror Flutter's `LocalInsightGenerator`)
- **Unlocks:** Server-side calendar data, insight for authenticated users

### BE Sprint 3: Reading History
- Verify existing `GET /api/v1/tarot/history` works correctly
- Extend with mood_context field in `tarot_history` table
- Add `POST /api/v1/tarot/daily-card` mood param
- **Unlocks:** Tarot mood context from backend

### BE Sprint 4: Profile + Birth Info Sync
- Verify `GET /api/v1/users/profile` and `POST /api/v1/users/profile/update-birth-info`
- Add `display_name`, `goals`, `preferred_support` fields from onboarding
- Add `POST /api/v1/mood/sync` for batch guest data migration
- **Unlocks:** Full profile sync, guest data migration on login

### BE Sprint 5: Attendance Polish
- Verify `POST /api/v1/attendance/check-in` works with OIDC auth
- Connect check-in from mood submit
- Return streak milestone info for client display
- **Unlocks:** Server-side streak, milestone rewards

### BE Sprint 6: Tử Vi / Bát Tự Polish
- Verify existing endpoints work correctly with optional auth
- Add Flutter horoscope screen integration
- **Unlocks:** Full horoscope feature in app

---

## 7. Summary of Critical Gaps

| Gap | Impact | Urgency |
|-----|--------|---------|
| Redirect URI not registered at Genoract | App cannot login | 🔴 P0 |
| No dedicated mood check-in API | Mood data stays local only | 🔴 P1 |
| Mood history/insight APIs missing | Calendar/insight stay local only | 🟠 P2 |
| Profile/birth info APIs require auth | Profile stays local until login | 🟠 P1 |
| Attendance APIs require auth | Streak stays local until login | 🟠 P1 |
| Tarot daily card has no mood param | Mood context is client-side only | 🟡 P2 |
| Local-first sync endpoint missing | Guest data lost on login | 🟡 P3 |

# Backend Gap List

| Feature | Backend status | Existing endpoint | Flutter handling | Status |
|---|---|---|---|---|
| **Tarot daily card** | Exists | `GET /api/v1/tarot/daily-card` (optional auth) | API-first with local fallback | ✅ Connected |
| **Tarot reading** | Exists | `POST /api/v1/tarot/reading` (optional auth) | API-ready, currently local mock | ✅ Service ready |
| **Mood check-in** | Partially exists | `POST /api/v1/profiling/mood` (🔒 auth) | Local-first + attendance sync attempt | ✅ Local + sync |
| **User profile** | Exists | `GET /api/v1/users/profile` (🔒 auth) | Service created, falls back to local (no auth yet) | ⚠️ Service ready |
| **Update birth info** | Exists | `POST /api/v1/users/profile/update-birth-info` (🔒 auth) | Service created, needs auth | ⚠️ Service ready |
| **Attendance/streak** | Exists | `POST /api/v1/attendance/check-in` (🔒 auth) | Sync attempted after mood check-in | ⚠️ Service ready |
| **Mood calendar** | Missing | None | Local aggregation from `LocalMoodStore` | ✅ Local |
| **Weekly insight** | Missing | None | Local aggregation from check-ins | ✅ Local |
| **Calm presets/modules** | Missing | None | Fully local | ✅ Local |
| **User preferences** | Missing | None | Local storage | ✅ Local |
| **Onboarding state** | Missing | None | Local storage | ✅ Local |
| **Daily recommendation** | Exists | `GET /api/v1/daily-recommendation` (optional) | Not yet integrated | 🔴 Pending |
| **Reading history** | Exists | `GET /api/v1/tarot/history` (🔒 auth) | Not yet integrated | 🔴 Pending |

## Priority Summary

### ✅ Connected to backend (try API first, local fallback):
- Tarot daily card
- Attendance check-in (silent sync)

### ⚠️ Service created, waiting for auth:
- Profile
- Birth info update
- Attendance/streak read

### ✅ Local-only (no backend needed):
- Calm modules
- Mood storage/calendar/insight
- Sensory settings
- Onboarding
- Tarot mood context layer

### 🔴 Backend exists but not yet integrated:
- Daily recommendation
- Tarot reading history
- Profiling mood
- Knowledge base

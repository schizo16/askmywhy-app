# Mock vs Real API Status

## Local-First Features (no backend needed)

| Feature | How it works | Status |
|---------|-------------|--------|
| Onboarding | LocalStorage JSON | ✅ Real local data |
| Mood check-in | LocalStorage JSON list | ✅ Real local data |
| Mood calendar | Aggregates from local check-ins | ✅ Real local data |
| Weekly insight | `LocalInsightGenerator` from local data | ✅ Real local data |
| Streak | Calculated from local check-in dates | ✅ Real local data |
| Sensory settings | `LocalStorage` bool/string | ✅ Real local data |
| Profile info | Reads `onboarding_state` from LocalStorage | ✅ Real local data |
| Calm modules | Fully local | ✅ Real local data |

## Connected to Backend (try API first, fall back to local)

| Feature | API | Auth | Fallback |
|---------|-----|------|----------|
| Tarot daily card | `GET /api/v1/tarot/daily-card` | Optional | Local 6-card pool |
| Tarot reading | `POST /api/v1/tarot/reading` | Optional | Local randomized |
| Attendance check-in | `POST /api/v1/attendance/check-in` | 🔒 Required | Silent skip |

## Service Layer Created (awaiting auth)

| Feature | API | Fallback |
|---------|-----|----------|
| Profile | `GET /api/v1/users/profile` | Local onboarding data |
| Birth info | `POST /api/v1/users/profile/update-birth-info` | Local-only |
| Streak read | `GET /api/v1/attendance/streak` | Local streak calc |

## Still Mock/Pending

| Feature | Current | Why |
|---------|---------|-----|
| Tarot card pool | 6 local cards | Falls back when API unavailable |
| Daily recommendation | Not implemented | Awaiting integration |
| Reading history | Not implemented | Requires auth |
| Horoscope/Tử Vi | Not implemented | Needs dedicated screen |
| BaZi/Bát Tự | Not implemented | Needs dedicated screen |

## Key Principle
All features work without backend. Static mock is only used where no local data exists (tarot cards). Calendar, insight, and streak NEVER show fake data.

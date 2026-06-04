# API Contract From Backend

## Backend Source
https://git.genoract.com/genoract/askmywhy.com-api/src/branch/production

## Framework
- **Language:** Go (Golang)
- **Router:** gorilla/mux
- **Architecture:** Clean-ish (delivery/http → usecase → domain/repository)
- **Database:** MySQL (optional — app works without DB)
- **Auth:** OIDC (Genoract) JWT Bearer + legacy HS256 JWT
- **AI:** OpenRouter/Groq/Ollama (optional — for AI-enhanced readings)

## Auth
- **Method:** `Authorization: Bearer <JWT_TOKEN>`
- **OIDC Provider:** Genoract (accounts.genoract.com)
- **OIDC Flow:** Frontend obtains token from Genoract → sends to backend
- **Most endpoints:** guest-accessible (optional auth). Auth enables history saving + personalized seeding.
- **Protected endpoints (🔒):** require valid JWT
- **Optional auth:** if token present, backend uses it for personalization; if absent, still returns results

## Base URL / Environment
| Environment | URL |
|---|---|
| Production | `https://api.askmewhy.com` |
| Staging | `https://staging-api.askmewhy.com` |
| Local dev | `http://localhost:8080` |

## Response Envelope (99% endpoints)
**Success:**
```json
{
  "success": true,
  "data": { ... },
  "message": "optional",
  "timestamp": "2026-05-22T10:30:00Z"
}
```
**Error:**
```json
{
  "success": false,
  "error": "Thông điệp lỗi (tiếng Việt)",
  "timestamp": "2026-05-22T10:30:00Z"
}
```

## Status Codes
| Code | Meaning |
|---|---|
| 200 | OK |
| 400 | Bad request |
| 401 | Unauthorized |
| 404 | Not found |
| 429 | Rate limited |
| 500 | Server error |
| 503 | Service unavailable |

## ID Format
All IDs are **strings** in JSON (uint64 > 2^53 safe for JS/Flutter).

## Existing Endpoints

### 1. User & Auth

#### Get Profile
- **Method:** GET
- **Path:** `/api/v1/users/profile`
- **Auth:** 🔒 JWT required
- **Response:**
```json
{
  "success": true,
  "data": {
    "user": { "id": 123, "email": "...", "name": "...", "created_at": "..." },
    "birth_info": {
      "birth_date": "1990-06-15",
      "birth_time": "10:30",
      "gender": "nam",
      "phone_number": "0912345678",
      "edit_count": 1
    }
  }
}
```
- **Used by Flutter feature:** Profile, Onboarding (birth info step)

#### Update Birth Info
- **Method:** POST
- **Path:** `/api/v1/users/profile/update-birth-info`
- **Auth:** 🔒 JWT required
- **Request:**
```json
{
  "birth_date": "1990-06-15",
  "birth_time": "10:30",
  "gender": "nam",
  "phone_number": "0912345678"
}
```
- **Used by Flutter feature:** Onboarding, Profile settings

---

### 2. Tarot

#### Get Daily Card
- **Method:** GET
- **Path:** `/api/v1/tarot/daily-card`
- **Auth:** optional (JWT for seeded-by-userID)
- **Response:**
```json
{
  "success": true,
  "data": {
    "date": "2026-05-22",
    "card": {
      "id": "the-star", "name": "The Star", "name_vi": "Ngôi Sao",
      "number": 17, "arcana": "major", "suit": "",
      "upright": "Hy vọng, niềm tin, sự chữa lành...",
      "reversed": "Mất hy vọng, hoài nghi...",
      "keywords": ["Hy vọng", "Niềm tin", "Chữa lành"],
      "keywords_reversed": ["Mất hy vọng", "Hoài nghi"],
      "advice": "...",
      "image_url": "/api/v1/tarot/images/17-TheStar.png"
    },
    "orientation": "upright",
    "orientation_vi": "xuôi",
    "meaning": "Hy vọng, niềm tin...",
    "advice": "...",
    "reflection_prompt": "Lá Ngôi Sao mời bạn suy ngẫm...",
    "affirmation": "Hôm nay tôi mang theo năng lượng hy vọng.",
    "created_at": "2026-05-22T10:30:00Z"
  }
}
```
- **Used by Flutter feature:** Today screen Daily Reading card, DailyReadingScreen

#### Get Spreads
- **Method:** GET
- **Path:** `/api/v1/tarot/spreads`
- **Auth:** public
- **Response:** `{ "success": true, "data": [ { "id": "single", "name_vi": "Rút 1 Lá", ... } ] }`
- **Used by Flutter feature:** Tarot reading flow

#### Get Questions
- **Method:** GET
- **Path:** `/api/v1/tarot/questions`
- **Auth:** public
- **Used by Flutter feature:** Tarot reading flow (suggested questions)

#### List Cards
- **Method:** GET
- **Path:** `/api/v1/tarot/cards`
- **Auth:** public
- **Used by Flutter feature:** Tarot card gallery/reference

#### Get Card Detail
- **Method:** GET
- **Path:** `/api/v1/tarot/cards/{id}`
- **Auth:** public
- **Used by Flutter feature:** Tarot card detail

#### Perform Reading
- **Method:** POST
- **Path:** `/api/v1/tarot/reading`
- **Auth:** optional
- **Request:**
```json
{
  "spread_id": "three-card",
  "question": "Sự nghiệp năm nay?",
  "category": "career",
  "user_id": 123
}
```
- **Response:** Cards array with positions, orientations, meanings + next_question
- **Used by Flutter feature:** Tarot reflection screen

#### Save Reading
- **Method:** POST
- **Path:** `/api/v1/tarot/reading/save`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** Saving tarot readings

#### Get Reading History
- **Method:** GET
- **Path:** `/api/v1/tarot/history`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** Reading history

#### Get Card Image
- **Method:** GET
- **Path:** `/api/v1/tarot/cards/{id}/image`
- **Auth:** public
- **Used by Flutter feature:** Displaying tarot card images

#### Serve Image
- **Method:** GET
- **Path:** `/api/v1/tarot/images/{filename}`
- **Auth:** public
- **Used by Flutter feature:** Static tarot images

---

### 3. Daily Recommendation

#### Get Daily Recommendation
- **Method:** GET
- **Path:** `/api/v1/daily-recommendation`
- **Auth:** optional
- **Response:**
```json
{
  "success": true,
  "data": {
    "date": "2026-05-22",
    "lunar_date": "2026/04/06",
    "zodiac_day": "Ngọ",
    "conflict_day": false,
    "should_do": ["Khởi sự", "Ký kết hợp đồng"],
    "should_avoid": ["Đào đất", "Cãi nhau"],
    "advice_summary": "Ngày Hoàng Đạo — thuận lợi cho..."
  }
}
```
- **Used by Flutter feature:** Today screen (daily advice)

#### Get Weekly Horoscope
- **Method:** GET
- **Path:** `/api/v1/daily-recommendation/weekly`
- **Auth:** optional
- **Params:** `?birth_year=&gender=&offset=`
- **Used by Flutter feature:** Weekly insight

#### Get Personalized Advice
- **Method:** GET
- **Path:** `/api/v1/daily-recommendation/personalized`
- **Auth:** optional
- **Params:** `?birth_year=&gender=&birth_date=`
- **Used by Flutter feature:** Today screen personalization

---

### 4. Attendance/Streak

#### Check In
- **Method:** POST
- **Path:** `/api/v1/attendance/check-in`
- **Auth:** 🔒 JWT required
- **Response:** Streak info, milestones, rewards
- **Used by Flutter feature:** Daily check-in streak

#### Get Streak
- **Method:** GET
- **Path:** `/api/v1/attendance/streak`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** Streak display on Today screen

#### Get Points
- **Method:** GET
- **Path:** `/api/v1/attendance/points`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** Points/tier display

---

### 5. Laplaso (Unified Chart)

#### Generate Lap La So
- **Method:** POST
- **Path:** `/api/v1/lap-la-so/generate`
- **Auth:** optional
- **Request:**
```json
{
  "name": "...",
  "birth_date": "1990-06-15",
  "birth_hour": 10,
  "birth_minute": 30,
  "gender": "nam",
  "phone_number": "...",
  "spread_id": "three-card",
  "question": "...",
  "seed": 42,
  "daily_date": "2026-05-22"
}
```
- **Response:** Comprehensive chart with themes, overview, insights (see API_SPEC.md)
- **Used by Flutter feature:** Horoscope/birth chart screen

---

### 6. Battu (BaZi)

#### Analyze
- **Method:** POST
- **Path:** `/api/v1/battu/analyze`
- **Auth:** optional
- **Request:** `{ "birth_date": "1990-06-15", "birth_hour": 10, "gender": "nam" }`
- **Used by Flutter feature:** Birth chart detail

#### Auspicious Dates
- **Method:** GET
- **Path:** `/api/v1/battu/auspicious-dates?days=30`
- **Auth:** optional
- **Used by Flutter feature:** Calendar view

---

### 7. Tử Vi

#### Cast Chart
- **Method:** POST
- **Path:** `/api/v1/tuvi/cast`
- **Auth:** optional
- **Request:** `{ "birth_date": "1990-06-15", "birth_time": "10:30", "gender": "male" }`
- **Note:** Gender uses `"male"/"female"` (not `"nam"/"nữ"`)
- **Used by Flutter feature:** Horoscope/tuvi detail

---

### 8. Profiling/Mood

#### Submit Mood
- **Method:** POST
- **Path:** `/api/v1/profiling/mood`
- **Auth:** 🔒 JWT required
- **Request:** `{ "mood": "stressed", "message": "...", "score": 4, "date": "2026-05-29" }`
- **Note:** This is a user profiling/segmentation endpoint, not a dedicated mood check-in
- **Used by Flutter feature:** Mood check-in (if auth available)

#### Get Segment
- **Method:** GET
- **Path:** `/api/v1/profiling/segment?birth_year=1990&gender=nam`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** User insights

---

### 9. Knowledge

#### List Articles
- **Method:** GET
- **Path:** `/api/v1/knowledge?category=...&limit=...`
- **Auth:** public
- **Used by Flutter feature:** Knowledge base

#### Get Article
- **Method:** GET
- **Path:** `/api/v1/knowledge/{id}`
- **Auth:** public
- **Used by Flutter feature:** Article detail

---

### 10. Reading History

#### Generate Reading
- **Method:** POST
- **Path:** `/api/v1/readings/generate`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** General reading

#### Get Readings
- **Method:** GET
- **Path:** `/api/v1/readings`
- **Auth:** 🔒 JWT required
- **Used by Flutter feature:** Reading history

---

### 11. I Ching

#### Cast
- **Method:** POST
- **Path:** `/api/v1/iching/cast`
- **Auth:** optional
- **Used by Flutter feature:** Alternative divination

---

### 12. Compatibility

#### Analyze
- **Method:** POST
- **Path:** `/api/v1/compatibility/analyze`
- **Auth:** optional
- **Used by Flutter feature:** Relationship insight

---

## Existing Tarot APIs
- `/api/v1/tarot/daily-card` — Daily card for reflection
- `/api/v1/tarot/spreads` — Spread types
- `/api/v1/tarot/reading` — Full reading
- `/api/v1/tarot/reading/save` — Save reading (auth)
- `/api/v1/tarot/history` — Reading history (auth)
- `/api/v1/tarot/cards` — All 78 cards
- `/api/v1/tarot/images/{filename}` — Card images

## Existing Horoscope APIs
- `/api/v1/tuvi/cast` — Tử Vi chart
- `/api/v1/battu/analyze` — BaZi chart
- `/api/v1/daily-recommendation` — Daily recommendation
- `/api/v1/daily-recommendation/weekly` — Weekly horoscope
- `/api/v1/lap-la-so/generate` — Unified chart

## Existing User/Profile APIs
- `/api/v1/users/profile` — Get profile (🔒)
- `/api/v1/users/profile/update-birth-info` — Update birth info (🔒)
- `/api/v1/profiles` — Multi-profile management (🔒)

## Notes
1. **Date format:** Send `YYYY-MM-DD` for safety
2. **Gender quirk:** tuvi uses `"male"/"female"`; other modules use `"nam"/"nữ"`
3. **Hour format:** Integer 0-23 (safer than "HH:MM" string)
4. **Auth optional:** Most endpoints work without JWT but don't save history
5. **No dedicated mood check-in endpoint** exists. The product need `POST /mood/check-in` does not exist in the backend. Use `POST /api/v1/profiling/mood` as a workaround, or implement local-first with optional backend sync
6. **No calm/presets endpoint** exists. Must be implemented locally in Flutter
7. **No weekly insight API** exists. Build from `daily-recommendation/weekly` + local aggregation
8. **No mood calendar API** exists. Build locally or from attendance + tarot history

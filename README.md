# Ask My Why — Flutter App

App self-reflection giúp người dùng hiểu cảm xúc, nhìn lại bản thân và chăm sóc tinh thần mỗi ngày thông qua mood check-in, tarot reflection, calm modules và insight cá nhân.

> **Định vị:** Hiểu cảm xúc hôm nay. Tìm ra "vì sao" của chính mình.
> **Không phải:** App bói toán, trị liệu tâm lý, quote động lực đơn giản.

## Cách chạy

### Yêu cầu

- Flutter SDK >= 3.2.0
- Dart SDK >= 3.2.0

### Cài đặt & chạy

```bash
# Clone project
cd askmywhy-demo

# Install dependencies
flutter pub get

# Run on connected device / emulator
flutter run

# Run với production API
flutter run --dart-define=PRODUCTION=true
```

### Backend

Backend production: https://api.askmewhy.com

Backend repo: https://git.genoract.com/genoract/askmywhy.com-api

Nếu chạy backend local:
```bash
# Backend chạy ở http://localhost:8080
# App tự động dùng base URL này ở chế độ debug
```

### Mock mode

Nhiều tính năng dùng local mock khi backend chưa có API. Xem `docs/backend_gap_list.md`.

## Cấu trúc thư mục

```
lib/
  main.dart                    # Entry point
  app/
    app.dart                   # MaterialApp config
    router.dart                # GoRouter routes + TodayScreen
    today_screen.dart          # Main Today tab screen
  core/
    config/
      app_config.dart          # App-wide config
      env.dart                 # Environment helpers
    network/
      api_client.dart          # Dio HTTP client
      api_exception.dart       # Error types
      api_response.dart        # Response wrapper
    storage/
      local_storage.dart       # SharedPrefs + SecureStorage
    theme/
      app_theme.dart           # Light/dark theme
      app_colors.dart          # Color palette
      app_typography.dart      # Lora + Raleway
    utils/
      date_utils.dart          # Date formatting
      result.dart              # Result<T> type
  shared/
    widgets/
      loading_view.dart
      error_view.dart
      empty_view.dart
      app_button.dart
    models/
      paged_response.dart
  features/
    onboarding/                # Onboarding flow (5 steps)
    mood_checkin/               # Mood check-in + rule engine
    tarot/                      # Daily tarot card + reading
    calm/                       # Breathing, Grounding, Body Scan
    insight/                    # Mood calendar + weekly insight
    settings/                   # Sensory settings + app settings
    profile/                    # User profile
    horoscope/                  # Birth chart (placeholder)
```

## Tính năng

### 5 Tab chính

| Tab | Mô tả |
|-----|-------|
| **Hôm nay** | Greeting, mood check-in, daily reading, streak |
| **Reflect** | Journal, tarot theo chủ đề |
| **Calm** | Thở chậm, grounding, body scan |
| **Insight** | Lịch cảm xúc, tổng kết tuần |
| **Cá nhân** | Profile, settings, disclaimer |

### Mood Check-in
- Chọn mood (10 options) + reason tags (10 options)
- Ghi chú không bắt buộc
- Dưới 10 giây
- Rule engine gợi ý calm module phù hợp

### Calm Modules
- **Thở chậm:** 4s hít vào - 2s giữ - 6s thở ra, 5 cycles, animation circle
- **Grounding:** Kỹ thuật 5-4-3-2-1 giác quan
- **Body Scan:** 5 bước thả lỏng cơ thể

### Tarot Reflection
- Lá bài hôm nay (daily card từ backend)
- Ý nghĩa + reflection question
- Affirmation

## Backend API Status

| Endpoint | Status | Ghi chú |
|----------|--------|---------|
| `GET /api/v1/tarot/daily-card` | ✅ Có thật | Dùng real API |
| `POST /api/v1/tarot/reading` | ✅ Có thật | Dùng real API |
| `GET /api/v1/users/profile` | ✅ Có thật (🔒) | Cần JWT |
| `POST /api/v1/profiling/mood` | ⚠️ Có nhưng khác | Dùng cho sync |
| Mood check-in API | ❓ Chưa có | Dùng local + rule engine |
| Calm presets API | ❌ Chưa có | Local mock |
| Weekly insight API | ❌ Chưa có | Local mock |
| Mood calendar API | ❌ Chưa có | Local mock |

Xem chi tiết: `docs/api_contract_from_backend.md` và `docs/backend_gap_list.md`.

## Design System

Áp dụng từ UI/UX Pro Max:
- **Pattern:** App Store Style Landing
- **Style:** Calm, wellness-oriented
- **Primary:** #0891B2 (Cyan-teal), **Secondary:** #059669 (Green)
- **Background:** #ECFEFF, **Text:** #164E63
- **Headings:** Lora (serif), **Body:** Raleway (sans-serif)
- **Key Effects:** Soft gradients, rounded cards, gentle shadows

## Safety Rules

App không:
- Tự nhận là bác sĩ/trị liệu
- Chẩn đoán người dùng
- Phán chắc tương lai
- Dọa người dùng
- Khuyên quyết định tài chính/tình cảm lớn

Luôn có disclaimer phù hợp.

## Known Limitations (Phase 1)

1. Auth OIDC chưa tích hợp — cần `flutter_appauth`
2. Calm modules chưa có audio/haptic thật
3. Streak sync lên backend chưa implement
4. Horoscope/birth chart screen là placeholder
5. Chưa có notification
6. Chưa có persistent theme mode
7. UI chưa có dark mode testing

## Next Steps

1. Tích hợp OIDC auth
2. Push notification
3. Streak tracking với backend
4. Horoscope (tử vi / bát tự) screen
5. Companion/inner guide feature
6. Premium features

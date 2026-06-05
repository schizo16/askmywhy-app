# Demo v1 — Warm Lunar Final Report

## Summary
Ask My Why Demo v1 is ready. Full core loop works in guest mode. Warm Lunar Editorial direction applied consistently. Build passes with zero errors.

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Polish Added (this sprint)
- **Splash screen**: Android launch background now shows warm aubergine (#261D2B) instead of white — no flash
- **Tarot orientation badge**: `DailyReadingVisualCard` now shows "Xuôi"/"Ngược" badge with pearlCTA styling
- **App icon**: Default Flutter icon remains (custom icon requires image asset)

## Screenshots

| # | Screen | File | Size | Verdict |
|---|--------|------|------|---------|
| 1 | Onboarding | `final-01-onboarding.png` | 28K | ✅ Warm Lunar hero |
| 2 | Today | `final-02-today.png` | 52K | ✅ Ritual card + pearl CTA |
| 3 | Mood check-in | `final-03-mood.png` | 41K | ✅ Large mood card + chips |
| 4 | Tarot | `final-04-tarot.png` | 44K | ✅ Warm Lunar card |
| 5 | Calendar | `final-05-calendar.png` | 29K | ✅ Empty state with legend |
| 6 | Insight | `final-06-insight.png` | 45K | ✅ Data shown |
| 7 | Breathing | `final-07-breathing.png` | 28K | ✅ Quiet, minimal |
| 8 | Profile | `final-08-profile.png` | 53K | ✅ Login CTA, warm cards |
| 9 | Settings | `final-09-settings.png` | 49K | ✅ Toggles, reminder time |

## Known Blockers

| Blocker | Status | Impact |
|---------|--------|--------|
| OIDC redirect URI `com.genoract.askmywhy://callback` not registered | ❌ | Auth login unavailable |
| Google Fonts requires internet first run | ⚠️ | Fonts cache after first load |

All other features work in guest mode with local fallback.

## Demo Script (2 minutes)

```
1. Launch app → Onboarding appears (aubergine bg, cream CTA)
2. Tap "Bắt đầu" → Goals screen → select 2 goals
3. "Tiếp tục" → Mood screen → select "Bình thường"
4. "Tiếp tục" → Birth profile → "Bỏ qua"
5. "Lưu" → Support → select "Thở chậm" + "Tarot"
6. "Hoàn tất" → Today screen (ritual card + pearl CTA)
7. Tap "Check-in cảm xúc" → Large mood card
8. Select "Stress" → chips appear → select "Công việc", "Giấc ngủ"
9. "Tiếp tục" → Result → "Cảm ơn bạn đã lắng nghe mình"
10. "Thử bài tập thở" → Breathing → Start → watch circle → Complete
11. Back to Today → 3 ritual steps → tap "Mở bài"
12. Tarot card → tap to reveal → read message + reflection
13. Safety note visible at bottom
14. Bottom nav → Calendar → mood legend preview
15. Bottom nav → Insight → summary
16. Bottom nav → Profile → "Đăng nhập" CTA
17. Settings → Sensory → toggle reminder ON → pick time
```

## Known Weak Areas (post-v1)
- Tarot card missing orientation badge (need to add to DailyReadingVisualCard)
- Calendar/Insight with real data look good but can be enhanced
- Google Fonts loading could be optimized
- No splash screen
- No app icon

## Files (Dart)
Total: ~65 Dart source files across lib/

## GitHub
```
https://github.com/schizo16/askmywhy-app
Branch: main (commit 9dfa0d7)
```

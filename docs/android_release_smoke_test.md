# Android Release Smoke Test Checklist

## Before Test

- [ ] Signed release APK built: `flutter build apk --release`
- [ ] APK file: `build/app/outputs/flutter-apk/app-release.apk`
- [ ] Keystore backed up to secure location
- [ ] `key.properties` backed up (never commit)

## Test Environment

| Item | Value |
|------|-------|
| Device | Android physical (not emulator) |
| Android version | 12+ recommended |
| Network | Wi-Fi (then test offline) |
| Sound | ON |
| Haptic | ON in app settings |

---

## 1. Install & Launch

| Test | Expected | Result |
|------|----------|--------|
| Install APK via `adb install` or file manager | Installs without error | ⬜ |
| Open app | Clean launch, no white flash | ⬜ |
| App icon in launcher | Crescent moon + dot on aubergine | ⬜ |
| Splash screen | Aubergine background | ⬜ |

## 2. Onboarding

| Test | Expected | Result |
|------|----------|--------|
| Onboarding appears on first launch | 5-step flow visible | ⬜ |
| Swipe/go through all steps | Completes without crash | ⬜ |
| Complete onboarding → Today screen | Arrives at Today | ⬜ |

## 3. Today & Mood Check-in

| Test | Expected | Result |
|------|----------|--------|
| Today screen loads | Hero card + mood CTA visible | ⬜ |
| Tap check-in → mood screen | Mood cards + chips appear | ⬜ |
| Select mood + reasons | Chip selection works | ⬜ |
| Submit check-in | Result screen appears, haptic felt | ⬜ |

## 4. Daily Tarot

| Test | Expected | Result |
|------|----------|--------|
| Tap "Mở thông điệp hôm nay" | Card appears face-down | ⬜ |
| Tap to reveal | Meaning fades in smoothly (700ms) | ⬜ |
| Haptic on reveal | Medium vibration felt | ⬜ |
| Share icon visible after reveal | Share button in AppBar | ⬜ |
| Tap share → bottom sheet | Card preview + screenshot guide | ⬜ |
| Safety note visible | Bottom of screen | ⬜ |

## 5. Khám Phá Hub

| Test | Expected | Result |
|------|----------|--------|
| Tab "Khám phá" → hub screen | 4 cards visible | ⬜ |
| Thấu hiểu kết nối → quiz | Opens topics | ⬜ |
| Complete quiz → result + history | Result shows, history saves | ⬜ |
| Tarot theo chủ đề → topics | 4 topics, microcopy visible | ⬜ |
| Select topic → reading | Card reveal, share button appears | ⬜ |
| Lá số tổng hợp → entry | Intro + safety note | ⬜ |
| Nhật ký phản tư → journal home | Empty state or entries | ⬜ |

## 6. Composite Chart (Lá số tổng hợp)

| Test | Expected | Result |
|------|----------|--------|
| Enter birth info | Form fields work | ⬜ |
| Generate (guest) | API attempted, fallback if fails | ⬜ |
| Preview sections shown | Overview, energy, reflection, question | ⬜ |
| Login CTA visible for guest | "Đăng nhập để xem thêm" | ⬜ |
| Source badge correct | API / local badge shown | ⬜ |
| Safety note present | Bottom of result | ⬜ |

## 7. Journal

| Test | Expected | Result |
|------|----------|--------|
| New entry via + button | Editor opens | ⬜ |
| Select prompt chip | Chip highlights, banner appears | ⬜ |
| Type body + add tags | Text + chips work | ⬜ |
| Tap "Lưu lại" | Entry saved, haptic felt, back to list | ⬜ |
| Entry appears in list | Shows date, preview, tags | ⬜ |
| Tap entry → detail | Full body + source + delete | ⬜ |
| Share button on detail | Shareable card bottom sheet | ⬜ |
| Delete entry → confirm | Entry removed from list | ⬜ |

## 8. Calm

| Test | Expected | Result |
|------|----------|--------|
| Tab Calm → breathing screen | Breathing orb + start button | ⬜ |
| Start breathing | 4-2-6 rhythm, orb scales smoothly | ⬜ |
| Complete 5 cycles | Haptic success felt, complete screen | ⬜ |
| Grounding exercise | 5-4-3-2-1 guided | ⬜ |
| Body scan | Guided relaxation | ⬜ |

## 9. Insight

| Test | Expected | Result |
|------|----------|--------|
| Tab Insight → weekly view | Insight screen loads | ⬜ |
| Calendar → mood history | Calendar with mood dots | ⬜ |

## 10. Profile & Settings

| Test | Expected | Result |
|------|----------|--------|
| Tab Cá nhân → profile | Auth section + links | ⬜ |
| Settings → birth profile | Birth data visible, edit button | ⬜ |
| Settings → edit birth info | Form loads, "Lưu" button saves and pops | ⬜ |
| Cảm biến & Âm thanh | Sound/haptic/theme toggles work | ⬜ |
| Notification reminder | Toggle on → pick time | ⬜ |

## 11. Offline Mode

| Test | Expected | Result |
|------|----------|--------|
| Turn OFF Wi-Fi | App does not crash | ⬜ |
| Mood check-in | Saves locally | ⬜ |
| Tarot | Local fallback (pool) | ⬜ |
| Composite chart | Local fallback (LocalChartUseCase) | ⬜ |
| Journal | Fully local, no API needed | ⬜ |

## 12. Edge Cases

| Test | Expected | Result |
|------|----------|--------|
| Rotate device | No layout break | ⬜ |
| Back button (Android) | Goes to previous screen | ⬜ |
| Kill + reopen app | State restored (no onboarding re-run) | ⬜ |
| Rapid tapping | No crash, no double-navigation | ⬜ |

## Known Limitations (not blockers)

- Google Fonts require internet on first load (system font fallback displayed)
- OIDC login unavailable (redirect URI not registered)
- Release APK 56.4 MB (can be reduced via app bundle / ProGuard)

## Result

| Area | Pass/Fail | Notes |
|------|-----------|-------|
| Install & Launch | ⬜ | |
| Onboarding | ⬜ | |
| Mood Check-in | ⬜ | |
| Daily Tarot | ⬜ | |
| Khám Phá Hub | ⬜ | |
| Composite Chart | ⬜ | |
| Journal | ⬜ | |
| Calm | ⬜ | |
| Insight | ⬜ | |
| Profile/Settings | ⬜ | |
| Offline | ⬜ | |
| Edge Cases | ⬜ | |

**Overall:** ⬜ Pass / ⬜ Needs Fix

## How to Install

```bash
# Connect Android device via USB
adb install build/app/outputs/flutter-apk/app-release.apk
```

Or copy APK to device and open file manager to install.

# UI Fix Report — Ask My Why

## Sprint: Fix Critical + Major issues from UI Audit

**Date:** 2026-06-05  
**Rule:** No new features, no backend changes, no product direction changes.

---

## Fix 1: C2 — Stale localStorage onboarding check

### Problem
`router.dart` checked only `storage.isOnboardingComplete` (a boolean flag). If the flag was `true` but actual onboarding data was deleted/corrupted, the app would route to `/home` without onboarding data.

### Change
```dart
// Before:
initialLocation: storage.isOnboardingComplete ? '/home' : '/onboarding',

// After:
final hasOnboardingData = storage.isOnboardingComplete 
    && storage.getString('onboarding_state') != null;
initialLocation: hasOnboardingData ? '/home' : '/onboarding',
```

### File
`lib/app/router.dart:20-22`

---

## Fix 2: M1 — CTA orb visibility improved

### Problem
The ritual CTA orb used pure transparency gradients with no border. On dark screens it was nearly invisible.

### Change
Added a subtle border and increased shadow opacity:
- Added `border: Border.all(color: ..., width: 0.5)` 
- Changed gradient from `0x30/0x10/0x00` to `0x35/0x15/0x05`
- Increased shadow from 0.08 to 0.10

### File
`lib/app/today_screen.dart:160-175`

---

## Fix 3: M2 — Bottom nav tab switching

### Problem
Bottom nav items used `context.push()` which stacked pages instead of switching tabs.

### Change
Added `_currentTab` state and `_switchTab()` method:
- Tab 0 (Hôm nay): `setState(() => _currentTab = 0)` — stays in place
- Tabs 1-4: navigate to their respective routes
- `FloatingMysticNav` now receives `activeIndex: _currentTab`

### File
`lib/app/today_screen.dart:21-64` (rewritten build/switchTab/nav methods)

---

## Fix 4: M3 — Profile screen premium treatment

### Problem
Profile screen was a bare placeholder with hardcoded "Người dùng" and "--" fields.

### Change
Full rewrite with premium components:
- Uses `MysticBackground`, `MysticCard`, `GhostButton`
- Avatar orb with gradient + glow
- "Hành trình của bạn" heading with soft description
- Birth info card with `_infoRow` fields
- Quick link cards (Cài đặt, Quyền riêng tư, Giới thiệu)
- Disclaimer at bottom
- Close button via `context.pop()`

### File
`lib/features/profile/presentation/profile_screen.dart` (full rewrite)

---

## Fix 5: M4 — Tarot card randomization

### Problem
Tarot screen showed the same hardcoded card ("Mặt Trăng") on every visit.

### Change
Added `_TarotPool` class with 6 unique card entries:
1. Mặt Trăng (The Moon) — reflection on uncertainty
2. Ngôi Sao (The Star) — hope and healing
3. The Hermit — introspection
4. The Empress — self-nurturing
5. The High Priestess — intuition
6. The Sun — joy and positivity

Each entry has: name, number, meaning, message, keywords, reflection question, action suggestion.

`_load()` picks a random card: `_cardData = _TarotPool.random`

All hardcoded display values replaced with `_cardData.xxx` references.

### File
`lib/features/tarot/presentation/daily_tarot_screen.dart` (lines 12-49 new, lines 168+ updated)

---

## Fix 6: M5 — Verify context.pop() imports

### Verification
All 3 calm screens confirmed to have `package:go_router/go_router.dart` imported:
- `breathing_screen.dart` ✅
- `grounding_screen.dart` ✅
- `body_scan_screen.dart` ✅

No changes needed — already fixed in previous sprint.

---

## Build Verification

| Artifact | Status |
|----------|--------|
| `flutter analyze` | ✅ Zero errors |
| `flutter build apk --debug` | ✅ Built successfully |
| `flutter build web` | ✅ Built successfully |
| APK installed on Waydroid | ✅ Installed |
| Playwright navigation | ✅ App loads at correct route |

## Unfixed (deferred to future sprint)

| Issue | Reason |
|-------|--------|
| m1-m6 (Minor issues) | Not Critical/Major per audit scope |
| C1 (Flutter canvas testing) | Platform limitation, not fixable in code |

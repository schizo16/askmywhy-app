# UI/UX Audit Report — Ask My Why

**Date:** 2026-06-05  
**Method:** Playwright MCP (Flutter web) + code review  
**Viewport:** 390×844 (iPhone 14 size)

---

## Critical Issues

### C1. Flutter Web Canvas prevents Playwright interaction
- **Status:** ⚠️ Known platform limitation
- **Problem:** Flutter web renders to `<canvas>` via CanvasKit. The `<flutter-view>` div intercepts all pointer events. Playwright cannot reliably click buttons because the shadow DOM/hit-testing is managed by the Flutter engine internally.
- **Impact:** Cannot automate onboarding flow through Playwright. Manual or native-device testing required.
- **Workaround:** Use `flutter build apk --debug` and install on Waydroid/Android for real UI testing. For web, build with `flutter build web` and test manually.

### C2. Stale onboarding localStorage check
- **Status:** ✅ Fixed
- **Fix:** `router.dart` now checks both `isOnboardingComplete` flag AND `onboarding_state` data existence before routing to `/home`.
- **Before:** `initialLocation: storage.isOnboardingComplete ? '/home' : '/onboarding'`
- **After:** Checks `storage.getString('onboarding_state') != null` in addition to the flag.

---

## Major Issues

### M1. CTA orb low visibility on dark screens
- **Status:** ✅ Fixed
- **Problem:** The 160×160 glowing orb on the Today screen used pure transparency gradients (`Color(0x30A894FF)` → `Color(0x10C9B8FF)` → `Colors.transparent`). On displays with poor black levels, the orb was nearly invisible.
- **Fix:** Added `border: Border.all(color: ..., width: 0.5)` to give the orb a subtle visible edge. Also increased shadow opacity from 0.08 to 0.10.

### M2. Bottom nav tabs — navigation instead of tab switching
- **Status:** ✅ Fixed
- **Problem:** Each bottom nav item called `context.push('/route')` which stacked a new page on top of Today, breaking the tab-switching mental model.
- **Fix:** Added `_switchTab(int index)` method with `_currentTab` state. Tab 0 (Hôm nay) stays on current page via `setState`. Other tabs navigate to their respective screens. The active index is tracked for visual highlighting.

### M3. Profile screen was a placeholder
- **Status:** ✅ Fixed
- **Problem:** Profile screen showed hardcoded "Người dùng" and "--" for all fields. Looked like an unfinished demo.
- **Fix:** Rewritten with premium empty state: avatar orb, "Hành trình của bạn" heading, birth info card with edit button, quick links (Cài đặt, Quyền riêng tư, Giới thiệu), and disclaimer. Uses MysticBackground and design tokens.

### M4. Tarot mock data was hardcoded (same card every time)
- **Status:** ✅ Fixed
- **Problem:** `daily_tarot_screen.dart` showed the same card ("Mặt Trăng") on every visit. Looked broken.
- **Fix:** Added `_TarotPool` with 6 unique card entries (The Moon, The Star, The Hermit, The Empress, The High Priestess, The Sun). Each open picks a random card via `_TarotPool.random`. All content (number, name, meaning, message, keywords, question, action) is randomized.

### M5. Verify context.pop() imports in calm screens
- **Status:** ✅ Fixed
- **Verification:** All 3 calm screens (`breathing_screen.dart`, `grounding_screen.dart`, `body_scan_screen.dart`) now import `package:go_router/go_router.dart` and use `context.pop()` consistently.

---

## Minor Issues

### m1. Low content density on onboarding Step 1
- **Status:** ⚠️ Will address in future sprint
- **Problem:** Welcome screen has only title text + button. 22KB screenshot indicates mostly empty dark space.
- **Suggestion:** Add a subtle decorative illustration or animated gradient element.

### m2. Serif font rendering on CanvasKit
- **Status:** ⚠️ Known limitation
- **Problem:** `fontFamily: 'serif'` depends on system font. CanvasKit renders serif differently from native.
- **Suggestion:** Bundle a specific .ttf font file for consistent rendering.

### m3. No loading/transition animation on tarot reveal
- **Status:** ⚠️ Improvement opportunity
- **Suggestion:** Add `FadeTransition` or `ScaleTransition` when `_revealed` becomes true for a more premium feel.

### m4. Bottom nav icon family inconsistency
- **Status:** ⚠️ Improvement opportunity  
- **Problem:** Mixed use of `_rounded` and `_outlined` icon variants.
- **Suggestion:** Use consistently rounded icons throughout.

### m5. Settings toggles don't persist
- **Status:** ⚠️ Will address in future sprint
- **Problem:** Sound/haptic/notification toggles in `sensory_settings_screen.dart` are local state only.
- **Suggestion:** Wire to `LocalStorage.setBool()` / `getBool()`.

### m6. Reason tag chip lacks scale feedback on selection
- **Status:** ⚠️ Improvement opportunity
- **Suggestion:** Add subtle scale (0.97→1.0) animation on tag selection.

---

## Summary

| Priority | Count | Status |
|----------|-------|--------|
| 🔴 Critical | 2 | 1 fixed, 1 platform limitation |
| 🟠 Major | 5 | 5 fixed |
| 🟡 Minor | 6 | 0 fixed (future sprint) |

**All Critical and Major issues have been addressed.**

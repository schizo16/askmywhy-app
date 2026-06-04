# OIDC Auth Spike Report

## Summary
OIDC auth service has been implemented with `flutter_appauth` and `AuthState` upgrade. Web build passes. APK build fails due to transitive Android dependency compileSdk requirements.

## Auth Config Found

| Field | Value | Source |
|-------|-------|--------|
| issuer | `https://accounts.genoract.com` | `.env` `OIDC_ISSUER_URL` |
| clientId | `2043707086356877312` | `.env` `OIDC_CLIENT_ID` |
| redirectUri (backend) | `http://localhost:8080/api/v1/auth/oidc/callback` | `.env` |
| redirectUri (Flutter) | `com.example.ask_my_why://callback` | Configured in `auth_state.dart` |
| scopes | `openid profile email` | `.env` `OIDC_SCOPES` |
| token type | JWT (EdDSA/Ed25519) | Backend OIDC provider code |
| auth header | `Authorization: Bearer <id_token>` | Backend middleware |
| refresh token | Supported | Backend `TokenResponse` struct |

## Missing Config
- Flutter redirect URI registration at `accounts.genoract.com` — unknown if registered
- iOS/Android URL scheme setup — not configured beyond build.gradle.kts placeholder

## Implementation Status

| Component | Status | Details |
|-----------|--------|---------|
| `flutter_appauth` dependency | ⚠️ Added but APK build fails | Web build works |
| `AuthState` upgrade | ✅ `login()`, `logout()`, `restoreSession()`, `canCallApi` | |
| `OidcAuthService` | ✅ Authorization Code flow with PKCE | |
| Token storage | ✅ Via `LocalStorage.setSecureToken` / `getSecureToken` | |
| ApiClient integration | ✅ `setAuthToken(idToken)` / `clearAuthToken()` | |
| Profile login/logout UI | ✅ Guest shows "Đăng nhập", auth shows "Đăng xuất" | |
| Guest mode fallback | ✅ Intact — guest mode untouched | |

## APK Build Blocker
- `flutter_appauth` 6.0.7 brings `androidx.fragment:1.7.1`, `androidx.activity:1.8.1`, and 18 other transitive dependencies
- These require compileSdk 36+ but AAR metadata check still fails
- SDK platform 36 is installed at `/home/schizo16/Android/Sdk/platforms/android-36/`
- Web build (`flutter build web`) passes without issues

## Profile API Test
Not tested — APK build blocks deployment to device. Code path is:
1. `AuthState.login()` → `OidcAuthService.login()` → `flutter_appauth.authorizeAndExchangeCode()`
2. On success → `ApiClient.setAuthToken(idToken)` → `AuthState._authenticated = true`
3. Profile screen reads `AuthState.isAuthenticated` → shows "Đã xác thực" or "Đăng nhập"
4. `AttendanceService` and `ProfileService` check `AuthState.canCallApi` before calling backend

## Guest Mode Status
✅ Completely intact. Guest mode is the default. Auth changes only affect the Profile screen.

## Files Changed

| File | Change |
|------|--------|
| `pubspec.yaml` | Added `flutter_appauth: ^6.0.0` |
| `lib/core/auth/auth_state.dart` | Rewritten with `OidcAuthService`, `login()`, `logout()`, `restoreSession()` |
| `lib/features/profile/presentation/profile_screen.dart` | Added login/logout UI, auth state display |
| `android/app/build.gradle.kts` | Added `compileSdk = 36`, `manifestPlaceholders["appAuthRedirectScheme"]` |

## New Files

| File | Purpose |
|------|---------|
| `docs/auth_discovery.md` | Full OIDC auth discovery from backend |
| `docs/auth_setup_needed.md` | Build blocker details and manual test workflow |

## Build Result
- `flutter analyze` → ✅ 0 errors
- `flutter build web` → ✅ Pass
- `flutter build apk --debug` → ❌ Blocked by androidx transitive dependencies

## Next Step
1. Resolve APK build by either:
   - Updating Android cmdline-tools to fix AAR metadata check
   - Pinning androidx versions in build.gradle.kts
   - Replacing flutter_appauth with manual OIDC flow using url_launcher
2. Once APK builds, test full login flow with real Genoract account
3. Validate `GET /api/v1/users/profile` with authenticated token
4. Extend to birth info and attendance sync

# Auth Setup Needed

## OIDC Integration Status

`flutter_appauth` (^6.0.7) has been added to `pubspec.yaml` and the auth service is implemented, but the Android APK build fails.

## Build Issue

`flutter build apk --debug` fails because:
- `flutter_appauth` (6.x) brings transitive `androidx.*` dependencies (fragment 1.7.1, activity 1.8.1, lifecycle 2.7.0, core 1.13.1, etc.)
- These dependencies require compileSdk 36+, which is installed at `/home/schizo16/Android/Sdk/platforms/android-36`
- However, the Gradle AAR metadata check still fails with 20+ dependency issues

**Web build passes** — only Android APK is affected.

## What's Already Done

| Item | Status |
|------|--------|
| `flutter_appauth` dependency added | ✅ In pubspec.yaml |
| `OidcAuthService` (login/logout) | ✅ Implemented in auth_state.dart |
| `AuthState` with `canCallApi` / `login()` / `logout()` / `restoreSession()` | ✅ Implemented |
| Profile screen login/logout UI | ✅ Implemented |
| Android `appAuthRedirectScheme` manifest placeholder | ✅ In build.gradle.kts |
| Token storage via LocalStorage | ✅ Implemented |
| ApiClient `setAuthToken` integration | ✅ Implemented |

## What's Needed to Fix the Build

1. **Option A: Upgrade Android SDK tools**
   - Update `cmdline-tools` to latest version
   - This might fix the AAR metadata check

2. **Option B: Pin dependency versions in build.gradle.kts**
   - Use `resolutionStrategy` to force older androidx versions
   - Risk: may break flutter_appauth

3. **Option C: Remove flutter_appauth, use url_launcher + manual token exchange**
   - More code but no build dependency issues
   - Suitable for development

4. **Option D: Skip Android APK, use Web build for auth testing**
   - flutter_appauth web build works
   - OIDC redirect flow via browser

## Manual Test Workflow (once build is fixed)

1. Open app → Profile tab → "Đăng nhập"
2. Browser opens accounts.genoract.com
3. Log in with Genoract credentials
4. Redirect back to app with id_token
5. Profile shows "Đã xác thực"
6. Profile API call works (Authorization: Bearer <id_token>)
7. "Đăng xuất" clears token
8. Guest mode still works after logout

## OIDC Config Required

| Field | Value | Status |
|-------|-------|--------|
| issuer | `https://accounts.genoract.com` | ✅ From backend `.env` |
| clientId | `2043707086356877312` | ✅ From backend `.env` |
| redirectUri (Flutter) | `com.example.ask_my_why://callback` | ⚠️ Needs registration at accounts.genoract.com |
| scopes | `openid profile email` | ✅ From backend `.env` |

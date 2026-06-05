# Android Build Reproducible Fix Report

## Summary
The Android APK build failure caused by `flutter_appauth` compileSdk mismatch is now fixed **reproducibly** by upgrading `flutter_appauth` from 5.0.0 to 12.0.1.

Version 12.0.1 ships with `compileSdkVersion 35` natively — no pub cache patching needed.

## Original Error
`flutter_appauth` 5.0.0 pinned `compileSdkVersion 31` in its `android/build.gradle`. Its transitive dependencies (AndroidX through `net.openid:appauth:0.11.1`) required compileSdk 34+. Gradle's `checkDebugAarMetadata` rejected this mismatch with 20 errors.

## Root Cause
Older `flutter_appauth` versions (5.x through 11.x) all targeted `compileSdkVersion 31` while depending on modern AndroidX libraries that require a newer SDK.

## Solution: Upgrade flutter_appauth

| Before | After |
|--------|-------|
| `flutter_appauth: ^5.0.0` | `flutter_appauth: ^12.0.0` |
| `compileSdkVersion 31` in plugin | `compileSdkVersion 35` in plugin |
| Requires pub cache patch | ✅ No patching needed |
| Not reproducible across machines | ✅ Works on fresh clone |

## Files Changed
| File | Change |
|------|--------|
| `pubspec.yaml` | `flutter_appauth: ^5.0.0` → `^12.0.0` |
| `android/app/build.gradle.kts` | `compileSdk = 36` (unchanged, already set) |
| `pubspec.lock` | Updated dependency tree |

## Deprecated
| File | Status |
|------|--------|
| `tools/fix_appauth_build.sh` | ❌ No longer needed. Kept for reference. |

## Validation

| Command | Before fix | After fix |
|---------|-----------|-----------|
| `flutter analyze` | ✅ Pass | ✅ Pass |
| `flutter build apk --debug` | ❌ Fail | ✅ Pass |
| `flutter build web` | ✅ Pass | ✅ Pass |
| `flutter clean → pub get → build` | ❌ Fail | ✅ Pass |

## Fresh Clone Test
```
git clone https://github.com/schizo16/askmywhy-app.git
cd askmywhy-app
flutter pub get
flutter build apk --debug   # ✅ Builds without patching
```

## Remaining Risks
None. The fix is in `pubspec.yaml` which is committed to the repository. Any developer can build on a fresh clone without manual steps.

## GitHub
Repository: `https://github.com/schizo16/askmywhy-app` (private)
Branches: `main` (119 files, 9281 insertions)

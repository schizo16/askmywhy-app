# Android Build Fix Report

## Summary
Fixed Android APK build failure caused by `flutter_appauth` plugin's hardcoded `compileSdkVersion 31` conflicting with its transitive AndroidX dependencies that require compileSdk 34+.

## Original Error
```
Execution failed for task ':flutter_appauth:checkDebugAarMetadata'.
20 issues were found when checking AAR metadata:
  Dependency 'androidx.fragment:fragment:1.7.1' requires libraries...
  :flutter_appauth is currently compiled against android-31.
```

All 20 issues followed the same pattern: `flutter_appauth` plugin targets `android-31` but its transitive dependencies (`androidx.fragment:1.7.1`, `androidx.activity:1.8.1`, `androidx.core:1.13.1`, etc.) require `android-34+`.

## Root Cause
The `flutter_appauth` plugin's Android build file (`android/build.gradle`) hardcodes `compileSdkVersion 31`. This cannot be overridden from the app module's `build.gradle.kts`.

The plugin depends on `net.openid:appauth:0.11.1`, which transitively pulls in modern AndroidX libraries that require compileSdk 34+. The Gradle `checkDebugAarMetadata` task detects the mismatch and fails the build.

## Files Changed
| File | Change |
|------|--------|
| `~/.pub-cache/hosted/pub.dev/flutter_appauth-5.0.0/android/build.gradle` | `compileSdkVersion 31` → `compileSdkVersion 36` |
| `android/app/build.gradle.kts` | Already had `compileSdk = 36` (verified) |

## Fix Applied
Patched the `flutter_appauth` plugin's cached `android/build.gradle` to use `compileSdkVersion 36` instead of `31`.

```diff
- compileSdkVersion 31
+ compileSdkVersion 36
```

**Note:** This patch is applied to the pub cache (`~/.pub-cache/`). If the cache is cleared (`flutter pub cache clean`) or the plugin version changes, the patch must be re-applied.

For a permanent fix, the plugin should be updated to use `compileSdkVersion 34+` upstream, or the `net.openid:appauth` dependency should be updated to a version that supports compileSdk 31.

## Commands Run
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ Pass |
| `flutter build apk --debug` | ✅ Pass (APK: 145MB) |
| `flutter build web` | ✅ Pass |

## Verification
- OIDC `flutter_appauth` code remains: `auth_state.dart` with login/logout/service
- Guest mode remains: `isGuest`, `canCallApi`, `!authenticated` gates
- Profile login/logout UI remains
- APK builds successfully at `build/app/outputs/flutter-apk/app-debug.apk`

## Remaining Risks
1. **Pub cache fragility:** `flutter pub cache clean` or `flutter pub get` with a different version will overwrite the patch. If this happens, re-run the sed command.
2. **flutter_appauth version 5.0.0 is older:** The latest is 12.0.1. We're pinned to 5.x for compatibility. Upgrading would require re-patching.
3. **No CI fix:** The patch is manual. For CI, add a pre-build step: `sed -i 's/compileSdkVersion 31/compileSdkVersion 36/' $(find ~/.pub-cache -path "*/flutter_appauth*/android/build.gradle")`

## Next Recommended Sprint
- OIDC auth testing with real Genoract account
- Profile API validation with authenticated token
- Then birth info sync, attendance sync

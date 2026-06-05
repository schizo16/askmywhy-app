# Package Name Production Prep Report

## Summary
Replaced demo Android package name `com.example.ask_my_why` with production package `com.genoract.askmywhy`. Updated OIDC redirect scheme, build config, Kotlin source, and all docs.

## Package Name

| Context | Old | New |
|---------|-----|-----|
| Android `applicationId` | `com.example.ask_my_why` | `com.genoract.askmywhy` |
| Android `namespace` | `com.example.ask_my_why` | `com.genoract.askmywhy` |
| Kotlin package | `com.example.ask_my_why` | `com.genoract.askmywhy` |
| OIDC redirect scheme | `com.example.ask_my_why` | `com.genoract.askmywhy` |

## Redirect URI

| Item | Old | New |
|------|-----|-----|
| Scheme | `com.example.ask_my_why` | `com.genoract.askmywhy` |
| Full redirect URI | `com.example.ask_my_why://callback` | `com.genoract.askmywhy://callback` |

**This is the exact URI to register in the Genoract OIDC provider:**

```
com.genoract.askmywhy://callback
```

## Files Changed

| File | Change |
|------|--------|
| `android/app/build.gradle.kts` | `namespace`, `applicationId`, `manifestPlaceholders["appAuthRedirectScheme"]` |
| `android/app/src/main/kotlin/com/example/ask_my_why/MainActivity.kt` | Moved to `com/genoract/askmywhy/` + package declaration |
| `lib/core/auth/auth_state.dart` | `OidcConfig.redirectUri` updated |
| `docs/auth_discovery.md` | Package references updated |
| `docs/auth_setup_needed.md` | Package references updated |
| `docs/oidc_auth_spike_report.md` | Package references updated |
| `docs/oidc_manual_validation_report.md` | Package references updated |

## Build Result

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |
| Waydroid install | ✅ New package `com.genoract.askmywhy` confirmed |

## OIDC Provider Registration Request

To enable login, register the following redirect URI in the Genoract OIDP provider client settings for `client_id = 2043707086356877312`:

```
Redirect URI: com.genoract.askmywhy://callback
Type: Native / Mobile App
Client ID: 2043707086356877312
```

After registration, the login flow will work end-to-end on Android.

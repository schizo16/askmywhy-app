# Production Readiness Report

## App Identity

| Field | Value | Status |
|-------|-------|--------|
| App name (user-facing) | Ask My Why | ✅ |
| Package name | `com.genoract.askmywhy` | ✅ |
| Android label | `Ask My Why` (was `ask_my_why`) | ✅ Fixed |
| Version | `1.0.0+1` | ✅ |
| Platform | Flutter 3.44.1, Material 3 | ✅ |

## Production API Config

| Setting | Value | Status |
|---------|-------|--------|
| Default base URL | `https://askmywhy.com` | ✅ |
| Staging base URL | `https://staging-api.askmewhy.com` | ✅ |
| Localhost fallback | Removed | ✅ |
| API endpoints | `/api/v1/...` prefix, no double prefix | ✅ |
| Auth | OIDC (guest mode primary) | ✅ |

## Demo References Audit

| Location | Finding | Action |
|----------|---------|--------|
| Dart source code | No "demo" references found | ✅ Clean |
| Public API comments | No demo references | ✅ Clean |
| Old QA docs | Historical references to "demo" | ⚠️ Preserved as records |
| File/project name | Workspace folder `askmywhy-demo` | ⚠️ Not user-facing |

## Safety Copy Audit

| Feature | Safety Note | Status |
|---------|-------------|--------|
| Daily Tarot | "một lời mời suy ngẫm, không phải lời tiên tri" | ✅ |
| Tarot Topics | "không phải lời tiên tri hay kết luận chắc chắn" | ✅ |
| Relationship Reflection | "không phải kết luận chắc chắn về bạn" | ✅ |
| Composite Chart | "không phải kết luận chắc chắn về tương lai hay số mệnh" | ✅ |
| Journal | "không thay thế tư vấn tâm lý hoặc trị liệu" | ✅ |
| Shareable Card | "mang tính phản tư, không phải kết luận chắc chắn" | ✅ |
| Settings/Profile | "không thay thế tư vấn y tế hoặc trị liệu" | ✅ |

No deterministic fate claims, no diagnosis, no therapy replacement claims. ✅

## Local Storage Keys — No Migration Risk

| Key | Feature | Since |
|-----|---------|-------|
| `journal_entries` | Journal | MVP |
| `composite_birth_profile` | Composite chart | MVP |
| `reflection_history` | Relationship | MVP |
| `local_mood_checkins` | Mood | MVP |
| `onboarding_state` | Onboarding | MVP |
| `latest_checkin` | Mood (repo) | MVP |
| `setting_*` | Settings | MVP |
| `secure_*` | Auth tokens | MVP |

No key renames since initial implementation. Old data remains valid.

## Error / Fallback Audit

| Feature | API Call | Fallback | Status |
|---------|----------|----------|--------|
| Composite Chart | `POST /api/v1/lap-la-so/generate` | LocalChartUseCase | ✅ |
| Daily Tarot | `GET /api/v1/readings/today` | `_TarotPool` random | ✅ |
| Tarot Topics | `GET /api/v1/readings/today` | TopicReadingUseCase | ✅ |
| Mood check-in | `POST /api/v1/mood/check-in` | Local store | ✅ |
| Calendar | `GET /api/v1/mood/calendar` | Empty fallback | ✅ |
| Weekly Insight | `GET /api/v1/mood/insights/weekly` | Empty fallback | ✅ |
| Journal | No API (local-first) | n/a | ✅ |

No API failure crashes. Guest mode works without auth. ✅

## Build Results

| Command | Result | Size |
|---------|--------|------|
| `flutter analyze` | ✅ 0 errors | — |
| `flutter build apk --debug` | ✅ Pass | — |
| `flutter build web` | ✅ Pass | — |
| `flutter build apk --release` | ✅ Pass | 56.4 MB |

Release APK builds successfully. Requires keystore signing for distribution.

## Known Blockers

| Issue | Impact | Workaround |
|-------|--------|------------|
| OIDC redirect URI not registered | Auth login unavailable | Guest mode is primary flow |
| Google Fonts requires internet first run | Text fallback to system font | Minor — system font displays |
| Release APK unsigned | Cannot distribute via Play Store | Add `signingConfigs` to `build.gradle.kts` |

## Release Checklist

- [x] App name verified: "Ask My Why"
- [x] Package name: `com.genoract.askmywhy`
- [x] Version: `1.0.0+1`
- [x] Production API URL: `https://askmywhy.com`
- [x] No localhost in production config
- [x] No debug labels visible to users
- [x] Safety copy on all sensitive features
- [x] No deterministic fate claims
- [x] Guest mode works without login
- [x] All API calls have local fallback
- [x] Local storage keys consistent
- [x] Android app icon exists (5 densities)
- [x] Web favicon exists
- [x] Splash screen exists
- [x] Debug banner disabled
- [ ] Sign release APK with keystore
- [ ] Test on physical Android device
- [ ] Verify Google Fonts loading with production URL
- [ ] Register OIDC redirect URI at accounts.genoract.com

## Next Steps (Product, not Code)

1. Sign release APK with keystore
2. Deploy to Play Store internal test track
3. Verify production API endpoints respond correctly
4. Register OIDC redirect URI
5. Replace Google Fonts with bundled fonts if internet-first-load is unacceptable

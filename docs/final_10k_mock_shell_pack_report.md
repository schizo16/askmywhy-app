# Final $10k Mock Shell Pack — Handoff Report

## App Concept
Ask My Why is a psychology-first daily companion. Core loop: mood check-in → listening points → daily recommendation → explore deeper tools. Tarot, bazi, tử vi, lịch vạn niên are framed as reflection/deep-dive tools, not fortune telling.

## Bottom Navigation
| Tab | Label | Hub Screen | Feature Cards |
|-----|-------|-----------|---------------|
| 0 | Hôm nay | TodayScreen | Mood check-in, listening points, daily recommendation, daily tarot teaser |
| 1 | Chăm mình | CareHubScreen | 5 original + 8 new = 13 cards |
| 2 | Khám phá | ReflectHubScreen | 5 original + 14 new = 19 cards |
| 3 | Insight | WeeklyInsightScreen | 2 original + 6 new = 8 cards |
| 4 | Cá nhân | ProfileScreen | 3 original + 4 new = 7 cards |

**Total: ~50 visible feature cards across the app**

## New Mock Features Added (32 total)

### A. Chăm mình (8 tools)
| # | Route | Title | Variant |
|---|-------|-------|---------|
| 1 | /soundscape | Âm thanh thư giãn | picker |
| 2 | /one-minute-reset | Thử thách 1 phút | standard |
| 3 | /eye-rest | Nghỉ mắt | standard |
| 4 | /quick-untangle | Gỡ rối nhanh | standard |
| 5 | /stress-reset | Reset sau căng thẳng | standard |
| 6 | /energy-boost | Nạp năng lượng nhẹ | standard |
| 7 | /message-pause | Bình tĩnh trước khi nhắn tin | standard |
| 8 | /morning-ritual | Routine buổi sáng | standard |

### B. Khám phá (14 tools)
| # | Route | Title | Variant |
|---|-------|-------|---------|
| 9 | /lunar-day | Lịch vạn niên hôm nay | standard |
| 10 | /daily-horoscope | Tử vi hôm nay | standard |
| 11 | /bazi-preview | Bát tự — Bản xem trước | standard |
| 12 | /daily-symbols | Màu sắc & con số hôm nay | standard |
| 13 | /self-question-pack | Bộ câu hỏi tự hiểu mình | picker |
| 14 | /soft-personality-test | Test tính cách nhẹ | quiz |
| 15 | /focus-advice | Gợi ý công việc & học tập | standard |
| 16 | /letter-to-self | Thư gửi bản thân | writing |
| 17 | /love-language-mini | Love Language Mini | quiz |
| 18 | /boundaries | Ranh giới cá nhân | standard |
| 19 | /decision-helper | Quyết định hôm nay | standard |
| 20 | /inner-child | Inner Child | standard |
| 21 | /shadow-prompt | Shadow Prompt | standard |
| 22 | /dream-journal | Dream Journal | writing |

### C. Insight (6 tools)
| # | Route | Title | Variant |
|---|-------|-------|---------|
| 23 | /mood-pattern-preview | Mood Pattern Preview | standard |
| 24 | /recommendation-history | Lịch sử gợi ý | standard |
| 25 | /emotion-map | Bản đồ cảm xúc | standard |
| 26 | /trigger-tracker | Trigger Tracker | standard |
| 27 | /energy-timeline | Energy Timeline | standard |
| 28 | /care-score | Weekly Care Score | standard |

### D. Cá nhân (4 tools)
| # | Route | Title | Variant |
|---|-------|-------|---------|
| 29 | /emotional-profile | Hồ sơ cảm xúc | standard |
| 30 | /saved-cards | Bộ sưu tập thẻ đã lưu | standard |
| 31 | /vibe-settings | Tuỳ chỉnh vibe | picker |
| 32 | /privacy-center | Quyền riêng tư | standard |

## Architecture

### Mock Tool System
- **Model**: `lib/features/mock_tools/mock_tool_model.dart` — MockTool, MockSection, MockToolVariant
- **Data**: `lib/features/mock_tools/mock_tool_data.dart` — all 32 tools with Vietnamese content
- **Screen**: `lib/features/mock_tools/mock_tool_screen.dart` — 4 shell types:
  - `_MockStandardShell` — sections with lavender dot headers, optional CTA
  - `_MockQuizShell` — multi-step quiz (3 questions) with result
  - `_MockWritingShell` — prompt + text input + save confirmation
  - `_MockPickerShell` — selectable options with active state
- **Card**: `lib/features/mock_tools/mock_tool_card.dart` — reusable hub card widget

### Config
- `lib/core/config/app_config.dart` — added `static const bool prototypeMode = true`

### Routes
- `lib/app/router.dart` — 32 new GoRoute entries using `MockToolScreen(route: ...)`

## Real vs Mock

| Layer | Status |
|-------|--------|
| Mood check-in | Real (local store) |
| Listening points | Real (local persistence) |
| Daily recommendation | Real (local engine) |
| Journal CRUD | Real (local store) |
| Daily care water progress | Real (local state) |
| Water reminder | Real (local notifications) |
| Sleep wind-down | Real (local state) |
| Notification toggles | Real (SharedPreferences) |
| Calm exercises | Real (UX, no audio needed) |
| Tarot cards | Mock/local fallback |
| Composite chart | Mock/local fallback |
| Weekly insight | Mock/local generator |
| Mood calendar | Mock/local generator |
| Shareable card preview | Real (in-memory render) |
| All 32 new tools | Mock shell (beautiful UI, static content) |
| OIDC/Login | Hidden in prototype mode |
| Backend sync | Bypassed |
| Real audio playback | Not implemented (no requirement) |
| Real bazi/tử vi/lịch vạn niên | Mock shells only |
| Ads/Payments | Not implemented (no requirement) |

## Known Limitations for Quang/Chiến

1. **Prototype mode** (`AppConfig.prototypeMode = true`) hides OIDC login. Set to `false` to restore auth flow.
2. **All 32 mock tools** show static/preview content. Replace `mock_tool_data.dart` entries with real logic when ready.
3. **MockToolCard** widgets in hub screens use `.map()` over `mockToolsForCategory()`. To reorder/remove, edit the data list or the hub screen.
4. **Quiz screens** have hardcoded 3 questions for personality + love language. Customize in `mock_tool_screen.dart` `_personalityQuiz` and `_loveLanguageQuiz` constants.
5. **Writing screens** save in-memory only (no persistence). Add local/remote storage if needed.
6. **Picker screens** (soundscape, vibe-settings, self-question-pack) show selected state but don't persist choice.
7. **Profile screen** shows "Bản xem trước" account card in prototype mode.
8. **SafetyNote** component now accepts optional `text` parameter for custom copy.

## Build Results
- `flutter analyze`: 0 errors, info/warnings only (pre-existing)
- `flutter build apk --debug`: **PASSED** (171MB, `build/app/outputs/flutter-apk/app-debug.apk`)
- `flutter build web`: **PASSED** (`build/web/`)
- `flutter build linux`: **PASSED** (`build/linux/x64/release/bundle/ask_my_why`)

## Handoff Notes
- This is a full visual/mock shell — not production backend
- Psychology-first, mood-first product direction
- Backend/auth intentionally bypassed in prototype mode
- Most deep tools are mock shells with real-looking content
- Routes and UI are production-ready — replace mock data with real logic
- Do not treat this as final production backend implementation
- Copy follows "nhẹ nhàng, phản tư, không định mệnh" guidelines

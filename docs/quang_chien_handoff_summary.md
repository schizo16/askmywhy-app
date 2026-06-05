# Handoff Summary — Ask My Why ($10k Mock Shell)

## This is a full visual/mock shell
It is psychology-first, mood-first. The app looks like a rich iOS-quality wellness app from the outside. Inside, deep tools are mock shells with real-looking Vietnamese content.

## What's Real (Local)
- Mood check-in (local save)
- Listening points (local persistence)
- Daily recommendation engine (local)
- Journal CRUD (local store)
- Daily care water tracking (local state)
- Water reminder notifications (local)
- Sleep wind-down (local state)
- Settings/notifications/haptics (local)
- Shareable card preview (in-memory)
- Calm breathing/grounding/body-scan exercises (UX)

## What's Mock Shell
- All 32 new tools (Chăm mình 8, Khám phá 14, Insight 6, Cá nhân 4)
- OIDC login (hidden in prototype mode)
- Backend sync (bypassed)
- Tarot/composite chart (local fallback only)
- Bazi/tử vi/lịch vạn niên (preview content)

## For Chiến/Team
- Replace mock data with real logic: edit `lib/features/mock_tools/mock_tool_data.dart`
- Restore auth: set `AppConfig.prototypeMode = false` in `lib/core/config/app_config.dart`
- Routes and UI are already there — just swap content
- Every card opens a real screen — no dead ends
- No "coming soon" or "API unavailable" copy visible

## Key Files
| File | Purpose |
|------|---------|
| `lib/features/mock_tools/mock_tool_data.dart` | All mock content |
| `lib/features/mock_tools/mock_tool_screen.dart` | Reusable screen shells |
| `lib/features/mock_tools/mock_tool_card.dart` | Hub card widget |
| `lib/features/mock_tools/mock_tool_model.dart` | Data model |
| `lib/app/router.dart` | All 60 routes |
| `lib/core/config/app_config.dart` | prototypeMode flag |

## Bottom Nav (unchanged)
Hôm nay / Chăm mình / Khám phá / Insight / Cá nhân

## Visual Identity (unchanged)
Warm Lunar: aubergine / plum / pearl / lavender / rose milk tones, Cormorant Garamond + Manrope typography, iOS-rounded surfaces, dark theme.

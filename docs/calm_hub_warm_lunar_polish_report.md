# Calm Hub Warm Lunar Polish Report

## Change

Updated `_CalmHubScreen` in `lib/app/router.dart` from Material `Card`/`ListTile`/`CircleAvatar` to Warm Lunar Editorial surface cards.

## Before vs After

| Aspect | Before | After |
|--------|--------|-------|
| Background | default Scaffold white | `deepAubergine` container |
| AppBar | default | `Colors.transparent` + close icon |
| Subtitle | "Chọn bài tập" (old theme) | "Chọn một cách nhẹ để đưa cơ thể quay lại hiện tại." |
| Card | Material `Card` + `ListTile` | Custom `Container` (plum surface + soft border) |
| Icon | `CircleAvatar` + icon | `Container` with tinted background + border |
| Text | `Theme.of(context).textTheme` | `DesignTypography` / inline `TextStyle` |
| Chevron | `Icon` inside `ListTile` | `Icon` right-aligned in `Row` |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Rewrote `_CalmHubScreen` class + added 3 imports |

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

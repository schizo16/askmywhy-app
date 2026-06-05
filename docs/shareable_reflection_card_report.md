# Shareable Reflection Card MVP Report

## Summary

Added shareable reflection cards for 4 features. MVP approach: preview card in modal bottom sheet with screenshot guidance. No native image export (complex cross-platform) — user screenshots to save.

## Card Design

- Warm Lunar gradient background (aubergine → night plum)
- "Ask My Why" brand mark top-left
- Source label (e.g., "Lá bài hôm nay", "Check-in cảm xúc")
- Title, body, subtitle (italics)
- Safety note bottom: "Thông điệp mang tính phản tư, không phải kết luận chắc chắn."
- No private data, no photos, no deterministic claims

## Share Button Locations

| Screen | Button Position | Content |
|--------|----------------|---------|
| Daily Tarot | AppBar (right) after reveal | Card name + meaning + question |
| Tarot Topic Reading | AppBar (right) after reveal | Card name + message + question |
| Journal Detail | AppBar (right), before delete | Entry body + tags |
| Mood Check-in Result | Below CTA button | Reflection prompt + suggestion |

## Flow

1. User taps share icon
2. Modal bottom sheet appears with branded card preview
3. Card shows content in shareable Warm Lunar format
4. Screenshot guide: "Chụp màn hình để lưu thẻ này vào thiết bị của bạn."
5. Tap "Đóng" to dismiss

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/share/presentation/shareable_card.dart` | Warm Lunar card widget |
| `lib/features/share/presentation/share_sheet.dart` | Modal bottom sheet with card + save guide |

## Files Changed

| File | Change |
|------|--------|
| `lib/features/tarot/presentation/daily_tarot_screen.dart` | Share icon in header when revealed |
| `lib/features/tarot/presentation/tarot_topic_reading_screen.dart` | Share action in AppBar when revealed |
| `lib/features/journal/presentation/journal_detail_screen.dart` | Share icon before delete |
| `lib/features/mood_checkin/presentation/mood_checkin_screen.dart` | Share link below CTA |

## Post-MVP

Future: add actual image export via `RepaintBoundary.toImage()` + share dialog (requires `share_plus` or `image_gallery_saver` package). Platform-specific: `dart:io` for mobile, data URL download for web.

## Build

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

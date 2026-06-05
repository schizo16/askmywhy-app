# Relationship Reflection History Report

## Summary
Added local result history for Relationship Reflection. Results are saved to SharedPreferences after quiz completion. Recent results appear on the topic selection screen and can be reopened.

## Local Save Behavior
- Result saved automatically after completing all questions
- Stored in `SharedPreferences` via `ReflectionHistoryStore`
- Key: `reflection_history` (JSON list)
- Max 20 entries (oldest dropped)
- Contains: topic, tendency, all result fields, timestamp
- No backend sync — local-only

## History Entry Point
- "KẾT QUẢ GẦN ĐÂY" section at bottom of topic selection screen
- Shows latest 3 results (date, topic, tendency title)
- Tap to reopen full result
- Empty state when no history: "Khi bạn hoàn thành một bài phản tư, kết quả sẽ xuất hiện ở đây."
- Safety note preserved on reopened results

## Files Changed

| File | Change |
|------|--------|
| `lib/features/relationship_reflection/data/reflection_history_store.dart` | **NEW** — `HistoryEntry` + `ReflectionHistoryStore` (CRUD) |
| `lib/features/relationship_reflection/presentation/reflection_screen.dart` | Added history load, auto-save on complete, recent history section on topics view |

## Manual Test Steps
1. Open Relationship Reflection → "Thấu hiểu kết nối"
2. Complete a topic quiz → result appears
3. Tap "Làm lại" → topics screen now shows "KẾT QUẢ GẦN ĐÂY"
4. Tap a history entry → result reopens with safety note
5. Complete another quiz → both entries appear
6. Close and reopen app → history persists

## Build Result
| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

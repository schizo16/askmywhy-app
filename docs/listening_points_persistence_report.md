# Listening Points Persistence Verification Report

**Date:** 2026-06-05
**Scope:** ListeningProgress model, store, persistence, and Home integration
**Status:** Complete

---

## Audit Findings

### Before: Streak Was Only Computed, Not Persisted

`LocalMoodStore.streak()` computed streak by iterating the check-in list each time:

```dart
static Future<int> streak(LocalStorage storage) async {
  final all = await loadAll(storage);
  // ... iterates dates from today backwards, counts consecutive days
}
```

**Problems:**
1. No persistence — streak recalculated from entire check-in history every time
2. No `listening_progress` key in storage
3. No total points tracking (life-time)
4. No deduplication by date at the point level
5. Home showed `_streak` but it was transient

### After: Full Persistence Model

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/recommendation/data/listening_progress.dart` | `ListeningProgress` model + `ListeningProgressStore` |

## Files Changed

| File | Change |
|------|--------|
| `lib/features/mood_checkin/data/mood_checkin_repository.dart` | Hook `ListeningProgressStore.recordCheckin()` into submit flow |
| `lib/app/today_screen.dart` | Use `ListeningProgressStore.load()` instead of computed `LocalMoodStore.streak()` |

---

## ListeningProgress Model

```dart
class ListeningProgress {
  final int totalPoints;       // Life-time total
  final int currentStreak;     // Consecutive days from today
  final String? lastCheckinDate; // yyyy-MM-dd of last check-in
  final DateTime updatedAt;

  static const _key = 'listening_progress'; // Storage key
}
```

## Behavior Verification

| Rule | Status | How |
|------|--------|-----|
| First mood check-in per date adds +1 total point | PASS | `recordCheckin` increments `totalPoints` |
| currentStreak increments only once/day | PASS | Checks `lastCheckinDate == todayDate` → no-op |
| Gap > 1 day resets currentStreak to 1 | PASS | `isConsecutive` checks yesterday; else `newStreak = 1` |
| No guilt copy | PASS | "Bạn đã lắng nghe mình X ngày." |
| Repeated check-in same day avoids duplicates | PASS | Returns early if `lastCheckinDate == todayDate` |
| Local key `listening_progress` used | PASS | `const _key = 'listening_progress'` |
| Home uses stored progress | PASS | `ListeningProgressStore.load(storage)` |

## Hook Point

In `mood_checkin_repository.dart` `submitCheckin()`:

```dart
final todayDate = AppDateUtils.toYmd(DateTime.now());
await ListeningProgressStore.recordCheckin(_storage, todayDate);
```

This runs after local save, before backend sync attempt. The check-in is already saved; progress recording is a side effect that does not block the check-in flow.

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — 0 errors (after const fix) |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

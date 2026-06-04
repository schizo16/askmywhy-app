# Local-First Data Flow

## Overview
The app stores all user data locally via `SharedPreferences` through `LocalStorage`. No backend connection is required for core functionality.

## Storage Keys

| Key | Type | Used by |
|-----|------|---------|
| `onboarding_complete` | bool | router → initialLocation |
| `onboarding_state` | JSON | Profile screen |
| `local_mood_checkins` | JSON list | Calendar, Insight, Today, Tarot |
| `setting_sound` | bool | Sensory settings |
| `setting_haptic` | bool | Sensory settings |
| `setting_soundscape` | string | Sensory settings |
| `setting_theme` | string | Sensory settings |
| `setting_notifications` | bool | Sensory settings |

## Data Flow

```
Mood Check-in Screen
  → LocalMoodStore.save(storage, LocalMoodCheckin)
  → SharedPreferences (JSON list)

Today Screen
  → LocalMoodStore.streak(storage) → streak count

Mood Calendar
  → LocalMoodStore.forMonth(storage, year, month) → mood dots

Weekly Insight
  → LocalInsightGenerator(storage).generate() → summary text

Tarot Screen
  → LocalMoodStore.latest(storage) → mood context → card selection

Profile Screen
  → storage.getJson('onboarding_state') → birth data display
```

## Key Classes

- `LocalStorage` — `lib/core/storage/local_storage.dart`
- `LocalMoodCheckin` — `lib/features/mood_checkin/data/local_mood_checkin.dart`
- `LocalMoodStore` — static methods in same file
- `LocalInsightGenerator` — `lib/features/insight/data/local_insight_generator.dart`

# Content Depth Sprint Report

**Date:** 2026-06-05
**Scope:** Vietnamese copy quality — depth, variety, non-repetition
**Status:** Complete

---

## Files Created

| File | Purpose |
|------|---------|
| `lib/core/content/copy_vault.dart` | Shared `CopyVault<T>` + `stableHash` — deterministic variant picker |
| `lib/features/mood_checkin/data/mood_copy.dart` | Mood check-in result variants (6 state keys) |
| `lib/features/tarot/data/tarot_topic_copy.dart` | Tarot topic message/question/action variants (4 topics) |
| `lib/features/relationship_reflection/data/relationship_copy.dart` | Relationship reflection result variants (8 profiles) |
| `lib/features/journal/data/journal_prompts.dart` | Journal prompts expanded (8 sources × 4-8 prompts = 36 total) |
| `lib/features/daily_care/data/daily_care_copy.dart` | Daily care copy variants (water, encouragement, subtitle) |
| `lib/features/sleep_winddown/data/sleep_copy.dart` | Sleep wind-down copy variants (intro, prompts, affirmations) |

## Modules Migrated

| Module | File Migrated | Before | After |
|--------|--------------|--------|-------|
| Mood check-in | `mood_recommendation_engine.dart` | 6 outcomes, 1 variant each | 6 state keys × 4 variants each = 48 strings |
| Tarot topic | `topic_reading_usecase.dart` | 4 topics, 1 variant each | 4 topics × 4 variants each = 48 strings |
| Relationship | `reflection_usecase.dart` | 7 profiles, 1 variant each | 8 profiles × 3 variants × 5 fields = 120 strings |
| Journal | `journal_editor_screen.dart` | 4 prompts total | 8 sources × 4-8 prompts = 36 prompts |
| Daily care | `daily_care_screen.dart` | 1-2 hardcoded strings | 4+ variants per state (water, encouragement) |
| Sleep | `sleep_winddown_screen.dart` | 1-2 hardcoded strings | 3-5+ variants per state (intro, prompts, affirmations) |

**Total new copy variants:** ~250 strings across all modules

## Copy Variants Added Per Module

### Mood Check-in (48 variants)
- **stress** — 4 reflection prompts, 4 suggested actions
- **anxiety** — 4 reflection prompts, 4 suggested actions
- **low_mood** — 4 reflection prompts, 4 suggested actions
- **sleep_issue** — 4 reflection prompts, 4 suggested actions
- **stable_positive** — 4 reflection prompts, 4 suggested actions
- **stable** — 4 reflection prompts, 4 suggested actions

### Tarot Topics (48 variants)
- **self_** — 4 messages, 4 questions, 4 actions
- **love** — 4 messages, 4 questions, 4 actions
- **career** — 4 messages, 4 questions, 4 actions
- **needToUnderstand** — 4 messages, 4 questions, 4 actions

### Relationship Reflection (120 variants)
- **communication** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **space** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **emotional_depth** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **actions** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **conflict_avoider** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **fear** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **trust** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action
- **fallback** — 3 tendencyDesc, 3 emotionalNeed, 3 suggestion, 3 question, 3 action

### Journal Prompts (36 prompts)
- **mood_checkin** — 4 prompts
- **daily_tarot** — 4 prompts
- **tarot_topic** — 4 prompts
- **relationship_reflection** — 4 prompts
- **composite_chart** — 4 prompts
- **sleep_winddown** — 4 prompts
- **daily_care** — 4 prompts
- **free_write** — 8 prompts

### Daily Care (13 variants)
- **water_remaining** — 5 variants
- **water_complete** — 4 variants
- **care_encouragement** — 5 variants
- **subtitle** — 3 variants

### Sleep Wind-down (24 variants)
- **note_prompts** — 5 variants
- **gentle_prompts** — 7 variants
- **completion_messages** — 4 variants
- **intro_lines** — 3 variants
- **intro_subtitles** — 3 variants
- **note_hints** — 3 variants

## Seed Strategy Per Module

| Module | Seed | Reason |
|--------|------|--------|
| Mood check-in | Optional; defaults to `yyyy-MM-dd` | Daily check-in = daily seed; history results pass `createdAt` |
| Tarot topic | `topic.name:card.name:yyyy-MM-dd` | Topic + card + date for daily determinism |
| Daily tarot | Unchanged (pre-existing card pool) | Card-based, not topic-based |
| Relationship | `questionId:choiceId` pairs joined with `\|` | Quiz answers = unique seed per attempt |
| Journal prompts | `source` key (free_write default) | Editor now accepts `JournalSource?` parameter |
| Daily care | `yyyy-MM-dd` | Daily content = daily seed |
| Sleep wind-down | `yyyy-MM-dd` | Daily content = daily seed |

## Before/After Behavior

### Before
- All copy was single hardcoded strings embedded in Dart source
- Same text appeared every time for the same input
- No mechanism for variety or A/B testing

### After
- Each module has a `CopyVault` with 3-5+ variants per state
- Deterministic selection via `stableHash` ensures same input + same seed = same output
- Different dates produce different variants (natural rotation)
- History results remain stable (saved with createdAt/id seed)
- Quiz results remain stable (saved with answer-key seed)
- No visual/behavioral changes to widgets beyond passing seeds

## Safety & Tone Audit

All new copy follows the established rules:
- "Mình" speaks to "bạn" — warm, peer-like, non-clinical
- No "vũ trụ mách bảo" (universe tells you)
- No "chữa lành sâu sắc" (deep healing) clichés
- No diagnosis or medical claims
- No future predictions ("bạn sẽ...")
- No guilt, no streak pressure ("bạn chưa làm đủ...")
- No "sến" (overly sentimental) language
- All safety notes preserved intact
- Gen Z friendly, not childish

## Build Results

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — zero errors, only pre-existing info-level lints |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

## Architecture Notes

- No feature changes
- No backend/OIDC changes
- No navigation changes
- No UI redesign
- `CopyVault` uses `stableHash` (DJB2-style) instead of `String.hashCode` for cross-platform determinism
- `CopyVault` asserts non-empty variant lists at construction time
- Widget changes limited to: passing `seed`/`source` params, adding `source` param to `JournalEditorScreen`
- Old `journal_prompt.dart` (domain) kept as-is — new code imports `journal_prompts.dart` (data)

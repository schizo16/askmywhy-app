# Reflection Journal MVP Report

## Summary

Added Nhật ký phản tư — a local-first, emotionally safe journal feature. Users can write short reflections, tag them, and review past entries. No login, no backend, no AI.

## Flow

```
Khám phá → Nhật ký phản tư
  → Home: list recent entries + new-entry FAB
    → New Entry: prompt selection → text area → tags → Lưu lại
    → Entry Detail: full body + source + tags + delete
```

## Data Model

### JournalEntry

| Field | Type | Notes |
|-------|------|-------|
| id | String | timestamp millis |
| title | String? | optional |
| body | String | main content |
| mood | String? | optional |
| source | JournalSource? | mood_checkin, daily_tarot, tarot_topic, relationship_reflection, composite_chart, free_write |
| prompt | String? | optional prompt text |
| tags | List\<String> | user-defined labels |
| createdAt | DateTime | auto |
| updatedAt | DateTime | auto |

### JournalSource

Enum matching feature sources:
- `moodCheckin` → "Check-in cảm xúc"
- `dailyTarot` → "Lá bài hôm nay"
- `tarotTopic` → "Tarot theo chủ đề"
- `relationshipReflection` → "Thấu hiểu kết nối"
- `compositeChart` → "Lá số tổng hợp"
- `freeWrite` → "Viết tự do"

### JournalPrompt

Static prompts for gentle guidance:
1. "Điều mình đang cảm thấy rõ nhất là gì?"
2. "Có điều gì mình muốn nói với bản thân lúc này?"
3. "Một việc nhỏ mình có thể làm hôm nay là gì?"
4. "Thông điệp nào mình muốn giữ lại?"

## Local Storage Behavior

- Store: `LocalJournalStore` using `LocalStorage` (SharedPreferences JSON list)
- Key: `journal_entries`
- Max: 100 entries (oldest trimmed on insert)
- Operations: loadAll, save (prepend), update (in-place), delete (by id), getById
- No encryption — local-first only

## Screens

| Screen | Route | Purpose |
|--------|-------|---------|
| JournalHomeScreen | `/journal` | Entry list, FAB, empty state, safety note |
| JournalEditorScreen | `/journal/new` | Prompt chips, text area, tags, save button |
| JournalDetailScreen | `/journal/:id` | Full entry view, source badge, delete button |

## Entry Points

- **Khám phá hub**: "Nhật ký phản tư" card (subtitle: "Ghi lại một vài dòng để giữ lại điều bạn vừa nhận ra.")
- **FAB** on home screen: circular edit button

## UI Design

- Warm Lunar Editorial throughout
- No gold, no glassmorphism, no default Material TextField
- Text area: plum surface, soft border, no underline
- Prompt chips: pill-shaped, toggle selection
- Tags: Chip widgets with delete

## Safety Copy

- Home screen: "Đây là không gian ghi lại suy nghĩ cá nhân, không thay thế tư vấn tâm lý hoặc trị liệu chuyên nghiệp."
- Editor: "Nếu cảm xúc trở nên quá nặng, hãy tìm sự hỗ trợ từ người bạn tin tưởng hoặc chuyên gia phù hợp."
- No therapy/medical claims
- No AI analysis
- No diagnosis

## Files Created

| File | Purpose |
|------|---------|
| `lib/features/journal/domain/journal_entry.dart` | Data model + JournalSource enum |
| `lib/features/journal/domain/journal_prompt.dart` | Reflection prompts |
| `lib/features/journal/data/local_journal_store.dart` | Local storage CRUD |
| `lib/features/journal/presentation/journal_home_screen.dart` | Entry list screen |
| `lib/features/journal/presentation/journal_editor_screen.dart` | New entry editor |
| `lib/features/journal/presentation/journal_detail_screen.dart` | Entry detail view |

## Files Changed

| File | Change |
|------|--------|
| `lib/app/router.dart` | Added 3 journal routes + imports |
| `lib/features/reflect/presentation/reflect_hub_screen.dart` | Added "Nhật ký phản tư" card |

## Build Result

| Command | Result |
|---------|--------|
| `flutter analyze` | ✅ 0 errors |
| `flutter build apk --debug` | ✅ Pass |
| `flutter build web` | ✅ Pass |

## Manual Test Steps

1. Open app → Khám phá → thấy card "Nhật ký phản tư"
2. Tap vào → thấy empty state + FAB
3. Tap FAB (＋) → thấy editor with prompts + text area + tags
4. Select a prompt chip → appears above text area
5. Tap again to deselect
6. Type body text → "Lưu lại" in AppBar
7. Add tags via input + "+" button
8. Tap "Lưu lại" → entry appears in home list
9. Tap entry → detail screen with full body + source + date + tags
10. Tap delete icon → confirmation dialog → entry removed
11. Existing features (mood, tarot, relationship, composite) unaffected

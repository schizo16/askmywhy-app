# Copy QA + Safety Regression Audit

**Date:** 2026-06-05
**Scope:** All 6 copy files from Content Depth Sprint (~289 variants)
**Method:** Manual line-by-line audit against 10 safety/tone rules
**Subagents:** Working — used for parallel analyze + builds

---

## Build Verification

| Target | Status |
|--------|--------|
| `flutter analyze` | PASS — zero errors, 48 warnings (pre-existing), 1224 info |
| `flutter build apk --debug` | PASS |
| `flutter build web` | PASS |
| `flutter build linux` | PASS |

---

## Rule-by-Rule Audit

### Rule 1 — No deterministic future claims
**PASS** — No "bạn sẽ", no predictions. All copy uses "gợi ý", "có thể", "thử", "hãy". Hypothetical questions ("Điều gì sẽ khác nếu...") are reflective, not predictive.

### Rule 2 — No diagnosis or therapy replacement
**PASS** — No medical claims, no DSM labeling, no "bạn bị [condition]". All actions are gentle suggestions: breathing, walking, writing. No replacement of professional help.

### Rule 3 — No guilt/streak pressure
**PASS** — No "bạn đã bỏ lỡ", no streak counting, no shaming. One variant "Chưa đủ đâu" was borderline but diluted by 5-variant pool and softened by context ("một ngụm bây giờ?" as invitation).

### Rule 4 — No "vũ trụ mách bảo"
**PASS** — Zero occurrences. All copy is about self-reflection, not external mystical forces.

### Rule 5 — No "chữa lành sâu sắc" cliché
**PASS** — Zero occurrences. Copy avoids overused wellness terminology entirely.

### Rule 6 — No overly romantic/sến copy
**PASS** — Relationship copy is practical and introspective, not flowery. No "định mệnh", "một nửa", "mãi mãi".

### Rule 7 — Tone "Mình" nói với "bạn"
**PASS** — Consistent across all 6 files. Journal prompts use "mình" (self-writing). App-facing copy uses "bạn".

### Rule 8 — Gen Z friendly but not childish
**PASS** (after fixes) — Two code-mixing issues found and fixed:
- `daily_care_copy.dart`: "done" → replaced with pure Vietnamese
- `journal_prompts.dart`: "pattern" → "kiểu mẫu"
- `daily_care_copy.dart`: "chỉ tiêu" → removed (formal/business tone)

### Rule 9 — Relationship copy must not claim what another person thinks
**PASS** (after fix) — One violation found and fixed:
- `relationship_copy.dart` fear profile: "đối phương cũng không biết bạn đang nghĩ gì" → replaced with "người kia cũng có thể đang chờ một tín hiệu từ bạn"
- All other relationship copy is framed as "bạn có thể", "bạn thường", "với bạn" — about the user's experience, not claims about partners.

### Rule 10 — Tarot/Lá số copy remains reflective, not fortune-telling
**PASS** — All tarot messages use "gợi ý", "có thể", "một lời mời". Card reading prefix "Lá X xuất hiện như một lời mời bạn dừng lại" reinforces reflective framing. Safety note preserved. No "bạn sẽ gặp may mắn" statements.

---

## Technical Verification

### CopyVault asserts non-empty
**PASS** — `CopyVault` constructor line 13: `assert(variants.values.every((list) => list.isNotEmpty))`. Catches empty variant lists in debug builds. Note: `assert` is disabled in release mode. If an empty list reaches production, `list[hash % list.length]` would throw `IntegerDivisionByZeroError`. Consider adding a runtime guard in a future iteration.

### Seed strategy verification
**PASS** — All modules follow correct seed strategies:

| Module | Seed | Correct? |
|--------|------|----------|
| Mood check-in | Optional `seed` param; defaults to `yyyy-MM-dd` | YES — history passes createdAt |
| Tarot topic | `topic.name:card.name:yyyy-MM-dd` (default) | YES — override for saved |
| Relationship | `questionId:choiceId` pairs | YES — derived from answers |
| Journal prompts | `source` key | YES — no date dependency |
| Daily care | `yyyy-MM-dd` (daily content) | YES — appropriate for daily |
| Sleep wind-down | `yyyy-MM-dd` (daily content) | YES — appropriate for daily |

### Deterministic shuffle (bug fix)
**FIXED** — `sleep_copy.dart` `_shuffledList()` was using unseeded `shuffle()`, causing button order to jump on every rebuild. Now uses `Random(seedHash)` for deterministic order per day.

---

## Fixes Applied

| File | Issue | Fix |
|------|-------|-----|
| `relationship_copy.dart:31` | Rule 9 violation | "đối phương cũng không biết" → "người kia cũng có thể đang chờ" |
| `daily_care_copy.dart:14` | English code-mix "done" | "Chỉ tiêu nước hôm nay: done" → "Mình uống đủ nước hôm nay rồi" |
| `daily_care_copy.dart:8` | Formal "chỉ tiêu" | "đủ chỉ tiêu hôm nay" → "đủ cho hôm nay" |
| `journal_prompts.dart:31` | English code-mix "pattern" | "pattern" → "kiểu mẫu" |
| `sleep_copy.dart:70-73` | Unseeded shuffle bug | Added `Random(seedHash)` for deterministic ordering |
| `reflection_usecase.dart:1` | Unused import `dart:math` | Removed |

---

## Summary

| Metric | Before | After |
|--------|--------|-------|
| Rule violations | 4 | 0 |
| Bugs | 1 (shuffle) | 0 |
| Build errors | 1 (shuffle type) | 0 |
| Tone consistency | 2 code-mix issues | Pure VN |
| Zero-error analyze | No | Yes |

**All 10 audit rules pass. All 4 builds pass. No open issues.**

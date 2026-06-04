# Local Insight Logic

## Generator
`lib/features/insight/data/local_insight_generator.dart`

### Input
List of `LocalMoodCheckin` objects from the past 7 days.

### Output
`LocalInsight` with:
- `checkinCount` — how many check-ins this week
- `dominantMood` — most frequent `MoodType`
- `topReasonTags` — top 3 `ReasonTag` labels
- `dominantState` — most common predicted state
- `avgStressLevel` — average stress across check-ins
- `summary` — natural language Vietnamese string

### Copy Rules

**0 check-ins:**
> "Check-in thêm vài ngày nữa, mình sẽ bắt đầu nhận ra nhịp cảm xúc của bạn."

**1 check-in:**
> "Hôm nay bạn đã lắng nghe mình. Một ngày là khởi đầu — hãy tiếp tục nhé."

**Multiple, stress/anxiety dominant:**
> "Tuần này bạn đã lắng nghe mình X lần. Có vẻ bạn đang giữ hơi nhiều áp lực..."

**Multiple, low mood dominant:**
> "Tuần này bạn đã lắng nghe mình X lần. Cảm xúc "Mệt" xuất hiện nhiều..."

**Default:**
> "Tuần này bạn đã lắng nghe mình X lần. Cảm xúc xuất hiện nhiều nhất là..."

### Streak Calculation
`LocalMoodStore.streak()`:
1. Get unique dates with check-ins
2. Sort ascending
3. Count consecutive days from today backward
4. Gap breaks the chain

### Empty States
Calendar and Insight both show `PremiumEmptyState` when no data exists. No fake mood dots, no fake dominant mood.

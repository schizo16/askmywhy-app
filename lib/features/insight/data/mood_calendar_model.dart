/// Day entry for the mood calendar.
class CalendarDay {
  final String date; // YYYY-MM-DD
  final String? mood;
  final String? tarotCard;
  final bool completedAction;

  const CalendarDay({
    required this.date,
    this.mood,
    this.tarotCard,
    this.completedAction = false,
  });

  factory CalendarDay.fromJson(Map<String, dynamic> json) => CalendarDay(
    date: json['date'] ?? '',
    mood: json['mood'],
    tarotCard: json['tarot_card'],
    completedAction: json['completed_action'] ?? false,
  );
}

/// Monthly mood calendar response.
class MoodCalendar {
  final String month; // YYYY-MM
  final List<CalendarDay> days;

  const MoodCalendar({required this.month, required this.days});

  factory MoodCalendar.fromJson(Map<String, dynamic> json) => MoodCalendar(
    month: json['month'] ?? '',
    days: (json['days'] as List?)
        ?.map((d) => CalendarDay.fromJson(d as Map<String, dynamic>))
        .toList() ?? [],
  );
}

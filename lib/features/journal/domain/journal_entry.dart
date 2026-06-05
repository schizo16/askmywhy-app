/// A single journal entry — local-first, no backend sync.
class JournalEntry {
  final String id;
  final String? title;
  final String body;
  final String? mood;
  final JournalSource? source;
  final String? prompt;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime updatedAt;

  const JournalEntry({
    required this.id,
    this.title,
    required this.body,
    this.mood,
    this.source,
    this.prompt,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  JournalEntry copyWith({
    String? id,
    String? title,
    String? body,
    String? mood,
    JournalSource? source,
    String? prompt,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      title: title ?? this.title,
      body: body ?? this.body,
      mood: mood ?? this.mood,
      source: source ?? this.source,
      prompt: prompt ?? this.prompt,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'body': body,
    'mood': mood,
    'source': source?.name,
    'prompt': prompt,
    'tags': tags,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory JournalEntry.fromJson(Map<String, dynamic> j) => JournalEntry(
    id: j['id'] as String,
    title: j['title'] as String?,
    body: j['body'] as String,
    mood: j['mood'] as String?,
    source: j['source'] != null ? JournalSource.values.firstWhere(
      (s) => s.name == j['source'],
      orElse: () => JournalSource.freeWrite,
    ) : null,
    prompt: j['prompt'] as String?,
    tags: (j['tags'] as List?)?.cast<String>() ?? [],
    createdAt: DateTime.parse(j['created_at'] as String),
    updatedAt: DateTime.parse(j['updated_at'] as String),
  );
}

/// Where the journal entry originated.
enum JournalSource {
  moodCheckin('mood_checkin'),
  dailyTarot('daily_tarot'),
  tarotTopic('tarot_topic'),
  relationshipReflection('relationship_reflection'),
  compositeChart('composite_chart'),
  freeWrite('free_write');

  final String name;
  const JournalSource(this.name);

  String get displayName {
    switch (this) {
      case JournalSource.moodCheckin: return 'Check-in cảm xúc';
      case JournalSource.dailyTarot: return 'Lá bài hôm nay';
      case JournalSource.tarotTopic: return 'Tarot theo chủ đề';
      case JournalSource.relationshipReflection: return 'Thấu hiểu kết nối';
      case JournalSource.compositeChart: return 'Lá số tổng hợp';
      case JournalSource.freeWrite: return 'Viết tự do';
    }
  }
}

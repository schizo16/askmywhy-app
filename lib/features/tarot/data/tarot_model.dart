/// Tarot card model matching backend API format.
class TarotCard {
  final String id;
  final String name;
  final String nameVi;
  final int number;
  final String arcana;
  final String suit;
  final String upright;
  final String reversed;
  final List<String> keywords;
  final List<String> keywordsReversed;
  final String advice;
  final String imageUrl;

  const TarotCard({
    required this.id,
    required this.name,
    required this.nameVi,
    required this.number,
    required this.arcana,
    this.suit = '',
    required this.upright,
    required this.reversed,
    this.keywords = const [],
    this.keywordsReversed = const [],
    this.advice = '',
    this.imageUrl = '',
  });

  factory TarotCard.fromJson(Map<String, dynamic> json) => TarotCard(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    nameVi: json['name_vi'] ?? '',
    number: json['number'] ?? 0,
    arcana: json['arcana'] ?? 'major',
    suit: json['suit'] ?? '',
    upright: json['upright'] ?? '',
    reversed: json['reversed'] ?? '',
    keywords: (json['keywords'] as List?)?.cast<String>() ?? [],
    keywordsReversed: (json['keywords_reversed'] as List?)?.cast<String>() ?? [],
    advice: json['advice'] ?? '',
    imageUrl: json['image_url'] ?? '',
  );
}

/// Daily tarot card response.
class DailyCardResult {
  final String date;
  final TarotCard card;
  final String orientation;
  final String orientationVi;
  final String meaning;
  final String advice;
  final String? reflectionPrompt;
  final String? affirmation;
  final String? createdAt;

  const DailyCardResult({
    required this.date,
    required this.card,
    required this.orientation,
    this.orientationVi = 'xuôi',
    this.meaning = '',
    this.advice = '',
    this.reflectionPrompt,
    this.affirmation,
    this.createdAt,
  });

  factory DailyCardResult.fromJson(Map<String, dynamic> json) => DailyCardResult(
    date: json['date'] ?? '',
    card: TarotCard.fromJson(json['card'] ?? {}),
    orientation: json['orientation'] ?? 'upright',
    orientationVi: json['orientation_vi'] ?? 'xuôi',
    meaning: json['meaning'] ?? '',
    advice: json['advice'] ?? '',
    reflectionPrompt: json['reflection_prompt'],
    affirmation: json['affirmation'],
    createdAt: json['created_at'],
  );

  bool get isReversed => orientation == 'reversed';
  String get cardMeaning => isReversed ? card.reversed : card.upright;
  String get cardName => card.nameVi;
}

/// Tarot reading response.
class TarotReading {
  final String? question;
  final String? questionCategory;
  final String spreadType;
  final String spreadNameVi;
  final List<ReadingCard> cards;
  final String? nextQuestion;
  final String? createdAt;

  const TarotReading({
    this.question,
    this.questionCategory,
    this.spreadType = 'single',
    this.spreadNameVi = 'Rút 1 Lá',
    required this.cards,
    this.nextQuestion,
    this.createdAt,
  });

  factory TarotReading.fromJson(Map<String, dynamic> json) => TarotReading(
    question: json['question'],
    questionCategory: json['question_category'],
    spreadType: json['spread_type'] ?? 'single',
    spreadNameVi: json['spread_name_vi'] ?? 'Rút 1 Lá',
    cards: (json['cards'] as List?)
        ?.map((c) => ReadingCard.fromJson(c as Map<String, dynamic>))
        .toList() ?? [],
    nextQuestion: json['next_question'],
    createdAt: json['created_at'],
  );
}

class ReadingCard {
  final String position;
  final String positionVi;
  final TarotCard card;
  final String orientation;

  const ReadingCard({
    required this.position,
    required this.positionVi,
    required this.card,
    this.orientation = 'upright',
  });

  factory ReadingCard.fromJson(Map<String, dynamic> json) => ReadingCard(
    position: json['position'] ?? '',
    positionVi: json['position_vi'] ?? '',
    card: TarotCard.fromJson(json['card'] ?? {}),
    orientation: json['orientation'] ?? 'upright',
  );

  bool get isReversed => orientation == 'reversed';
}

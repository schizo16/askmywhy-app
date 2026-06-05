/// Tarot Topics — reflection categories for tarot-based self-reflection.
/// Each topic has a focus area and generates gentle, non-deterministic copy.
enum TarotTopic {
  self_,
  love,
  career,
  needToUnderstand;

  String get title {
    switch (this) {
      case TarotTopic.self_: return 'Bản thân';
      case TarotTopic.love: return 'Tình cảm';
      case TarotTopic.career: return 'Công việc';
      case TarotTopic.needToUnderstand: return 'Điều mình cần hiểu';
    }
  }

  String get subtitle {
    switch (this) {
      case TarotTopic.self_: return 'Nhìn lại cảm xúc và nhu cầu bên trong';
      case TarotTopic.love: return 'Hiểu thêm về cách bạn kết nối';
      case TarotTopic.career: return 'Cảm nhận năng lượng và hướng đi';
      case TarotTopic.needToUnderstand: return 'Mở ra một góc nhìn mới hôm nay';
    }
  }
}

/// A complete topic tarot reading.
class TopicReading {
  final TarotTopic topic;
  final String cardName;
  final String cardNumber;
  final String orientation; // upright / reversed
  final String message;
  final String reflectionQuestion;
  final String gentleAction;
  final String safetyNote;

  const TopicReading({
    required this.topic,
    required this.cardName,
    required this.cardNumber,
    this.orientation = 'upright',
    required this.message,
    required this.reflectionQuestion,
    required this.gentleAction,
    this.safetyNote = 'Đây là một góc nhìn để bạn tự nhìn lại, không phải lời tiên tri hay kết luận chắc chắn.',
  });
}

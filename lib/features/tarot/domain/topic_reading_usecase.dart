import 'dart:math';
import 'package:intl/intl.dart';
import 'tarot_topic.dart';
import '../data/tarot_topic_copy.dart';

class TopicReadingUseCase {
  static final _cards = [
    _Card('Mặt Trăng', '18', 'Trực giác, tiềm thức, những điều chưa thấy rõ',
      'Hãy quan sát thay vì vội kết luận.'),
    _Card('Ngôi Sao', '17', 'Hy vọng, niềm tin, lạc quan',
      'Hãy tin vào những điều tốt đẹp đang đến.'),
    _Card('The Hermit', '09', 'Chiêm nghiệm, tìm kiếm, nội tâm',
      'Một khoảng lặng có thể mang đến câu trả lời.'),
    _Card('Nữ Hoàng', '03', 'Nuôi dưỡng, phong phú, chăm sóc',
      'Chăm sóc bản thân cũng quan trọng như chăm sóc người khác.'),
    _Card('Nữ Tư Tế', '02', 'Trực giác, tâm linh, bí ẩn',
      'Bạn đã biết câu trả lời từ trong lòng mình.'),
    _Card('Mặt Trời', '19', 'Niềm vui, thành công, tích cực',
      'Hôm nay là ngày để bạn tỏa sáng.'),
  ];

  final _random = Random();

  TopicReading generate(TarotTopic topic, {String? seed}) {
    final card = _cards[_random.nextInt(_cards.length)];
    final reversed = _random.nextInt(10) < 3;
    final orientation = reversed ? 'reversed' : 'upright';
    final effectiveSeed = seed ?? '${topic.name}:${card.name}:${DateFormat('yyyy-MM-dd').format(DateTime.now())}';

    return TopicReading(
      topic: topic,
      cardName: card.name,
      cardNumber: card.number,
      orientation: orientation,
      message: TarotTopicCopy.message(topic.name, card.name, card.meaning, card.hint, seed: effectiveSeed),
      reflectionQuestion: TarotTopicCopy.question(topic.name, seed: effectiveSeed),
      gentleAction: TarotTopicCopy.action(topic.name, seed: effectiveSeed),
    );
  }
}

class _Card {
  final String name;
  final String number;
  final String meaning;
  final String hint;
  const _Card(this.name, this.number, this.meaning, this.hint);
}

import 'dart:math';
import 'tarot_topic.dart';

/// Generates topic-specific tarot readings using a local card pool.
/// All copy is reflective, non-deterministic, and safe.
class TopicReadingUseCase {
  static final _cards = [
    _Card('Mặt Trăng', '18', 'Trực giác, tiềm thức, những điều chưa thấy rõ',
      'Hãy quan sát thay vì vội kết luận.'),
    _Card('Ngôi Sao', '17', 'Hy vọng, chữa lành, niềm tin',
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

  /// Generate a reading for the given topic.
  TopicReading generate(TarotTopic topic) {
    final card = _cards[_random.nextInt(_cards.length)];
    final reversed = _random.nextInt(10) < 3;
    final orientation = reversed ? 'reversed' : 'upright';

    return TopicReading(
      topic: topic,
      cardName: card.name,
      cardNumber: card.number,
      orientation: orientation,
      message: _buildMessage(topic, card, orientation),
      reflectionQuestion: _buildQuestion(topic),
      gentleAction: _buildAction(topic),
    );
  }

  String _buildMessage(TarotTopic topic, _Card card, String orientation) {
    final base = 'Lá ${card.name} xuất hiện như một lời mời bạn dừng lại. ';

    switch (topic) {
      case TarotTopic.self_:
        return base + card.meaning + '. ' + card.hint + ' '
            'Hôm nay, lá bài này gợi ý bạn nhìn vào điều đang diễn ra bên trong mình, '
            'thay vì chỉ tập trung vào những gì bên ngoài.';
      case TarotTopic.love:
        return base + 'Trong chuyện tình cảm, ' + card.meaning.toLowerCase() + '. '
            'Lá bài này không nói về đối phương — nó nói về cách bạn đang cảm nhận và kỳ vọng. '
            'Hãy thử nhìn lại điều bạn thực sự cần từ một mối quan hệ.';
      case TarotTopic.career:
        return base + 'Về công việc, ' + card.meaning.toLowerCase() + '. '
            'Lá bài này gợi ý bạn quan sát năng lượng của mình đang ở đâu, '
            'thay vì chỉ tập trung vào kết quả hay áp lực bên ngoài.';
      case TarotTopic.needToUnderstand:
        return base + card.meaning + '. ' + card.hint + ' '
            'Có thể điều bạn cần hiểu nhất lúc này không đến từ bên ngoài — '
            'mà là từ chính những gì bạn đang cảm nhận.';
    }
  }

  String _buildQuestion(TarotTopic topic) {
    switch (topic) {
      case TarotTopic.self_:
        return 'Điều gì đang chiếm nhiều suy nghĩ của bạn nhất hôm nay?';
      case TarotTopic.love:
        return 'Điều bạn đang cần nhất trong chuyện tình cảm lúc này là gì?';
      case TarotTopic.career:
        return 'Nếu không sợ thất bại, bước tiếp theo của bạn sẽ là gì?';
      case TarotTopic.needToUnderstand:
        return 'Nếu lắng nghe sâu hơn một chút, điều gì đang muốn nói với bạn?';
    }
  }

  String _buildAction(TarotTopic topic) {
    switch (topic) {
      case TarotTopic.self_:
        return 'Viết ra ba điều bạn cảm thấy hôm nay — không cần phân tích, chỉ cần ghi lại.';
      case TarotTopic.love:
        return 'Viết một điều bạn muốn nói với người quan trọng, dù bạn có gửi hay không.';
      case TarotTopic.career:
        return 'Dành 5 phút nghỉ không điện thoại — chỉ để cảm nhận hướng đi của mình.';
      case TarotTopic.needToUnderstand:
        return 'Đặt tay lên tim, hít thở sâu ba lần, và tự hỏi: "Mình đang cần gì nhất?"';
    }
  }
}

class _Card {
  final String name;
  final String number;
  final String meaning;
  final String hint;
  const _Card(this.name, this.number, this.meaning, this.hint);
}

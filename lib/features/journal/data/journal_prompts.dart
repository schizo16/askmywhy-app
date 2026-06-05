import '../../../core/content/copy_vault.dart';

class JournalPromptData {
  final String text;
  final String source; // JournalSource.name
  const JournalPromptData({required this.text, required this.source});
}

class JournalPrompts {
  static const _bySource = <String, List<String>>{
    'mood_checkin': [
      'Sau khi check-in, điều mình nhận ra là…',
      'Cảm xúc này muốn nói với mình điều gì?',
      'Nếu cảm xúc này là một người bạn, mình sẽ nói gì với nó?',
      'Điều gì khiến cảm xúc này đến hôm nay?',
    ],
    'daily_tarot': [
      'Lá bài hôm nay gợi mình nghĩ về…',
      'Thông điệp nào từ lá bài khiến mình dừng lại?',
      'Nếu lá bài này là một lời nhắn từ chính mình, nó sẽ là gì?',
      'Sau khi rút bài, mình muốn làm gì khác đi hôm nay?',
    ],
    'tarot_topic': [
      'Chủ đề này gợi lên điều gì trong mình?',
      'Có điều gì mình chưa từng nghĩ tới trước khi xem lá bài này?',
      'Nếu nói thật lòng về chủ đề này, mình sẽ nói gì?',
      'Một điều mình muốn khám phá thêm về chủ đề này là…',
    ],
    'relationship_reflection': [
      'Sau bài trắc nghiệm, mình thấy rõ hơn điều gì về bản thân?',
      'Có kiểu mẫu nào trong cách mình kết nối mà trước đây mình chưa nhận ra?',
      'Điều gì mình muốn thay đổi trong cách mình yêu thương?',
      'Một điều mình muốn nói với người quan trọng nhưng chưa nói…',
    ],
    'composite_chart': [
      'Lá số tổng hợp cho mình thấy điều gì về bức tranh hiện tại?',
      'Có mối liên kết nào giữa các phần trong lá số mà mình chưa để ý?',
      'Nếu tóm gọn lá số này trong một câu, nó sẽ là gì?',
      'Điều mình muốn mang theo từ lá số này là…',
    ],
    'sleep_winddown': [
      'Một điều hôm nay mình muốn đặt xuống là…',
      'Một điều nhỏ mình biết ơn là…',
      'Ngày mai, mình chỉ cần bắt đầu bằng…',
      'Mình đã làm đủ rồi. Ngày mai sẽ nhẹ hơn.',
    ],
    'daily_care': [
      'Hôm nay mình đã chăm mình bằng cách nào?',
      'Một điều nhỏ mình muốn làm cho cơ thể mình…',
      'Cảm giác sau khi làm một việc cho bản thân là…',
      'Ngày mai mình muốn nhớ làm điều gì cho mình?',
    ],
    'free_write': [
      'Điều mình đang cảm thấy rõ nhất là gì?',
      'Có điều gì mình muốn nói với bản thân lúc này?',
      'Một việc nhỏ mình có thể làm hôm nay là gì?',
      'Thông điệp nào mình muốn giữ lại?',
      'Nếu hôm nay là một bài hát, nó sẽ có tên là gì?',
      'Điều gì làm mình thấy biết ơn ngay lúc này?',
      'Một điều mình muốn buông bỏ…',
      'Nếu mình viết thư cho chính mình 5 năm sau, mình sẽ nói gì?',
    ],
  };

  static final _vaults = _bySource.map((k, v) => MapEntry(k, CopyVault<String>({k: v})));

  static String pick(String source, {required String seed}) {
    final vault = _vaults[source] ?? _vaults['free_write']!;
    return vault.pick(source, seed: seed);
  }

  static List<String> allFor(String source) {
    final lst = _bySource[source] ?? _bySource['free_write']!;
    return List.unmodifiable(lst);
  }

  static List<String> get allPrompts =>
      _bySource.values.expand((l) => l).toList();

  static bool hasSource(String source) => _bySource.containsKey(source);
}

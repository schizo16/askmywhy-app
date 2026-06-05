import '../../../core/content/copy_vault.dart';

class TarotTopicCopy {
  static const _messages = <String, List<String>>{
    'self_': [
      'Lá bài này gợi ý bạn nhìn vào điều đang diễn ra bên trong mình, thay vì chỉ tập trung vào những gì bên ngoài.',
      'Có thể bạn đã dành quá nhiều thời gian cho người khác — hôm nay là lúc quay về với chính mình.',
      'Không cần phải hiểu mọi thứ ngay. Chỉ cần ghi nhận cảm giác đang có.',
      'Điều bạn đang tìm kiếm bên ngoài — có khi nó đã ở trong bạn từ lâu rồi.',
    ],
    'love': [
      'Lá bài này không nói về đối phương — nó nói về cách bạn đang cảm nhận và kỳ vọng. Hãy thử nhìn lại điều bạn thực sự cần từ một mối quan hệ.',
      'Trong chuyện tình cảm, đôi khi câu hỏi không phải là "họ có yêu mình không" mà là "mình có đang là chính mình không".',
      'Bạn không cần phải trở thành phiên bản hoàn hảo để được yêu thương.',
      'Kết nối không phải lúc nào cũng là nói — có khi chỉ là ở đó, lặng im, nhưng vẫn hiện diện.',
    ],
    'career': [
      'Lá bài này gợi ý bạn quan sát năng lượng của mình đang ở đâu, thay vì chỉ tập trung vào kết quả hay áp lực bên ngoài.',
      'Thành công không chỉ là đích đến — đôi khi nó là cảm giác nhẹ lòng sau một ngày làm việc tử tế.',
      'Bạn không cần phải có tất cả câu trả lời ngay lúc này. Từng bước một cũng được.',
      'Có những ngày mình chỉ cần xuất hiện và làm những gì có thể. Vậy là đủ.',
    ],
    'needToUnderstand': [
      'Có thể điều bạn cần hiểu nhất lúc này không đến từ bên ngoài — mà là từ chính những gì bạn đang cảm nhận.',
      'Không phải câu hỏi nào cũng cần câu trả lời ngay. Một số điều chỉ cần được ngồi cùng một lúc.',
      'Sự bối rối không có nghĩa là bạn đang sai đường — chỉ là bạn đang ở đoạn chưa rõ bản đồ.',
      'Hãy thử đặt câu hỏi khác đi một chút — biết đâu câu trả lời đã ở đó, chỉ chờ bạn nhìn từ góc khác.',
    ],
  };

  static const _questions = <String, List<String>>{
    'self_': [
      'Điều gì đang chiếm nhiều suy nghĩ của bạn nhất hôm nay?',
      'Nếu bạn có 10 phút chỉ cho riêng mình, bạn sẽ làm gì?',
      'Có phần nào trong bạn đang muốn được lắng nghe không?',
      'Điều gì bạn đang làm vì người khác, mà thực ra bạn muốn làm cho mình?',
    ],
    'love': [
      'Điều bạn đang cần nhất trong chuyện tình cảm lúc này là gì?',
      'Nếu bạn nói thật lòng một điều với người ấy, đó sẽ là gì?',
      'Bạn có đang yêu cầu ở đối phương điều mà chính bạn chưa làm được cho mình không?',
      'Khoảnh khắc nào gần đây khiến bạn cảm thấy được yêu thương?',
    ],
    'career': [
      'Nếu không sợ thất bại, bước tiếp theo của bạn sẽ là gì?',
      'Điều gì trong công việc khiến bạn thấy có ý nghĩa nhất?',
      'Bạn đang chạy theo định nghĩa thành công của ai?',
      'Nếu công việc là một người bạn, hôm nay bạn sẽ nói gì với nó?',
    ],
    'needToUnderstand': [
      'Nếu lắng nghe sâu hơn một chút, điều gì đang muốn nói với bạn?',
      'Có câu hỏi nào bạn đang tránh hỏi chính mình không?',
      'Nếu câu trả lời đã có sẵn trong lòng bạn, nó sẽ là gì?',
      'Điều gì sẽ thay đổi nếu bạn ngừng tìm kiếm câu trả lời từ bên ngoài?',
    ],
  };

  static const _actions = <String, List<String>>{
    'self_': [
      'Viết ra ba điều bạn cảm thấy hôm nay — không cần phân tích, chỉ cần ghi lại.',
      'Dành 5 phút ngồi yên, không điện thoại, không âm thanh.',
      'Tự hỏi: "Mình có đang ổn không?" — và trả lời thật lòng.',
      'Làm một điều nhỏ mà bạn từng thích hồi nhỏ.',
    ],
    'love': [
      'Viết một điều bạn muốn nói với người quan trọng, dù bạn có gửi hay không.',
      'Nghĩ về một điều bạn trân trọng ở người ấy — và nói ra nếu bạn muốn.',
      'Tự hỏi: "Mình có đang cho đi thứ mình muốn nhận lại không?"',
      'Gửi một tin nhắn không cần hồi đáp: "Mình nghĩ về bạn hôm nay."',
    ],
    'career': [
      'Dành 5 phút nghỉ không điện thoại — chỉ để cảm nhận hướng đi của mình.',
      'Viết ra một điều bạn tự hào trong công việc tuần này, dù nhỏ.',
      'Hỏi một đồng nghiệp: "Bạn có ổn không?" — chỉ vậy thôi.',
      'Tưởng tượng bạn đang kể về công việc của mình cho một đứa trẻ — bạn sẽ nói gì?',
    ],
    'needToUnderstand': [
      'Đặt tay lên tim, hít thở sâu ba lần, và tự hỏi: "Mình đang cần gì nhất?"',
      'Viết ra câu hỏi đang làm bạn trăn trở — không cần trả lời ngay.',
      'Nói chuyện với một người bạn và chỉ cần họ lắng nghe, không cần lời khuyên.',
      'Tự nhủ: "Không sao nếu mình chưa hiểu hết ngay bây giờ."',
    ],
  };

  static final _msgVault = CopyVault(_messages);
  static final _qVault = CopyVault(_questions);
  static final _actVault = CopyVault(_actions);

  static String message(String topicKey, String cardName, String meaning, String hint, {required String seed}) {
    final variant = _msgVault.pick(topicKey, seed: seed);
    return 'Lá $cardName xuất hiện như một lời mời bạn dừng lại. $variant';
  }

  static String question(String topicKey, {required String seed}) =>
      _qVault.pick(topicKey, seed: seed);

  static String action(String topicKey, {required String seed}) =>
      _actVault.pick(topicKey, seed: seed);
}

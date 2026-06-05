import '../../../core/content/copy_vault.dart';

class MoodCopy {
  static const _reflectionPrompts = <String, List<String>>{
    'stress': [
      'Điều gì đang làm bạn căng nhất hôm nay?',
      'Nếu căng thẳng này có hình dạng, nó trông như thế nào?',
      'Có điều gì nhỏ bạn có thể buông ra ngay lúc này không?',
      'Điều gì sẽ khác nếu bạn cho phép mình nghỉ 5 phút?',
    ],
    'anxiety': [
      'Hãy kể tên 5 điều bạn nhìn thấy ngay bây giờ.',
      'Cảm giác lo lắng này đến từ đâu trong cơ thể bạn?',
      'Nếu lo lắng này là một giọng nói, nó đang thì thầm điều gì?',
      'Điều gì là thật, và điều gì chỉ là kịch bản trong đầu?',
    ],
    'low_mood': [
      'Điều gì đang làm bạn nặng lòng nhất?',
      'Hôm nay có khoảnh khắc nào nhẹ hơn một chút không?',
      'Nếu bạn đối xử với mình như cách bạn đối xử với một người bạn đang buồn, bạn sẽ nói gì?',
      'Cảm giác này cần được lắng nghe, không cần bị sửa. Bạn muốn nói gì với nó?',
    ],
    'sleep_issue': [
      'Thả lỏng từng phần cơ thể...',
      'Có suy nghĩ nào đang lặp đi lặp lại khi bạn nhắm mắt không?',
      'Nếu giấc ngủ là một người bạn, tối nay bạn muốn nó mang đến điều gì?',
      'Điều gì nhỏ nhất bạn có thể làm để cơ thể biết rằng đã đến lúc nghỉ?',
    ],
    'stable_positive': [
      'Điều gì hôm nay khiến bạn thấy tốt?',
      'Khoảnh khắc nào hôm nay làm bạn mỉm cười?',
      'Có điều gì bạn muốn giữ lại từ ngày hôm nay không?',
      'Nếu ngày mai cũng như hôm nay, bạn sẽ thêm điều gì?',
    ],
    'stable': [
      'Bạn đang cảm thấy thế nào ngay lúc này?',
      'Không cần phải vui hay buồn — chỉ cần ghi nhận cảm giác hiện tại.',
      'Hôm nay có điều gì khiến bạn dừng lại một giây không?',
      'Nếu hôm nay là một chương sách, bạn sẽ đặt tên nó là gì?',
    ],
  };

  static const _suggestedActions = <String, List<String>>{
    'stress': [
      'Thử thở chậm trong 60 giây trước khi làm việc tiếp.',
      'Đứng dậy, vươn vai, uống một ngụm nước.',
      'Viết ra một điều bạn có thể kiểm soát, và một điều bạn không cần kiểm soát.',
      'Đặt tay lên bụng, thở ra dài hơn hít vào 2 giây.',
    ],
    'anxiety': [
      'Thử bài tập grounding để quay về hiện tại.',
      'Kể tên 4 thứ bạn nghe thấy, 3 thứ bạn chạm được, 2 thứ bạn ngửi thấy.',
      'Đi bộ 2 phút, chỉ tập trung vào bước chân.',
      'Nhắm mắt và tưởng tượng một nơi bạn thấy an toàn nhất.',
    ],
    'low_mood': [
      'Viết ra một điều nhỏ bạn có thể làm hôm nay.',
      'Làm một việc nhỏ chỉ mất 2 phút — gấp chăn, tưới cây, mở cửa sổ.',
      'Nghe một bài hát bạn từng thích hồi nhỏ.',
      'Nhắn tin cho một người bạn: "Mình chỉ muốn chào hôm nay."',
    ],
    'sleep_issue': [
      'Thử body scan trước khi ngủ.',
      'Tắt màn hình 15 phút trước khi lên giường.',
      'Pha một ly nước ấm, uống chậm, không vội.',
      'Viết ra một điều muốn đặt xuống trước khi ngủ.',
    ],
    'stable_positive': [
      'Ghi lại một điều tích cực hôm nay.',
      'Chia sẻ niềm vui nhỏ này với ai đó nếu bạn muốn.',
      'Chụp một bức ảnh cho khoảnh khắc này, dù không đăng lên đâu.',
      'Nói với bản thân: "Hôm nay ổn — và vậy là đủ."',
    ],
    'stable': [
      'Dành một phút để hít thở sâu.',
      'Để ý một điều bạn chưa từng để ý trong căn phòng này.',
      'Thả lỏng vai, thả lỏng hàm, thở ra từ từ.',
      'Tự hỏi: "Mình đang cần gì nhất lúc này?"',
    ],
  };

  static final _promptVault = CopyVault(_reflectionPrompts);
  static final _actionVault = CopyVault(_suggestedActions);

  static String reflectionPrompt(String stateKey, {required String seed}) =>
      _promptVault.pick(stateKey, seed: seed);

  static String suggestedAction(String stateKey, {required String seed}) =>
      _actionVault.pick(stateKey, seed: seed);
}

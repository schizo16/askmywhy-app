import 'mock_tool_model.dart';

String _pick(List<String> items, int seed) => items[seed % items.length];

class MockResultGenerator {
  final String toolId;
  final DateTime date;
  final List<String> selectedValues;

  MockResultGenerator({
    required this.toolId,
    this.selectedValues = const [],
    DateTime? date,
  }) : date = date ?? DateTime.now();

  int get _seed => (date.day * 7 + toolId.hashCode.abs()) % 97;

  String get mood {
    final moods = const ['bình ổn', 'nhẹ nhàng', 'cần nghỉ', 'đang lắng', 'hơi căng'];
    return moods[_seed % moods.length];
  }

  List<MockSection> generate({String? focus}) {
    final f = focus ?? selectedValues.firstOrNull ?? '';
    switch (toolId) {
      case 'soundscape':
        return _soundscape(f);
      case 'quick-untangle':
        return _untangle(f);
      case 'stress-reset':
        return _stressReset(f);
      case 'energy-boost':
        return _energyBoost(f);
      case 'message-pause':
        return _messagePause();
      case 'morning-ritual':
        return _morningRitual(f);
      case 'lunar-day':
        return _lunarDay(f);
      case 'daily-horoscope':
        return _horoscope(f);
      case 'bazi-preview':
        return _baziPreview(f);
      case 'daily-symbols':
        return _dailySymbols();
      case 'self-question-pack':
        return _questionPack(f);
      case 'focus-advice':
        return _focusAdvice(f);
      case 'boundaries':
        return _boundaries(f);
      case 'decision-helper':
        return _decisionHelper(f);
      case 'inner-child':
        return _innerChild(f);
      case 'emotional-profile':
        return _emotionalProfile(f);
      default:
        return [
          MockSection(
            title: 'Kết quả hôm nay',
            body: 'Dựa trên lựa chọn của bạn, hôm nay là một ngày để $mood. Hãy dành một chút thời gian để lắng nghe chính mình.',
            highlight: 'Mỗi ngày là một cơ hội để hiểu mình hơn một chút.',
          ),
          MockSection(
            title: 'Gợi ý nhẹ',
            body: 'Thử dành 5 phút để làm một điều nhỏ cho chính mình — không cần lớn lao, chỉ cần có mặt.',
          ),
        ];
    }
  }

  List<MockSection> _soundscape(String selected) {
    final tips = {
      'Mưa nhẹ': 'Tập trung, làm việc nhẹ',
      'Sóng đêm': 'Thư giãn trước khi ngủ',
      'Piano mềm': 'Đọc sách, viết lách',
      'Gió nhẹ': 'Ngồi thiền, hít thở',
      'Lửa nhỏ': 'Ngồi yên, nhìn lại ngày',
    };
    return [
      MockSection(title: 'Âm thanh đã chọn', body: selected),
      MockSection(title: 'Gợi ý sử dụng', body: tips[selected] ?? 'Thư giãn bất cứ lúc nào'),
      MockSection(title: 'Phù hợp với tâm trạng', body: 'Âm thanh này phù hợp khi bạn đang thấy $_seed% $mood hôm nay.'),
    ];
  }

  List<MockSection> _untangle(String focus) {
    final questions = {
      'cảm xúc': ['Cảm xúc này đến từ đâu?', 'Nếu nó có hình dạng, nó như thế nào?', 'Điều gì sẽ giúp bạn nhẹ hơn 1%?'],
      'công việc': ['Việc nào đang nặng nhất?', 'Có việc nào có thể để ngày mai không?', 'Một việc nhỏ bạn có thể làm ngay?'],
      'tình cảm': ['Điều bạn thật sự muốn nói là gì?', 'Người kia có thể không biết bạn đang nghĩ gì?', 'Một cách nói nhẹ hơn?'],
      'gia đình': ['Điều gì đang khiến bạn thấy nặng?', 'Bạn cần gì từ gia đình lúc này?', 'Một ranh giới nhỏ bạn có thể đặt?'],
    };
    final qs = questions[focus] ?? questions['cảm xúc']!;
    return [
      MockSection(title: 'Góc nhìn: $focus', body: 'Dưới đây là những câu hỏi giúp bạn nhìn rõ hơn.', highlight: 'Không cần trả lời hết. Chỉ cần đọc và để ý câu nào chạm đến bạn nhất.'),
      MockSection(title: '1. ${qs[0]}', body: 'Dành 30 giây để nghĩ về câu này.'),
      MockSection(title: '2. ${qs[1]}', body: 'Không cần câu trả lời hoàn hảo.'),
      MockSection(title: '3. ${qs[2]}', body: 'Chỉ một bước nhỏ thôi.'),
    ];
  }

  List<MockSection> _stressReset(String level) {
    final plans = {
      'nhẹ': ['Hít thở 3 nhịp', 'Uống một ly nước', 'Vươn vai 30 giây'],
      'vừa': ['Rời khỏi chỗ ngồi 2 phút', 'Thở 4-2-6 trong 1 phút', 'Viết ra 1 điều đang căng', 'Nghe 1 bài nhạc nhẹ'],
      'nhiều': ['Dừng việc đang làm', 'Đi ra không gian khác', 'Thở chậm 2 phút', 'Gọi/báo với ai đó nếu cần', 'Không ép mình tiếp tục'],
    };
    final steps = plans[level] ?? plans['vừa']!;
    return [
      MockSection(title: 'Mức độ: $level', body: 'Dưới đây là những bước phù hợp với mức căng thẳng bạn đang thấy.'),
      ...steps.map((s) => MockSection(title: s, body: '')),
      MockSection(title: 'Sau khi reset', body: 'Bạn không cần quay lại ngay. Cho phép mình nghỉ thêm nếu cần.', highlight: 'Căng thẳng là phản ứng tự nhiên. Bạn đang làm rất tốt khi dừng lại để chăm mình.'),
    ];
  }

  List<MockSection> _energyBoost(String level) {
    return [
      MockSection(title: 'Mức năng lượng: $level', body: 'Dựa trên mức năng lượng bạn chọn, đây là những gợi ý phù hợp.'),
      MockSection(title: 'Một việc nhỏ', body: level == 'thấp' ? 'Rời màn hình 1 phút. Uống nước.' : 'Đứng dậy vươn vai. Hít thở sâu.'),
      MockSection(title: 'Một câu nhắc', body: '"Năng lượng lên xuống là bình thường. Mình không cần lúc nào cũng 100%."'),
    ];
  }

  List<MockSection> _messagePause() {
    return [
      MockSection(title: 'Bản nháp đã làm mềm', body: 'Dưới đây là một cách diễn đạt nhẹ hơn cho tin nhắn của bạn.', highlight: 'Đây chỉ là gợi ý. Bạn luôn có thể chọn cách nói phù hợp nhất với mình.'),
      MockSection(title: 'Gợi ý', body: '"Mình muốn chia sẻ một điều... Mong bạn lắng nghe với tâm thế mở. Mình không trách ai, chỉ muốn mọi thứ nhẹ hơn."'),
      MockSection(title: 'Trước khi gửi', body: 'Dừng 10 giây. Bạn có thấy cách này ổn hơn không? Nếu chưa, bạn có thể chỉnh lại.'),
    ];
  }

  List<MockSection> _morningRitual(String intention) {
    return [
      MockSection(title: 'Ý định hôm nay: $intention', body: 'Một ritual nhỏ để bắt đầu ngày với ý định này.'),
      MockSection(title: 'Bước 1: Một nhịp thở', body: 'Hít vào 4 giây, thở ra 6 giây. Nghĩ về từ "$intention".'),
      MockSection(title: 'Bước 2: Một ưu tiên nhỏ', body: 'Hôm nay, việc gì giúp bạn tiến gần hơn đến ý định này? Chọn một việc nhỏ.'),
      MockSection(title: 'Bước 3: Một lời nhắc', body: '"Hôm nay mình chọn $intention."'),
    ];
  }

  List<MockSection> _lunarDay(String focus) {
    return [
      MockSection(title: 'Ngày hôm nay — $focus', body: 'Năng lượng hôm nay nghiêng về sự tĩnh lặng và nhìn lại.', highlight: 'Đây là góc nhìn phản tư, không phải dự đoán.'),
      MockSection(title: 'Nên làm nhẹ', body: focus == 'công việc' ? 'Sắp xếp lại bàn làm việc, viết to-do list.' : 'Dành thời gian yên tĩnh, viết vài dòng.'),
      MockSection(title: 'Nên tránh', body: 'Quyết định vội vàng, tranh luận gay gắt, ép mình quá sức.'),
      MockSection(title: 'Câu hỏi phản tư', body: '"Điều gì mình đang giữ mà thực ra không còn cần nữa?"'),
    ];
  }

  List<MockSection> _horoscope(String area) {
    return [
      MockSection(title: 'Tổng quan — $area', body: 'Hôm nay là ngày để lắng nghe nhiều hơn là hành động.'),
      MockSection(title: 'Cảm xúc', body: 'Bạn có thể thấy mình nhạy cảm hơn. Đó là điều bình thường.'),
      MockSection(title: 'Gợi ý nhỏ', body: 'Thử làm một điều chỉ vì bạn muốn — không vì ai khác.'),
    ];
  }

  List<MockSection> _baziPreview(String element) {
    return [
      MockSection(title: 'Năng lượng: $element', body: 'Năng lượng hôm nay mang tính chất của hành $element.'),
      MockSection(title: 'Điểm mạnh', body: 'Khả năng quan sát và kiên nhẫn — đây là lúc để dùng chúng.'),
      MockSection(title: 'Điều cần để ý', body: 'Đừng giữ mọi thứ trong lòng quá lâu.'),
    ];
  }

  List<MockSection> _dailySymbols() {
    final colors = const ['Lavender', 'Rose Milk', 'Pearl', 'Moon Cream', 'Soft Plum'];
    final numbers = const ['3', '5', '7', '9', '11'];
    final symbols = const ['trăng non', 'giọt nước', 'cánh hoa', 'viên đá cuội', 'ngọn nến'];
    return [
      MockSection(title: 'Màu hôm nay', body: colors[_seed % colors.length]),
      MockSection(title: 'Con số hôm nay', body: numbers[_seed % numbers.length]),
      MockSection(title: 'Biểu tượng', body: symbols[_seed % symbols.length], highlight: 'Mang theo biểu tượng này như một lời nhắc nhẹ trong ngày.'),
    ];
  }

  List<MockSection> _questionPack(String pack) {
    final questions = [
      'Điều gì đang chiếm nhiều suy nghĩ của bạn nhất lúc này?',
      'Nếu bạn có thể thay đổi một điều nhỏ hôm nay, đó là gì?',
      'Ai hoặc điều gì khiến bạn cảm thấy được hiểu?',
      'Bạn cần nghe điều gì nhất lúc này?',
      'Ngày mai, bạn muốn thức dậy với cảm giác gì?',
    ];
    return [
      MockSection(title: 'Gói: $pack', body: 'Dưới đây là những câu hỏi dành cho bạn.', highlight: 'Không có câu trả lời đúng sai. Chỉ có những điều bạn nhận ra.'),
      ...questions.map((q) => MockSection(title: q, body: '')),
    ];
  }

  List<MockSection> _focusAdvice(String combo) {
    return [
      MockSection(title: 'Trạng thái hôm nay', body: 'Dựa trên lựa chọn của bạn, đây là gợi ý phù hợp.'),
      MockSection(title: 'Việc nên ưu tiên', body: 'Những việc cần sự tập trung vừa phải, không nên ép mình.'),
      MockSection(title: 'Một hành động 10 phút', body: 'Chọn một việc nhỏ và bắt đầu ngay. Không cần hoàn thành.'),
    ];
  }

  List<MockSection> _boundaries(String situation) {
    final sentences = {
      'công việc': '"Mình cảm ơn vì đã tin tưởng, nhưng lần này mình chưa nhận thêm được."',
      'gia đình': '"Con/Mình cần một chút thời gian cho bản thân. Mình sẽ quay lại sau."',
      'bạn bè': '"Mình rất quý bạn, nhưng hôm nay mình cần ở một mình một chút."',
      'tình cảm': '"Mình cần nói điều này một cách nhẹ nhàng: mình cảm thấy..."',
    };
    return [
      MockSection(title: 'Tình huống: $situation', body: 'Đặt ranh giới không có nghĩa là đẩy người khác ra xa.', highlight: 'Bạn có quyền nói không. Đó không phải là ích kỷ.'),
      MockSection(title: 'Một cách nói', body: sentences[situation] ?? sentences['công việc']!),
    ];
  }

  List<MockSection> _decisionHelper(String focus) {
    return [
      MockSection(title: 'Điều quan trọng nhất với bạn', body: focus.isNotEmpty ? focus : 'Hãy nghĩ về điều quan trọng nhất.'),
      MockSection(title: 'La bàn quyết định', body: 'Khi bạn đứng giữa hai lựa chọn, hãy hỏi: lựa chọn nào đưa bạn gần hơn đến điều quan trọng nhất?', highlight: 'Hầu hết các quyết định đều có thể điều chỉnh sau.'),
      MockSection(title: 'Gợi ý', body: 'Nếu chưa rõ, hãy thử một bước nhỏ trước khi quyết định toàn bộ.'),
    ];
  }

  List<MockSection> _innerChild(String need) {
    final affirmations = {
      'được lắng nghe': 'Mình nghe thấy bạn. Mình ở đây với bạn.',
      'được nghỉ': 'Bạn xứng đáng được nghỉ ngơi. Không cần phải làm gì cả.',
      'được an toàn': 'Bạn đang an toàn. Mình sẽ bảo vệ bạn.',
    };
    return [
      MockSection(title: 'Điều bạn cần: $need', body: 'Đứa trẻ bên trong bạn đang cần điều này.', highlight: 'Bạn có thể tự cho mình điều mà trước đây bạn không nhận được.'),
      MockSection(title: 'Một lời nhắn cho chính mình', body: affirmations[need] ?? 'Bạn làm tốt lắm rồi.'),
      MockSection(title: 'Một hành động nhỏ', body: 'Hôm nay, làm một điều mà bạn thích hồi nhỏ.'),
    ];
  }

  List<MockSection> _emotionalProfile(String traits) {
    return [
      MockSection(title: 'Hồ sơ của bạn', body: 'Dựa trên những gì bạn chia sẻ, đây là cách bạn thường phản ứng với cảm xúc.'),
      MockSection(title: 'Cảm xúc hay gặp', body: 'Bạn thường thấy mình ở trạng thái $mood.'),
      MockSection(title: 'Điều giúp bạn ổn hơn', body: 'Những hoạt động nhẹ nhàng, thời gian yên tĩnh và viết ra suy nghĩ.'),
    ];
  }
}

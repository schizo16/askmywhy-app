import 'mock_tool_model.dart';

final List<MockTool> allMockTools = [
  // ═══════════════════════════════════════════════
  // A. CHĂM MÌNH — care tools (checklist + chips)
  // ═══════════════════════════════════════════════

  MockTool(
    id: 'soundscape', route: '/soundscape',
    title: 'Âm thanh thư giãn',
    subtitle: 'Chọn một tầng âm thanh nhẹ để đưa tâm trí về hiện tại.',
    iconKey: 'headphones', category: 'Chăm mình', variant: MockToolVariant.picker,
    sections: [
      MockSection(title: 'Mưa nhẹ', body: 'Tiếng mưa rơi đều trên mái, giúp đầu óc chậm lại.'),
      MockSection(title: 'Sóng đêm', body: 'Nhịp sóng vỗ nhẹ vào bờ, như hơi thở của biển đêm.'),
      MockSection(title: 'Piano mềm', body: 'Những nốt piano rải chậm, không vội, không cần hiểu.'),
      MockSection(title: 'Gió nhẹ', body: 'Tiếng gió qua tán lá, một cảm giác như đang ngồi ngoài hiên.'),
      MockSection(title: 'Lửa nhỏ', body: 'Tiếng lửa tí tách, ấm và đều, như có ai đang ngồi cạnh.'),
    ],
    completionTitle: 'Âm thanh đã chọn',
    completionBody: 'Hãy để âm thanh này chạy nền trong lúc bạn nghỉ ngơi hoặc làm việc nhẹ.',
    safetyNote: 'Âm thanh là bản xem trước — không cần tai nghe, chỉ cần tưởng tượng.',
  ),

  MockTool(
    id: 'one-minute-reset', route: '/one-minute-reset',
    title: 'Thử thách 1 phút',
    subtitle: 'Một phút thôi — dừng lại, thả lỏng và chọn một việc nhỏ.',
    iconKey: 'timer', category: 'Chăm mình',
    checklist: ['Thả lỏng vai — nâng lên, thả xuống, 3 lần', 'Hít vào chậm 4 giây, thở ra 6 giây, 3 nhịp', 'Đặt điện thoại xuống, nhìn ra xa 60 giây', 'Chọn một việc nhỏ để làm tiếp theo'],
    sections: [
      MockSection(title: 'Thả lỏng vai', body: 'Hít vào, nâng vai lên gần tai. Thở ra, thả vai xuống thật chậm. Làm 3 lần.'),
      MockSection(title: 'Hít vào chậm', body: 'Hít vào trong 4 giây, giữ 2 giây, thở ra 6 giây. Lặp lại 3 nhịp.'),
      MockSection(title: 'Đặt điện thoại xuống một chút', body: 'Chỉ 60 giây thôi — úp điện thoại xuống, nhìn ra xa.', highlight: 'Đôi khi việc nhỏ nhất cũng là việc khó nhất.'),
      MockSection(title: 'Chọn một việc nhỏ sau khi xong', body: 'Rót một ly nước, đứng dậy vươn vai, hoặc chỉ cần mỉm cười với chính mình.'),
    ],
    completionTitle: 'Bạn đã hoàn thành 1 phút reset!',
    completionBody: 'Một phút nhỏ có thể thay đổi nhịp của cả ngày.',
  ),

  MockTool(
    id: 'eye-rest', route: '/eye-rest',
    title: 'Nghỉ mắt',
    subtitle: 'Một bài tập nhỏ để mắt bạn được nghỉ sau thời gian dài nhìn màn hình.',
    iconKey: 'visibility', category: 'Chăm mình',
    checklist: ['Nhìn xa — tìm điểm xa nhất, giữ 20 giây', 'Chớp mắt chậm — 5 lần, mỗi lần 3 giây', 'Thả lỏng trán — massage nhẹ thái dương', 'Quay lại nhẹ hơn'],
    sections: [
      MockSection(title: 'Nhìn xa', body: 'Tìm một điểm xa nhất bạn có thể thấy qua cửa sổ. Giữ ánh nhìn ở đó trong 20 giây.'),
      MockSection(title: 'Chớp mắt chậm', body: 'Nhắm mắt thật chậm 3 giây, mở ra 3 giây. Lặp 5 lần.', highlight: 'Chớp mắt chậm giúp tiết nước mắt tự nhiên, giảm khô và mỏi.'),
    ],
    completionTitle: 'Mắt bạn đã được nghỉ!',
    completionBody: 'Bạn có thể làm lại sau mỗi 30 phút làm việc.',
  ),

  MockTool(
    id: 'quick-untangle', route: '/quick-untangle',
    title: 'Gỡ rối nhanh',
    subtitle: 'Khi đầu óc đang xoắn lại — chọn một góc nhìn để gỡ từng sợi.',
    iconKey: 'psychology', category: 'Chăm mình',
    actionChips: ['cảm xúc', 'công việc', 'tình cảm', 'gia đình'],
    sections: [
      MockSection(title: 'Điều đang làm mình nặng là gì?', body: 'Gọi tên một điều — không cần phân tích sâu.'),
      MockSection(title: 'Việc nhỏ nhất mình có thể làm là gì?', body: 'Không cần giải quyết toàn bộ. Chỉ một bước rất nhỏ.', highlight: 'Bạn không cần phải gỡ hết mọi thứ ngay lúc này.'),
    ],
    completionTitle: 'Gợi ý gỡ rối',
    completionBody: 'Những câu hỏi này giúp bạn nhìn rõ hơn. Chọn một câu để suy ngẫm.',
    safetyNote: 'Gỡ rối không có nghĩa là phải giải quyết hết. Nhận ra đã là một bước.',
  ),

  MockTool(
    id: 'stress-reset', route: '/stress-reset',
    title: 'Reset sau căng thẳng',
    subtitle: 'Chọn mức độ căng bạn đang thấy để có kế hoạch phù hợp.',
    iconKey: 'healing', category: 'Chăm mình',
    actionChips: ['nhẹ', 'vừa', 'nhiều'],
    sections: [
      MockSection(title: 'Nhận diện', body: 'Căng thẳng đang ở đâu trong cơ thể bạn? Vai? Hàm? Bụng? Chỉ cần nhận ra.'),
      MockSection(title: 'Hạ nhịp', body: 'Đặt tay lên ngực. Hít vào 4 giây, thở ra 6 giây. 5 nhịp.', highlight: 'Thở ra dài hơn hít vào giúp kích hoạt hệ thần kinh nghỉ.'),
    ],
    completionTitle: 'Kế hoạch reset',
    completionBody: 'Làm theo từng bước. Bạn không cần vội.',
    safetyNote: 'Căng thẳng là phản ứng tự nhiên. Không có gì sai khi bạn thấy căng.',
  ),

  MockTool(
    id: 'energy-boost', route: '/energy-boost',
    title: 'Nạp năng lượng nhẹ',
    subtitle: 'Chọn mức năng lượng hiện tại để nhận gợi ý phù hợp.',
    iconKey: 'bolt', category: 'Chăm mình',
    actionChips: ['thấp', 'vừa', 'ổn'],
    sections: [
      MockSection(title: 'Cơ thể cần gì?', body: 'Có phải bạn đang đói, khát, hay ngồi quá lâu? Đôi khi năng lượng thấp chỉ là tín hiệu từ cơ thể.'),
      MockSection(title: 'Một câu nhắc nhẹ', body: '"Mình không cần phải có năng lượng cao suốt cả ngày."', highlight: 'Năng lượng lên xuống là bình thường.'),
    ],
    completionTitle: 'Gợi ý nạp năng lượng',
    completionBody: 'Bắt đầu với một việc nhỏ — năng lượng sẽ theo sau.',
  ),

  MockTool(
    id: 'message-pause', route: '/message-pause',
    title: 'Bình tĩnh trước khi nhắn tin',
    subtitle: 'Một khoảng dừng nhỏ trước khi bạn gửi tin nhắn trong lúc cảm xúc đang dâng.',
    iconKey: 'chat_bubble_outline', category: 'Chăm mình', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Gợi ý', body: 'Viết ra điều bạn định nói. Ứng dụng sẽ gợi ý một cách diễn đạt nhẹ hơn — không phải để kiểm duyệt bạn, mà để bạn có thêm lựa chọn.', highlight: 'Bạn luôn có quyền chọn cách nói phù hợp nhất với mình.'),
    ],
    completionTitle: 'Đã lưu bản nháp',
    completionBody: 'Đọc lại trước khi gửi. Bạn có toàn quyền chỉnh sửa.',
  ),

  MockTool(
    id: 'morning-ritual', route: '/morning-ritual',
    title: 'Routine buổi sáng',
    subtitle: 'Chọn ý định cho hôm nay để bắt đầu ngày mới nhẹ nhàng hơn.',
    iconKey: 'wb_sunny', category: 'Chăm mình',
    actionChips: ['bình tĩnh', 'tập trung', 'nhẹ nhàng', 'biết ơn'],
    sections: [
      MockSection(title: 'Hôm nay mình cần gì?', body: 'Trước khi với lấy điện thoại, dành 10 giây để hỏi bản thân.'),
      MockSection(title: 'Một nhịp thở', body: 'Hít vào 4 giây, giữ 2, thở ra 6. Một nhịp là đủ.', highlight: 'Buổi sáng không cần phải vội.'),
    ],
    completionTitle: 'Ritual của bạn',
    completionBody: 'Mang ý định này theo suốt ngày hôm nay.',
  ),

  // ═══════════════════════════════════════════════
  // B. KHÁM PHÁ — reflection/deep-dive tools
  // ═══════════════════════════════════════════════

  MockTool(
    id: 'lunar-day', route: '/lunar-day',
    title: 'Lịch vạn niên hôm nay',
    subtitle: 'Chọn một góc nhìn để xem gợi ý phản tư từ ngày hôm nay.',
    iconKey: 'nights_stay', category: 'Khám phá',
    actionChips: ['cảm xúc', 'công việc', 'kết nối'],
    sections: [
      MockSection(title: 'Ngày hôm nay', body: 'Hôm nay là một ngày mang năng lượng nhẹ, thích hợp cho việc nhìn lại và sắp xếp những điều nhỏ.'),
    ],
    completionTitle: 'Gợi ý hôm nay',
    completionBody: 'Một góc nhìn phản tư, không phải dự đoán.',
    safetyNote: 'Đây là góc nhìn phản tư, không phải dự đoán hay định mệnh.',
  ),

  MockTool(
    id: 'daily-horoscope', route: '/daily-horoscope',
    title: 'Tử vi hôm nay',
    subtitle: 'Chọn lĩnh vực bạn muốn xem để có gợi ý phù hợp.',
    iconKey: 'star', category: 'Khám phá',
    actionChips: ['cảm xúc', 'công việc', 'tình cảm'],
    sections: [
      MockSection(title: 'Tổng quan', body: 'Hôm nay là ngày để lắng nghe bản thân nhiều hơn là hành động.', highlight: 'Bạn có thể xem như một góc nhìn phản tư.'),
    ],
    completionTitle: 'Tử vi hôm nay',
    completionBody: 'Một gợi ý nhẹ, không phải lời tiên tri.',
    safetyNote: 'Tử vi là công cụ phản tư, không phải dự đoán tương lai.',
  ),

  MockTool(
    id: 'bazi-preview', route: '/bazi-preview',
    title: 'Bát tự — Bản xem trước',
    subtitle: 'Chọn hành bạn muốn khám phá để xem năng lượng nổi bật.',
    iconKey: 'balance', category: 'Khám phá',
    actionChips: ['Mộc', 'Hoả', 'Thổ', 'Kim', 'Thuỷ'],
    sections: [
      MockSection(title: 'Năng lượng nổi bật', body: 'Năng lượng hôm nay mang tính chất riêng, giúp bạn hiểu thêm về xu hướng tự nhiên của mình.', highlight: 'Bản xem trước — khi bạn nhập đầy đủ thông tin, phần này sẽ cá nhân hóa hơn.'),
    ],
    completionTitle: 'Bát tự hôm nay',
    completionBody: 'Một góc nhìn phản tư từ năng lượng ngày sinh.',
    safetyNote: 'Bát tự là hệ thống phản tư cổ xưa, không phải công cụ dự đoán số phận.',
  ),

  MockTool(
    id: 'daily-symbols', route: '/daily-symbols',
    title: 'Màu sắc & con số hôm nay',
    subtitle: 'Rút một biểu tượng nhẹ để mang theo trong ngày.',
    iconKey: 'palette', category: 'Khám phá',
    actionChips: ['Rút biểu tượng hôm nay'],
    sections: [
      MockSection(title: 'Ý nghĩa', body: 'Mỗi ngày mang một màu sắc và con số riêng — như một lời nhắc nhẹ để bạn chú ý đến điều gì đó.', highlight: 'Không có biểu tượng nào là "đúng" hay "sai". Đây chỉ là một cách để bạn dừng lại và nhìn quanh.'),
    ],
    completionTitle: 'Biểu tượng hôm nay',
    completionBody: 'Mang theo biểu tượng này như một lời nhắc nhẹ.',
  ),

  MockTool(
    id: 'self-question-pack', route: '/self-question-pack',
    title: 'Bộ câu hỏi tự hiểu mình',
    subtitle: 'Chọn một gói câu hỏi phù hợp với cảm xúc hiện tại.',
    iconKey: 'help_outline', category: 'Khám phá',
    variant: MockToolVariant.picker,
    sections: [
      MockSection(title: 'Khi mình thấy mệt', body: 'Câu hỏi giúp bạn nhận ra điều gì đang lấy năng lượng.'),
      MockSection(title: 'Khi mình muốn được lắng nghe', body: 'Câu hỏi giúp bạn lắng nghe chính mình.'),
      MockSection(title: 'Khi mình cần quyết định', body: 'Câu hỏi giúp bạn nhìn rõ điều quan trọng.'),
      MockSection(title: 'Khi mình thấy cô đơn', body: 'Câu hỏi giúp bạn kết nối lại với chính mình.'),
      MockSection(title: 'Khi mình không biết mình muốn gì', body: 'Câu hỏi giúp bạn chạm vào điều đang ẩn.'),
    ],
    completionTitle: 'Bộ câu hỏi của bạn',
    completionBody: '5 câu hỏi để bạn suy ngẫm. Chọn một câu để giữ lại.',
    safetyNote: 'Không có câu trả lời đúng sai. Mỗi câu hỏi là một lời mời nhìn lại.',
  ),

  MockTool(
    id: 'soft-personality-test', route: '/soft-personality-test',
    title: 'Test tính cách nhẹ',
    subtitle: 'Một bài quiz ngắn để hiểu thêm về cách mình phản ứng.',
    iconKey: 'lightbulb_outline', category: 'Khám phá', variant: MockToolVariant.quiz,
    sections: [
      MockSection(title: 'Xu hướng của bạn', body: 'Bạn có xu hướng quan sát trước khi phản ứng — điểm mạnh giúp bạn cân nhắc hơn.'),
      MockSection(title: 'Cách bạn xử lý cảm xúc', body: 'Bạn thường xử lý bên trong trước khi chia sẻ — hiểu mình sâu nhưng đôi khi giữ một mình.'),
      MockSection(title: 'Gợi ý nhẹ', body: 'Mỗi tuần, thử chia sẻ một điều với người bạn tin tưởng.'),
    ],
    safetyNote: 'Đây là bài trắc nghiệm vui, không phải đánh giá tâm lý chuyên môn.',
  ),

  MockTool(
    id: 'focus-advice', route: '/focus-advice',
    title: 'Gợi ý công việc & học tập',
    subtitle: 'Chọn mức năng lượng và loại công việc để có gợi ý.',
    iconKey: 'school', category: 'Khám phá',
    actionChips: ['năng lượng thấp — việc nhẹ', 'năng lượng vừa — việc chính', 'năng lượng cao — sáng tạo'],
    sections: [
      MockSection(title: 'Nguyên tắc', body: 'Làm việc theo nhịp năng lượng của mình, không phải theo đồng hồ.', highlight: 'Năng lượng thay đổi mỗi ngày là bình thường.'),
    ],
    completionTitle: 'Gợi ý hôm nay',
    completionBody: 'Chọn một việc và làm trong 10 phút. Không cần hoàn thành.',
  ),

  MockTool(
    id: 'letter-to-self', route: '/letter-to-self',
    title: 'Thư gửi bản thân',
    subtitle: 'Viết một lá thư ngắn cho chính mình.',
    iconKey: 'edit_note', category: 'Khám phá', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Gợi ý', body: 'Viết về điều bạn muốn nhắc mình nhớ hôm nay, điều bạn muốn buông xuống, hoặc một lời động viên nhẹ.'),
    ],
    safetyNote: 'Lá thư này chỉ dành cho bạn.',
  ),

  MockTool(
    id: 'love-language-mini', route: '/love-language-mini',
    title: 'Love Language Mini',
    subtitle: 'Quiz ngắn để hiểu cách bạn nhận và thể hiện sự quan tâm.',
    iconKey: 'favorite', category: 'Khám phá', variant: MockToolVariant.quiz,
    sections: [
      MockSection(title: 'Cách bạn nhận sự quan tâm', body: 'Bạn cảm nhận được sự quan tâm qua những hành động nhỏ hằng ngày.'),
      MockSection(title: 'Cách bạn dễ bị tổn thương', body: 'Khi những hành động nhỏ biến mất, bạn dễ cảm thấy không được để ý.'),
      MockSection(title: 'Một cách nói rõ hơn', body: '"Em/mình cảm thấy được quan tâm nhất khi..." — món quà cho cả hai.'),
    ],
    safetyNote: 'Không có ngôn ngữ yêu thương nào đúng hay sai.',
  ),

  MockTool(
    id: 'boundaries', route: '/boundaries',
    title: 'Ranh giới cá nhân',
    subtitle: 'Chọn tình huống để xem một cách nói nhẹ nhàng.',
    iconKey: 'shield', category: 'Khám phá',
    actionChips: ['công việc', 'gia đình', 'bạn bè', 'tình cảm'],
    sections: [
      MockSection(title: 'Điều mình đang gồng', body: 'Có điều gì bạn đang làm mà thực ra không muốn?', highlight: 'Nói "không" với người khác đôi khi là nói "có" với chính mình.'),
    ],
    completionTitle: 'Một cách nói',
    completionBody: 'Bạn có quyền đặt ranh giới. Đó không phải là ích kỷ.',
  ),

  MockTool(
    id: 'decision-helper', route: '/decision-helper',
    title: 'Quyết định hôm nay',
    subtitle: 'Chọn điều quan trọng nhất với bạn lúc này để có la bàn quyết định.',
    iconKey: 'trip_origin', category: 'Khám phá',
    actionChips: ['sự an toàn', 'tự do', 'kết nối', 'phát triển', 'bình yên'],
    sections: [
      MockSection(title: 'Điều quan trọng nhất', body: 'Khi bạn biết điều gì quan trọng nhất, quyết định sẽ rõ hơn.', highlight: 'Hầu hết các quyết định đều có thể điều chỉnh sau.'),
    ],
    completionTitle: 'La bàn quyết định',
    completionBody: 'Chọn hướng đi gần với điều quan trọng nhất với bạn.',
  ),

  MockTool(
    id: 'inner-child', route: '/inner-child',
    title: 'Inner Child',
    subtitle: 'Chọn điều bạn cần lúc này để kết nối với phần nhỏ bé bên trong.',
    iconKey: 'child_care', category: 'Khám phá',
    actionChips: ['được lắng nghe', 'được nghỉ', 'được an toàn'],
    sections: [
      MockSection(title: 'Một điều mình từng cần', body: 'Hồi nhỏ, có điều gì bạn cần mà không nhận được?', highlight: 'Bạn có thể tự cho mình điều đó bây giờ.'),
    ],
    completionTitle: 'Lời nhắn cho chính mình',
    completionBody: 'Bạn xứng đáng được yêu thương — từ chính mình trước tiên.',
    safetyNote: 'Nếu bạn thấy cần, hãy nói chuyện với người bạn tin tưởng.',
  ),

  MockTool(
    id: 'shadow-prompt', route: '/shadow-prompt',
    title: 'Shadow Prompt',
    subtitle: 'Viết ra điều bạn đang né tránh — nhẹ nhàng thôi.',
    iconKey: 'contrast', category: 'Khám phá', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Gợi ý', body: 'Điều gì bạn đang né tránh? Không cần phải mở tất cả ra hôm nay. Chỉ cần biết nó đang ở đó.', highlight: 'Những điều mình né tránh không làm mình yếu đi.'),
    ],
    safetyNote: 'Nếu bạn thấy quá nặng, hãy dừng lại và quay về những điều nhẹ nhàng hơn.',
  ),

  MockTool(
    id: 'dream-journal', route: '/dream-journal',
    title: 'Dream Journal',
    subtitle: 'Ghi lại giấc mơ và cảm giác còn đọng lại.',
    iconKey: 'dark_mode', category: 'Khám phá', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Gợi ý', body: 'Bạn nhớ gì về giấc mơ đêm qua? Một hình ảnh, một cảm giác, một người? Chỉ cần những mảnh vụn đầu tiên.'),
    ],
    safetyNote: 'Giấc mơ là biểu tượng từ tiềm thức. Đừng phân tích quá sâu.',
  ),

  // ═══════════════════════════════════════════════
  // C. INSIGHT — expandable cards + selection
  // ═══════════════════════════════════════════════

  MockTool(
    id: 'mood-pattern-preview', route: '/mood-pattern-preview',
    title: 'Mood Pattern Preview',
    subtitle: 'Khám phá các mẫu cảm xúc — chạm vào từng mục để xem chi tiết.',
    iconKey: 'timeline', category: 'Insight',
    expandable: true,
    actionChips: ['Để ý khung giờ dễ mệt', 'Để ý cảm xúc hay gặp', 'Để ý điều giúp mình nhẹ hơn'],
    sections: [
      MockSection(title: 'Cảm xúc hay xuất hiện', body: '"Bình ổn" và "hơi mệt" là hai trạng thái nhiều nhất — khá phổ biến với nhịp sống hiện tại.', highlight: 'Khi bạn check-in thường xuyên hơn, biểu đồ này sẽ phản ánh chính xác nhịp cảm xúc của bạn.'),
      MockSection(title: 'Khung giờ dễ mệt', body: 'Bạn thường check-in với cảm xúc "mệt" vào đầu giờ chiều — có thể cơ thể cần một khoảng nghỉ ngắn vào giờ này.'),
      MockSection(title: 'Điều nên để ý', body: 'Nếu "mệt" lặp lại nhiều ngày liên tục, đó có thể là tín hiệu cần nghỉ ngơi nhiều hơn.'),
      MockSection(title: 'Gợi ý tuần này', body: 'Thử dành 5 phút nghỉ giữa giờ chiều — rời màn hình, uống nước, hít thở.'),
    ],
    completionTitle: 'Đã chọn điều cần để ý',
    completionBody: 'Bạn sẽ được nhắc nhẹ về điều này trong tuần.',
  ),

  MockTool(
    id: 'recommendation-history', route: '/recommendation-history',
    title: 'Lịch sử gợi ý',
    subtitle: 'Xem lại những gợi ý bạn đã nhận — chạm để mở rộng.',
    iconKey: 'history', category: 'Insight',
    expandable: true,
    sections: [
      MockSection(title: 'Hôm qua', body: 'Gợi ý: Dành 5 phút thở chậm trước khi ngủ. Bạn đã làm chưa?', highlight: 'Khi check-in đều đặn hơn, lịch sử này sẽ là nhật ký hành trình lắng nghe bản thân.'),
      MockSection(title: '2 ngày trước', body: 'Gợi ý: Viết ra một điều bạn biết ơn hôm nay.'),
      MockSection(title: '3 ngày trước', body: 'Gợi ý: Thử Grounding 5-4-3-2-1 khi thấy đầu óc quay cuồng.'),
      MockSection(title: '4 ngày trước', body: 'Gợi ý: Uống một ly nước đầy và hít thở 3 nhịp.'),
      MockSection(title: '5 ngày trước', body: 'Gợi ý: Đi bộ 5 phút không điện thoại.'),
    ],
  ),

  MockTool(
    id: 'emotion-map', route: '/emotion-map',
    title: 'Bản đồ cảm xúc',
    subtitle: 'Chạm vào từng tầng cảm xúc để khám phá.',
    iconKey: 'map', category: 'Insight',
    expandable: true,
    actionChips: ['Chọn "nhẹ" làm trọng tâm', 'Chọn "căng" làm trọng tâm', 'Chọn "tích cực" làm trọng tâm'],
    sections: [
      MockSection(title: 'Nhẹ', body: 'Những khoảnh khắc bình yên chiếm phần lớn thời gian — tín hiệu tốt.', highlight: 'Bản đồ này sẽ chi tiết hơn khi bạn check-in thường xuyên.'),
      MockSection(title: 'Căng', body: 'Căng thẳng xuất hiện rải rác, thường vào giữa tuần.'),
      MockSection(title: 'Trống', body: 'Cảm giác trống rỗng xuất hiện ít nhưng khi có thì kéo dài.'),
      MockSection(title: 'Tích cực', body: 'Khoảnh khắc vui xuất hiện vào cuối tuần.'),
    ],
    completionTitle: 'Đã chọn trọng tâm',
    completionBody: 'Bạn sẽ được gợi ý dựa trên trọng tâm này.',
  ),

  MockTool(
    id: 'trigger-tracker', route: '/trigger-tracker',
    title: 'Trigger Tracker',
    subtitle: 'Nhận diện điều kéo mood xuống và điều giúp bạn nhẹ hơn.',
    iconKey: 'track_changes', category: 'Insight',
    expandable: true,
    actionChips: ['Theo dõi trigger chính', 'Ghi nhận điều giúp mình nhẹ hơn'],
    sections: [
      MockSection(title: 'Điều hay kéo mood xuống', body: 'Thiếu ngủ, bỏ bữa, trò chuyện căng thẳng xuất hiện nhiều nhất.', highlight: 'Nhận diện trigger không phải để tránh né — mà để chuẩn bị tinh thần tốt hơn.'),
      MockSection(title: 'Điều giúp mình nhẹ hơn', body: 'Uống đủ nước, đi bộ ngắn, viết một dòng.'),
      MockSection(title: 'Pattern nhỏ', body: 'Bạn thấy khá hơn sau khi làm việc gì đó bằng tay.'),
    ],
    completionTitle: 'Đã chọn',
    completionBody: 'Bạn sẽ thấy gợi ý dựa trên lựa chọn này.',
  ),

  MockTool(
    id: 'energy-timeline', route: '/energy-timeline',
    title: 'Energy Timeline',
    subtitle: 'Xem năng lượng thay đổi thế nào trong ngày.',
    iconKey: 'show_chart', category: 'Insight',
    expandable: true,
    actionChips: ['Tối ưu buổi sáng', 'Tối ưu buổi chiều', 'Tối ưu buổi tối'],
    sections: [
      MockSection(title: 'Sáng', body: 'Năng lượng trung bình đến cao — thời điểm tốt cho việc cần tập trung.', highlight: 'Đường cong này là bản xem trước — sẽ chính xác hơn khi bạn check-in đều đặn.'),
      MockSection(title: 'Trưa', body: 'Năng lượng giảm nhẹ sau bữa trưa — cơ thể tự nhiên muốn nghỉ.'),
      MockSection(title: 'Chiều', body: 'Hồi phục nhẹ đầu giờ chiều, giảm dần sau đó.'),
      MockSection(title: 'Tối', body: 'Năng lượng thấp dần — tín hiệu tự nhiên chuẩn bị ngủ.'),
    ],
    completionTitle: 'Đã chọn khung giờ',
    completionBody: 'Bạn sẽ nhận gợi ý tối ưu cho khung giờ này.',
  ),

  MockTool(
    id: 'care-score', route: '/care-score',
    title: 'Weekly Care Score',
    subtitle: 'Xem mức độ bạn đã chăm sóc bản thân tuần này.',
    iconKey: 'scoreboard', category: 'Insight',
    expandable: true,
    actionChips: ['Cải thiện "lắng nghe mình"', 'Cải thiện "chăm cơ thể"', 'Cải thiện "nghỉ ngơi"'],
    sections: [
      MockSection(title: 'Lắng nghe mình', body: 'Check-in 4/7 ngày — khởi đầu tốt.', highlight: 'Đây không phải điểm số đánh giá bạn. Đây là tấm gương để nhìn lại.'),
      MockSection(title: 'Nghỉ ngơi', body: 'Bài tập thư giãn 3 lần tuần này.'),
      MockSection(title: 'Viết lại', body: 'Journal 2 lần — ghi lại giúp bạn hiểu mình hơn.'),
      MockSection(title: 'Chăm cơ thể', body: 'Theo dõi uống nước và vận động nhẹ.'),
    ],
    completionTitle: 'Mục tiêu tuần tới',
    completionBody: 'Tập trung vào một điều nhỏ để cải thiện.',
    safetyNote: 'Mỗi tuần mỗi khác — không cần so sánh.',
  ),

  // ═══════════════════════════════════════════════
  // D. CÁ NHÂN — profile/settings shells
  // ═══════════════════════════════════════════════

  MockTool(
    id: 'emotional-profile', route: '/emotional-profile',
    title: 'Hồ sơ cảm xúc',
    subtitle: 'Chọn những trait phù hợp để tạo hồ sơ.',
    iconKey: 'personality', category: 'Cá nhân',
    actionChips: ['hay quan sát', 'dễ đồng cảm', 'thích yên tĩnh', 'suy nghĩ nhiều', 'cần thời gian một mình'],
    sections: [
      MockSection(title: 'Cảm xúc hay gặp', body: '"Bình ổn" và "hơi mệt" — rất phổ biến.', highlight: 'Hồ sơ này sẽ đầy đủ hơn khi bạn check-in thường xuyên.'),
      MockSection(title: 'Cách bạn thường phản ứng', body: 'Bạn có xu hướng giữ cảm xúc và tự xử lý trước khi chia sẻ.'),
    ],
    completionTitle: 'Hồ sơ của bạn',
    completionBody: 'Một bức tranh nhẹ về cách bạn cảm nhận thế giới.',
  ),

  MockTool(
    id: 'saved-cards', route: '/saved-cards',
    title: 'Bộ sưu tập thẻ đã lưu',
    subtitle: 'Những thẻ chia sẻ và khoảnh khắc bạn đã giữ lại.',
    iconKey: 'bookmark', category: 'Cá nhân',
    expandable: true,
    sections: [
      MockSection(title: 'Thẻ đã lưu gần đây', body: 'Bạn chưa lưu thẻ nào. Khi bạn tạo và lưu thẻ chia sẻ, nó sẽ xuất hiện ở đây.', highlight: 'Mỗi thẻ là một khoảnh khắc bạn muốn giữ lại.'),
      MockSection(title: 'Cách lưu thẻ', body: 'Sau mỗi lần xem Insight hoặc Tarot, bạn có thể tạo thẻ chia sẻ và lưu lại.'),
    ],
  ),

  MockTool(
    id: 'vibe-settings', route: '/vibe-settings',
    title: 'Tuỳ chỉnh vibe',
    subtitle: 'Chọn phong cách hiển thị phù hợp với bạn.',
    iconKey: 'palette', category: 'Cá nhân',
    variant: MockToolVariant.picker,
    sections: [
      MockSection(title: 'Lunar', body: 'Tông tím ấm — mặc định, dịu nhẹ như ánh trăng.'),
      MockSection(title: 'Rose', body: 'Tông hồng đất — ấm áp như cánh hoa hồng khô.'),
      MockSection(title: 'Dream', body: 'Tông xanh dream — nhẹ nhàng như giấc mơ buổi sáng.'),
      MockSection(title: 'Forest', body: 'Tông xanh rừng — tươi mát như đi dạo trong rừng.'),
    ],
    completionTitle: 'Vibe đã chọn',
    completionBody: 'Bản xem trước — tuỳ chỉnh đầy đủ sẽ có trong bản sau.',
    safetyNote: 'Bản xem trước — tuỳ chỉnh màu sắc đầy đủ sẽ có trong bản sau.',
  ),

  MockTool(
    id: 'privacy-center', route: '/privacy-center',
    title: 'Quyền riêng tư',
    subtitle: 'Quản lý dữ liệu và quyền riêng tư của bạn.',
    iconKey: 'security', category: 'Cá nhân',
    expandable: true,
    sections: [
      MockSection(title: 'Dữ liệu local', body: 'Tất cả dữ liệu được lưu trên thiết bị. Bạn hoàn toàn kiểm soát.', highlight: 'Không có dữ liệu nào được gửi lên máy chủ.'),
      MockSection(title: 'Tài khoản trong bản sau', body: 'Tạo tài khoản để đồng bộ dữ liệu giữa các thiết bị — hoàn toàn tuỳ chọn.'),
      MockSection(title: 'Xuất/xoá dữ liệu trong bản sau', body: 'Tính năng xuất và xoá dữ liệu sẽ có trong bản cập nhật sau. Hiện tại, bạn có thể xoá bằng cách gỡ cài đặt app.'),
    ],
  ),

  // ═══════════════════════════════════════════════
  // E. SÁNG TẠO — 12 unique creative tools
  // ═══════════════════════════════════════════════

  MockTool(
    id: 'mood-cookie', route: '/mood-cookie',
    title: 'Bánh may mắn cảm xúc',
    subtitle: 'Chạm để mở một chiếc bánh fortune cookie — bên trong là thông điệp dành riêng cho tâm trạng hôm nay.',
    iconKey: 'bakery_dining', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Mở bánh may mắn'],
    sections: [
      MockSection(title: 'Bánh may mắn của bạn', body: 'Mỗi ngày một thông điệp khác nhau. Không phải tiên tri — chỉ là một lời nhắc nhẹ từ vũ trụ.', highlight: '"Có những ngày bạn là bầu trời, có những ngày bạn là cơn mưa. Cả hai đều cần thiết như nhau."'),
    ],
    completionTitle: 'Thông điệp hôm nay',
    completionBody: '"Điều bạn đang tìm kiếm cũng đang tìm bạn. Chỉ là chưa đến lúc gặp nhau thôi."',
  ),

  MockTool(
    id: 'time-capsule', route: '/time-capsule',
    title: 'Time Capsule — Thư cho tương lai',
    subtitle: 'Viết một lá thư cho chính mình trong tương lai. Khoá lại và mở ra vào một ngày bạn chọn.',
    iconKey: 'hourglass_empty', category: 'Sáng tạo', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Gửi đến tương lai', body: 'Bạn muốn nhắn nhủ điều gì với chính mình của 7 ngày sau? Một lời động viên? Một câu hỏi? Một điều bạn hy vọng lúc đó đã khác?', highlight: 'Lá thư sẽ được "khoá" và mở ra đúng ngày bạn chọn.'),
    ],
    completionTitle: 'Đã niêm phong Time Capsule',
    completionBody: 'Lá thư của bạn sẽ được mở vào ngày đã chọn. Hẹn gặp lại bạn của tương lai.',
    safetyNote: 'Đây là một cách để bạn đối thoại với chính mình qua thời gian. Không ai khác đọc được.',
  ),

  MockTool(
    id: 'virtual-altar', route: '/virtual-altar',
    title: 'Bàn thờ nhỏ — Virtual Altar',
    subtitle: 'Sắp xếp những món đồ tượng trưng trên một bàn thờ ảo — một không gian linh thiêng của riêng bạn.',
    iconKey: 'temple_buddhist', category: 'Sáng tạo', variant: MockToolVariant.picker,
    sections: [
      MockSection(title: '🕯️ Nến', body: 'Thắp một ngọn nến — tượng trưng cho ánh sáng và sự rõ ràng.'),
      MockSection(title: '🪨 Đá', body: 'Đặt một viên đá — tượng trưng cho sự vững chãi và kiên nhẫn.'),
      MockSection(title: '🌸 Hoa', body: 'Đặt một bông hoa — tượng trưng cho vẻ đẹp và sự mong manh.'),
      MockSection(title: '🪶 Lông vũ', body: 'Đặt một chiếc lông vũ — tượng trưng cho sự nhẹ nhàng và tự do.'),
      MockSection(title: '💧 Nước', body: 'Đặt một giọt nước — tượng trưng cho cảm xúc và sự trôi chảy.'),
    ],
    completionTitle: 'Bàn thờ của bạn',
    completionBody: 'Một không gian linh thiêng nhỏ — chỉ để nhắc bạn dừng lại và thở.',
    safetyNote: 'Đây là một góc nhìn phản tư, không mang ý nghĩa tôn giáo.',
  ),

  MockTool(
    id: 'gratitude-wheel', route: '/gratitude-wheel',
    title: 'Vòng quay biết ơn',
    subtitle: 'Quay bánh xe để khám phá một điều bạn có thể biết ơn hôm nay.',
    iconKey: 'casino', category: 'Sáng tạo', variant: MockToolVariant.spin,
    actionChips: ['Quay bánh xe'],
    sections: [
      MockSection(title: 'Vòng quay hôm nay', body: 'Mỗi lần quay là một lời nhắc về những điều nhỏ bé đáng quý mà bạn có thể đã quên.', highlight: 'Biết ơn không có nghĩa là phớt lờ khó khăn. Nó là cách để bạn nhớ rằng vẫn có những điều tốt đẹp.'),
    ],
    completionTitle: 'Điều để biết ơn',
    completionBody: '"Những ngón tay của bạn — đã giúp bạn chạm vào thế giới này mỗi ngày."',
  ),

  MockTool(
    id: 'echo-chamber', route: '/echo-chamber',
    title: 'Phòng vọng — Echo Chamber',
    subtitle: 'Viết ra một nỗi lo, một nỗi buồn. Để nó vọng lại — nhưng lần này, nhẹ nhàng hơn.',
    iconKey: 'surround_sound', category: 'Sáng tạo', variant: MockToolVariant.writing,
    sections: [
      MockSection(title: 'Điều bạn muốn gửi đi', body: 'Có điều gì đang đè nặng trong lòng bạn? Viết nó ra. Không cần đúng chính tả, không cần logic — chỉ cần thật.', highlight: 'Sau khi bạn viết xong, nó sẽ được "vọng" lại với một góc nhìn nhẹ nhàng hơn.'),
    ],
    completionTitle: 'Tiếng vọng nhẹ hơn',
    completionBody: '"Điều bạn vừa viết — nó có thật. Và nó cũng sẽ qua. Bạn đã mạnh mẽ hơn bạn nghĩ."',
  ),

  MockTool(
    id: 'mood-constellation', route: '/mood-constellation',
    title: 'Chòm sao cảm xúc',
    subtitle: 'Những tâm trạng của bạn trong tuần tạo thành một chòm sao — mỗi vì sao là một ngày.',
    iconKey: 'nights_stay', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Vẽ chòm sao của tôi'],
    sections: [
      MockSection(title: 'Bầu trời của bạn', body: 'Mỗi ngày là một vì sao. Khi nối chúng lại, bạn sẽ thấy một hình dạng — đó là chòm sao của riêng bạn.', highlight: 'Không có chòm sao nào giống chòm sao nào. Của bạn là duy nhất.'),
    ],
    completionTitle: 'Chòm sao của bạn',
    completionBody: 'Hình dạng hôm nay: "Người Quan Sát" — bạn đang đứng ngoài nhìn vào, và đó cũng là một cách để hiểu.',
  ),

  MockTool(
    id: 'affirmation-mirror', route: '/affirmation-mirror',
    title: 'Gương khẳng định',
    subtitle: 'Chạm vào gương để nhận một lời khẳng định tích cực dành cho bạn hôm nay.',
    iconKey: 'face', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Soi gương'],
    sections: [
      MockSection(title: 'Gương không phán xét', body: 'Đây là tấm gương chỉ phản chiếu những điều bạn cần nghe, không phải những điều bạn sợ thấy.', highlight: 'Bạn không cần phải tin ngay. Chỉ cần đọc — và để nó ở đó một chút.'),
    ],
    completionTitle: 'Lời khẳng định',
    completionBody: '"Bạn đang làm tốt hơn bạn nghĩ. Bạn đã đi xa hơn bạn tưởng. Bạn xứng đáng với những điều tốt đẹp."',
  ),

  MockTool(
    id: 'mood-forecast', route: '/mood-forecast',
    title: 'Dự báo cảm xúc',
    subtitle: 'Bản tin dự báo thời tiết — nhưng cho tâm trạng của bạn tuần này.',
    iconKey: 'cloud', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Xem dự báo'],
    sections: [
      MockSection(title: 'Đài Khí Tượng Cảm Xúc', body: 'Dựa trên nhịp cảm xúc gần đây của bạn, đây là dự báo cho tuần này.', highlight: 'Dự báo chỉ là xu hướng. Bạn luôn có thể thay đổi thời tiết bên trong mình.'),
    ],
    completionTitle: 'Dự báo tuần này',
    completionBody: 'Đầu tuần: 🌤️ Nhẹ nhàng. Giữa tuần: 🌧️ Cần che chở. Cuối tuần: 🌈 Có cầu vồng sau mưa.',
  ),

  MockTool(
    id: 'tea-ritual', route: '/tea-ritual',
    title: 'Trà đạo cảm xúc',
    subtitle: 'Chọn tâm trạng — nhận gợi ý một loại trà và một nghi thức nhỏ để thưởng trà.',
    iconKey: 'coffee', category: 'Sáng tạo', variant: MockToolVariant.picker,
    sections: [
      MockSection(title: '🍵 Trà hoa cúc', body: 'Khi bạn cần bình tĩnh — trà hoa cúc với một chút mật ong.'),
      MockSection(title: '🍵 Trà xanh', body: 'Khi bạn cần tỉnh táo — trà xanh với vài lát gừng tươi.'),
      MockSection(title: '🍵 Trà bạc hà', body: 'Khi đầu óc đang đầy — trà bạc hà giúp không gian trong bạn rộng hơn.'),
      MockSection(title: '🍵 Trà gừng', body: 'Khi bạn thấy lạnh trong lòng — trà gừng ấm như một cái ôm.'),
      MockSection(title: '🍵 Nước ấm đơn thuần', body: 'Khi bạn không cần gì cả — một ly nước ấm, chậm rãi, đủ để nhắc bạn đang sống.'),
    ],
    completionTitle: 'Nghi thức trà',
    completionBody: 'Rót nước. Nhìn hơi nước bay lên. Uống một ngụm. Không cần nghĩ gì.',
    safetyNote: 'Đây chỉ là gợi ý. Bạn không cần pha trà thật — chỉ cần tưởng tượng cũng được.',
  ),

  MockTool(
    id: 'tomorrow-glimpse', route: '/tomorrow-glimpse',
    title: 'Một thoáng ngày mai',
    subtitle: 'Không phải tiên tri — chỉ là một câu hỏi để bạn nhìn về ngày mai với đôi mắt dịu dàng hơn.',
    iconKey: 'wb_twilight', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Nhìn về ngày mai'],
    sections: [
      MockSection(title: 'Không phải dự đoán', body: 'Đây là một lời mời để bạn tưởng tượng về ngày mai — không phải để lo lắng, mà để chuẩn bị một chút dịu dàng cho chính mình.', highlight: 'Ngày mai chưa xảy ra. Bạn có quyền hy vọng về nó.'),
    ],
    completionTitle: 'Một thoáng ngày mai',
    completionBody: '"Ngày mai, bạn sẽ có một cơ hội mới để chọn cách mình phản ứng. Đó là quyền năng của bạn."',
  ),

  MockTool(
    id: 'random-kindness', route: '/random-kindness',
    title: 'Lòng tốt ngẫu nhiên',
    subtitle: 'Nhận một gợi ý về hành động tử tế bạn có thể làm hôm nay — cho người khác, hoặc cho chính mình.',
    iconKey: 'volunteer_activism', category: 'Sáng tạo', variant: MockToolVariant.reveal,
    actionChips: ['Rút một hành động'],
    sections: [
      MockSection(title: 'Một hành động nhỏ', body: 'Những điều nhỏ bé có thể thay đổi một ngày của ai đó — và của chính bạn.', highlight: 'Tử tế không cần phải lớn lao. Đôi khi chỉ là một tin nhắn, một nụ cười, hoặc giữ cửa cho người sau.'),
    ],
    completionTitle: 'Hành động hôm nay',
    completionBody: '"Gửi một tin nhắn cho người bạn đã lâu không nói chuyện. Chỉ cần nói: Tự nhiên nghĩ đến bạn, hy vọng bạn ổn."',
  ),

  MockTool(
    id: 'digital-pet', route: '/digital-pet',
    title: 'Thú cưng cảm xúc',
    subtitle: 'Một người bạn nhỏ phản chiếu tâm trạng của bạn. Bạn chăm nó — nó chăm bạn.',
    iconKey: 'pets', category: 'Sáng tạo', variant: MockToolVariant.spin,
    actionChips: ['Cho ăn', 'Vuốt ve', 'Chơi cùng', 'Cho ngủ'],
    sections: [
      MockSection(title: 'Người bạn của bạn', body: 'Hôm nay thú cưng của bạn đang thấy hơi buồn — có lẽ vì bạn cũng đang thấy vậy. Nhưng nó ở đây, với bạn.', highlight: 'Đôi khi thứ bạn cần không phải là lời khuyên — mà là một người bạn không phán xét.'),
    ],
    completionTitle: 'Cảm ơn bạn đã chăm nó',
    completionBody: 'Thú cưng của bạn đã vui hơn. Và hy vọng bạn cũng vậy.',
    safetyNote: 'Đây là người bạn ảo — nhưng những cảm xúc bạn dành cho nó là thật.',
  ),
];

Map<String, MockTool> mockToolByRoute = {for (final t in allMockTools) t.route: t};
List<MockTool> mockToolsForCategory(String category) => allMockTools.where((t) => t.category == category).toList();

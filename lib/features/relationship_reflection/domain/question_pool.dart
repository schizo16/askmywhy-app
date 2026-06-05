import 'entities.dart';

/// Expanded question pool — 5 questions per topic (20 total).
class RefQuestionPool {
  static final Map<RefTopic, List<RefQuestion>> questions = {
    RefTopic.selfInRelationship: [
      RefQuestion(
        id: 'sr1', topic: RefTopic.selfInRelationship,
        text: 'Trong một mối quan hệ, điều gì làm bạn cảm thấy an toàn nhất?',
        choices: [
          RefChoice(id: 'sr1a', text: 'Khi mọi thứ được nói rõ ràng, minh bạch', tag: 'clarity'),
          RefChoice(id: 'sr1b', text: 'Khi có nhiều thời gian bên nhau', tag: 'presence'),
          RefChoice(id: 'sr1c', text: 'Khi đối phương chủ động quan tâm', tag: 'initiative'),
        ],
      ),
      RefQuestion(
        id: 'sr2', topic: RefTopic.selfInRelationship,
        text: 'Bạn thường là người như thế nào trong mối quan hệ?',
        choices: [
          RefChoice(id: 'sr2a', text: 'Chủ động chia sẻ cảm xúc', tag: 'expressive'),
          RefChoice(id: 'sr2b', text: 'Quan sát và phản hồi khi cần', tag: 'reserved'),
          RefChoice(id: 'sr2c', text: 'Thích giữ không gian riêng', tag: 'independent'),
        ],
      ),
      RefQuestion(
        id: 'sr3', topic: RefTopic.selfInRelationship,
        text: 'Điều gì khiến bạn cảm thấy được yêu thương nhất?',
        choices: [
          RefChoice(id: 'sr3a', text: 'Lời nói động viên, khích lệ', tag: 'words'),
          RefChoice(id: 'sr3b', text: 'Hành động giúp đỡ cụ thể', tag: 'actions'),
          RefChoice(id: 'sr3c', text: 'Thời gian chất lượng bên nhau', tag: 'time'),
        ],
      ),
      RefQuestion(
        id: 'sr4', topic: RefTopic.selfInRelationship,
        text: 'Bạn có xu hướng làm gì khi cảm thấy tổn thương trong mối quan hệ?',
        choices: [
          RefChoice(id: 'sr4a', text: 'Nói ra cảm giác của mình', tag: 'express'),
          RefChoice(id: 'sr4b', text: 'Rút lui và tự xử lý', tag: 'withdraw'),
          RefChoice(id: 'sr4c', text: 'Chờ đối phương nhận ra', tag: 'wait'),
        ],
      ),
      RefQuestion(
        id: 'sr5', topic: RefTopic.selfInRelationship,
        text: 'Bạn kỳ vọng điều gì nhất ở người bạn đời?',
        choices: [
          RefChoice(id: 'sr5a', text: 'Sự thấu hiểu và đồng cảm', tag: 'empathy'),
          RefChoice(id: 'sr5b', text: 'Sự đáng tin cậy', tag: 'trust'),
          RefChoice(id: 'sr5c', text: 'Sự chia sẻ trách nhiệm', tag: 'partnership'),
        ],
      ),
    ],
    RefTopic.conflict: [
      RefQuestion(
        id: 'co1', topic: RefTopic.conflict,
        text: 'Khi có bất đồng, phản ứng đầu tiên của bạn thường là gì?',
        choices: [
          RefChoice(id: 'co1a', text: 'Muốn nói chuyện ngay để giải quyết', tag: 'confront'),
          RefChoice(id: 'co1b', text: 'Cần thời gian im lặng trước', tag: 'retreat'),
          RefChoice(id: 'co1c', text: 'Cố gắng làm hòa bằng hành động', tag: 'appease'),
        ],
      ),
      RefQuestion(
        id: 'co2', topic: RefTopic.conflict,
        text: 'Điều gì khiến xung đột trở nên khó hơn với bạn?',
        choices: [
          RefChoice(id: 'co2a', text: 'Cảm giác không được lắng nghe', tag: 'unheard'),
          RefChoice(id: 'co2b', text: 'Sự im lặng kéo dài', tag: 'silence'),
          RefChoice(id: 'co2c', text: 'Lời nói có vẻ công kích cá nhân', tag: 'attack'),
        ],
      ),
      RefQuestion(
        id: 'co3', topic: RefTopic.conflict,
        text: 'Sau khi xung đột, bạn thường cần điều gì nhất?',
        choices: [
          RefChoice(id: 'co3a', text: 'Một lời xin lỗi chân thành', tag: 'apology'),
          RefChoice(id: 'co3b', text: 'Không gian để tự xoa dịu', tag: 'space'),
          RefChoice(id: 'co3c', text: 'Một cử chỉ nhẹ nhàng hàn gắn', tag: 'gesture'),
        ],
      ),
      RefQuestion(
        id: 'co4', topic: RefTopic.conflict,
        text: 'Bạn thường nghĩ gì khi đối phương im lặng sau cãi nhau?',
        choices: [
          RefChoice(id: 'co4a', text: 'Họ đang giận và không muốn nói', tag: 'assume_angry'),
          RefChoice(id: 'co4b', text: 'Họ cần thời gian — mình tôn trọng điều đó', tag: 'respect'),
          RefChoice(id: 'co4c', text: 'Mình đã làm gì sai rồi', tag: 'self_blame'),
        ],
      ),
      RefQuestion(
        id: 'co5', topic: RefTopic.conflict,
        text: 'Bạn muốn xung đột kết thúc như thế nào?',
        choices: [
          RefChoice(id: 'co5a', text: 'Cả hai hiểu nhau hơn trước', tag: 'understanding'),
          RefChoice(id: 'co5b', text: 'Có một giải pháp rõ ràng', tag: 'solution'),
          RefChoice(id: 'co5c', text: 'Mọi thứ trở lại bình thường nhanh nhất', tag: 'normal'),
        ],
      ),
    ],
    RefTopic.needToBeHeard: [
      RefQuestion(
        id: 'nh1', topic: RefTopic.needToBeHeard,
        text: 'Bạn muốn đối phương hiểu điều gì nhất về mình?',
        choices: [
          RefChoice(id: 'nh1a', text: 'Cảm xúc của mình — dù chưa rõ ràng', tag: 'emotions'),
          RefChoice(id: 'nh1b', text: 'Những điều mình đang lo lắng', tag: 'worries'),
          RefChoice(id: 'nh1c', text: 'Những điều mình trân trọng ở họ', tag: 'appreciation'),
        ],
      ),
      RefQuestion(
        id: 'nh2', topic: RefTopic.needToBeHeard,
        text: 'Khi bạn chia sẻ điều gì đó quan trọng, bạn muốn nhận lại gì?',
        choices: [
          RefChoice(id: 'nh2a', text: 'Sự đồng cảm và thấu hiểu', tag: 'empathy'),
          RefChoice(id: 'nh2b', text: 'Lời khuyên hoặc góc nhìn khác', tag: 'perspective'),
          RefChoice(id: 'nh2c', text: 'Chỉ cần họ lắng nghe, không cần nói gì', tag: 'presence'),
        ],
      ),
      RefQuestion(
        id: 'nh3', topic: RefTopic.needToBeHeard,
        text: 'Điều gì khiến bạn ngại chia sẻ cảm xúc thật của mình?',
        choices: [
          RefChoice(id: 'nh3a', text: 'Sợ bị phán xét hoặc không được hiểu', tag: 'fear_judge'),
          RefChoice(id: 'nh3b', text: 'Không muốn làm người kia lo lắng', tag: 'protect'),
          RefChoice(id: 'nh3c', text: 'Chưa rõ bản thân đang cảm thấy gì', tag: 'unclear'),
        ],
      ),
      RefQuestion(
        id: 'nh4', topic: RefTopic.needToBeHeard,
        text: 'Bạn thường chia sẻ cảm xúc theo cách nào?',
        choices: [
          RefChoice(id: 'nh4a', text: 'Nói trực tiếp khi có cơ hội', tag: 'direct'),
          RefChoice(id: 'nh4b', text: 'Viết ra trước rồi mới nói', tag: 'write_first'),
          RefChoice(id: 'nh4c', text: 'Đợi đến khi không chịu được nữa', tag: 'bottling'),
        ],
      ),
      RefQuestion(
        id: 'nh5', topic: RefTopic.needToBeHeard,
        text: 'Khi bạn cảm thấy không được lắng nghe, bạn thường làm gì?',
        choices: [
          RefChoice(id: 'nh5a', text: 'Nhắc lại một cách kiên nhẫn hơn', tag: 'repeat'),
          RefChoice(id: 'nh5b', text: 'Im lặng và không nói nữa', tag: 'shut_down'),
          RefChoice(id: 'nh5c', text: 'Thể hiện qua thái độ hoặc hành động', tag: 'act_out'),
        ],
      ),
    ],
    RefTopic.affection: [
      RefQuestion(
        id: 'af1', topic: RefTopic.affection,
        text: 'Bạn thường thể hiện tình cảm bằng cách nào nhất?',
        choices: [
          RefChoice(id: 'af1a', text: 'Nói lời yêu thương, khen ngợi', tag: 'words'),
          RefChoice(id: 'af1b', text: 'Làm điều gì đó có ích cho họ', tag: 'acts'),
          RefChoice(id: 'af1c', text: 'Dành thời gian và sự chú ý', tag: 'time'),
        ],
      ),
      RefQuestion(
        id: 'af2', topic: RefTopic.affection,
        text: 'Điều gì khiến bạn cảm thấy khó thể hiện tình cảm nhất?',
        choices: [
          RefChoice(id: 'af2a', text: 'Sợ bị từ chối hoặc không đáp lại', tag: 'fear'),
          RefChoice(id: 'af2b', text: 'Không biết diễn đạt bằng lời', tag: 'words_hard'),
          RefChoice(id: 'af2c', text: 'Thấy ngại khi thể hiện trực tiếp', tag: 'shy'),
        ],
      ),
      RefQuestion(
        id: 'af3', topic: RefTopic.affection,
        text: 'Bạn thích nhận tình cảm qua hành động nào nhất?',
        choices: [
          RefChoice(id: 'af3a', text: 'Lời nói ngọt ngào hoặc động viên', tag: 'words'),
          RefChoice(id: 'af3b', text: 'Những cử chỉ quan tâm bất ngờ', tag: 'surprise'),
          RefChoice(id: 'af3c', text: 'Sự hiện diện và lắng nghe', tag: 'presence'),
        ],
      ),
      RefQuestion(
        id: 'af4', topic: RefTopic.affection,
        text: 'Bạn có cảm thấy khó khi nói "Mình yêu bạn" trước không?',
        choices: [
          RefChoice(id: 'af4a', text: 'Có, mình thường đợi đối phương nói trước', tag: 'wait_for_them'),
          RefChoice(id: 'af4b', text: 'Không, mình thoải mái nói trước', tag: 'comfortable'),
          RefChoice(id: 'af4c', text: 'Tùy lúc, tùy cảm xúc', tag: 'depends'),
        ],
      ),
      RefQuestion(
        id: 'af5', topic: RefTopic.affection,
        text: 'Bạn nghĩ điều gì làm một mối quan hệ bền vững nhất?',
        choices: [
          RefChoice(id: 'af5a', text: 'Sự tin tưởng và tôn trọng lẫn nhau', tag: 'trust'),
          RefChoice(id: 'af5b', text: 'Khả năng giao tiếp và lắng nghe', tag: 'communication'),
          RefChoice(id: 'af5c', text: 'Sự kiên nhẫn và cam kết', tag: 'commitment'),
        ],
      ),
    ],
  };
}

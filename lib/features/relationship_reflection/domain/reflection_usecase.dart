import 'dart:math';
import 'entities.dart';
import 'question_pool.dart';

/// Generates a gentle, specific relationship reflection based on quiz answers.
class ReflectionUseCase {
  List<RefQuestion> getQuestions(RefTopic topic) {
    return RefQuestionPool.questions[topic] ?? [];
  }

  List<RefTopic> get topics => RefTopic.values;

  RefResult generateResult(List<RefAnswer> answers) {
    final tagCounts = <String, int>{};
    for (final a in answers) {
      tagCounts[a.tag] = (tagCounts[a.tag] ?? 0) + 1;
    }

    final sorted = tagCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topTags = sorted.take(3).map((e) => e.key).toList();
    final primary = sorted.isNotEmpty ? sorted.first.key : '';

    return _buildResult(topTags, primary);
  }

  RefResult _buildResult(List<String> tags, String primary) {
    final s = tags.toSet();

    // ─── COMMUNICATION ORIENTED ───
    if (s.contains('clarity') || s.contains('words') || s.contains('expressive') || s.contains('direct')) {
      return const RefResult(
        tendencyTitle: 'Kết nối bằng lời nói',
        tendencyDesc: 'Bạn thuộc nhóm người cảm thấy an toàn hơn khi mọi thứ được nói ra rõ ràng. Khi đối phương im lặng hoặc không phản hồi, bạn có thể dễ rơi vào trạng thái tự hỏi "không biết họ đang nghĩ gì". Bạn không yêu cầu quá nhiều — chỉ cần những lời nói thật lòng là đủ để bạn cảm thấy được kết nối.',
        emotionalNeed: 'Sự minh bạch và những lời nói chân thành. Im lặng kéo dài làm bạn dễ bất an hơn.',
        communicationSuggestion: 'Thử bắt đầu bằng: "Mình muốn hiểu điều này rõ hơn, bạn có thể nói thêm không?" — thay vì tự suy diễn.',
        reflectionQuestion: 'Bạn có đang kỳ vọng đối phương đọc được suy nghĩ của mình không?',
        gentleAction: 'Hôm nay, hãy thử nói một điều bạn trân trọng về người kia — dù là một điều rất nhỏ.',
      );
    }

    // ─── NEED SPACE ───
    if (s.contains('retreat') || s.contains('space') || s.contains('independent') || s.contains('withdraw')) {
      return const RefResult(
        tendencyTitle: 'Cần không gian riêng',
        tendencyDesc: 'Bạn là người cần thời gian để xử lý cảm xúc trước khi sẵn sàng kết nối lại. Khi có chuyện, bạn thường lặng im để suy nghĩ thay vì phản ứng ngay. Điều này không có nghĩa là bạn ít quan tâm — đó chỉ là cách bạn xử lý khác mà thôi. Vấn đề là không phải ai cũng hiểu được sự im lặng của bạn.',
        emotionalNeed: 'Sự tôn trọng không gian riêng. Bạn cần người kia hiểu rằng im lặng không có nghĩa là giận dỗi.',
        communicationSuggestion: 'Bạn có thể thử nói: "Mình cần một chút thời gian để suy nghĩ. Mình sẽ quay lại sau nhé." — điều này giúp đối phương không lo lắng.',
        reflectionQuestion: 'Khi bạn im lặng, đối phương thường hiểu như thế nào? Có đúng với ý bạn không?',
        gentleAction: 'Dành 5 phút yên tĩnh để viết ra một điều bạn muốn nói nhưng chưa nói được.',
      );
    }

    // ─── EMOTIONAL DEPTH ───
    if (s.contains('empathy') || s.contains('emotions') || s.contains('presence') || s.contains('understanding')) {
      return const RefResult(
        tendencyTitle: 'Kết nối cảm xúc sâu',
        tendencyDesc: 'Bạn trân trọng những kết nối có chiều sâu. Với bạn, được thấu hiểu còn quan trọng hơn được đồng tình. Bạn dễ cảm thấy cô đơn trong mối quan hệ nếu thiếu đi sự đồng cảm, dù đối phương vẫn ở đó. Bạn muốn một người không chỉ nghe mà còn cảm nhận được những gì bạn đang trải qua.',
        emotionalNeed: 'Sự đồng cảm thực sự. Bạn cần ai đó sẵn sàng bước vào thế giới cảm xúc của bạn mà không phán xét.',
        communicationSuggestion: 'Hãy thử nói: "Mình không cần lời khuyên ngay — mình chỉ muốn có người hiểu cảm giác này."',
        reflectionQuestion: 'Điều gì ngăn bạn yêu cầu sự đồng cảm khi bạn thực sự cần?',
        gentleAction: 'Gửi một tin nhắn đơn giản: "Mình đang nghĩ về bạn." — không cần thêm gì hơn.',
      );
    }

    // ─── LOVE BY ACTIONS ───
    if (s.contains('actions') || s.contains('acts') || s.contains('gesture') || s.contains('surprise')) {
      return const RefResult(
        tendencyTitle: 'Yêu bằng hành động',
        tendencyDesc: 'Bạn thuộc tuýp người thể hiện tình cảm qua hành động hơn là lời nói. Một ly nước đặt sẵn, một món quà nhỏ không dịp đặc biệt, hay việc nhớ một thói quen nhỏ của đối phương — đó là cách bạn nói "mình quan tâm". Vấn đề là không phải ai cũng đọc được ngôn ngữ yêu thương này, và bạn có thể cảm thấy hụt hẫng khi điều đó không được để ý.',
        emotionalNeed: 'Những hành động nhỏ hàng ngày được nhìn thấy và trân trọng. Bạn cũng muốn nhận lại những cử chỉ tương tự.',
        communicationSuggestion: 'Nếu đối phương không nhận ra, thử nói nhẹ: "Mình làm điều này vì mình quan tâm đến bạn." — giúp họ hiểu ngôn ngữ của bạn.',
        reflectionQuestion: 'Bạn có cảm thấy hành động của mình có giá trị ngay cả khi không ai để ý không?',
        gentleAction: 'Làm một điều nhỏ hôm nay chỉ để làm người kia mỉm cười — và đừng giấu, hãy để họ biết.',
      );
    }

    // ─── CONFLICT AVOIDER ───
    if (s.contains('appease') || s.contains('normal') || s.contains('shut_down') || s.contains('self_blame')) {
      return const RefResult(
        tendencyTitle: 'Giữ hòa khí bằng mọi giá',
        tendencyDesc: 'Bạn có xu hướng tránh xung đột hoặc làm hòa nhanh để mọi thứ trở lại bình thường. Điều này xuất phát từ mong muốn giữ gìn mối quan hệ, nhưng đôi khi nó khiến bạn kìm nén cảm xúc thật của mình. Về lâu dài, những điều không được nói ra có thể tích tụ thành tổn thương lớn hơn.',
        emotionalNeed: 'Một không gian an toàn để nói ra điều mình không hài lòng mà không sợ làm tổn thương người kia.',
        communicationSuggestion: 'Thử nói: "Mình muốn nói điều này vì mình quan trọng mối quan hệ của chúng ta." — điều này giúp đối phương hiểu bạn không công kích.',
        reflectionQuestion: 'Có điều gì bạn đang giữ trong lòng vì sợ làm mất lòng không?',
        gentleAction: 'Viết ra một điều bạn muốn nói nhưng chưa dám nói. Không cần gửi — chỉ cần viết ra.',
      );
    }

    // ─── FEAR-BASED ───
    if (s.contains('fear') || s.contains('fear_judge') || s.contains('shy') || s.contains('wait')) {
      return const RefResult(
        tendencyTitle: 'Dè dặt trong tình cảm',
        tendencyDesc: 'Bạn có xu hướng khá thận trọng khi thể hiện tình cảm. Không phải bạn không quan tâm — mà bạn sợ bị từ chối, sợ mình đang hiểu sai tín hiệu, hoặc sợ làm đối phương sợ. Chính sự dè dặt này đôi khi khiến bạn bỏ lỡ cơ hội kết nối sâu hơn, vì đối phương cũng không biết bạn đang nghĩ gì.',
        emotionalNeed: 'Sự khuyến khích nhẹ nhàng từ đối phương. Bạn cần cảm thấy an toàn trước khi mở lòng.',
        communicationSuggestion: 'Bắt đầu bằng những điều nhỏ: "Mình thích ở bên bạn." — không quá nặng nề, nhưng đủ để họ biết.',
        reflectionQuestion: 'Nếu không sợ bị từ chối, điều đầu tiên bạn muốn nói là gì?',
        gentleAction: 'Hôm nay, thử nói một điều tích cực về người kia — dù chỉ là "Cảm ơn bạn vì..."',
      );
    }

    // ─── TRUST & PARTNERSHIP ───
    if (s.contains('trust') || s.contains('partnership') || s.contains('commitment') || s.contains('respect')) {
      return const RefResult(
        tendencyTitle: 'Xây dựng trên nền tảng vững chắc',
        tendencyDesc: 'Bạn coi trọng sự tin tưởng và cam kết trong mối quan hệ hơn là những cảm xúc nhất thời. Với bạn, một mối quan hệ bền vững cần có nền tảng rõ ràng: sự tôn trọng, trách nhiệm và đáng tin cậy. Bạn có thể không phải là người lãng mạn nhất, nhưng bạn là người đáng tin cậy nhất.',
        emotionalNeed: 'Sự nhất quán giữa lời nói và hành động. Bạn cần đối phương giữ lời hứa và tôn trọng cam kết.',
        communicationSuggestion: 'Khi cảm thấy bất an, thử nói: "Mình chỉ muốn biết là mình vẫn có thể tin tưởng vào những điều đã nói."',
        reflectionQuestion: 'Bạn có đang đặt quá nhiều kỳ vọng vào sự hoàn hảo của đối phương không?',
        gentleAction: 'Hôm nay, hãy thừa nhận một điều tốt đẹp mà đối phương đã làm cho mối quan hệ.',
      );
    }

    // ─── FALLBACK ───
    return const RefResult(
      tendencyTitle: 'Mỗi mối quan hệ là một hành trình riêng',
      tendencyDesc: 'Không có cách đúng hay sai để yêu. Điều quan trọng là bạn đang dành thời gian để nhìn lại cách mình kết nối với người khác. Mỗi người có một ngôn ngữ yêu thương khác nhau — và điều thú vị là nó có thể thay đổi theo thời gian.',
      emotionalNeed: 'Ai cũng có nhu cầu khác nhau — và nhu cầu của bạn cũng xứng đáng được lắng nghe.',
      communicationSuggestion: 'Hôm nay, hãy thử nói một điều bạn thực sự cần — bắt đầu bằng: "Mình đang cần..."',
      reflectionQuestion: 'Nếu không sợ bị phán xét, bạn sẽ nói gì với người quan trọng nhất?',
      gentleAction: 'Viết ra ba điều bạn trân trọng nhất trong mối quan hệ hiện tại (hoặc mong muốn có).',
    );
  }
}

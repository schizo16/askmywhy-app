import '../../../core/content/copy_vault.dart';

class RelationshipCopy {
  static const _tendencyDescs = <String, List<String>>{
    'communication': [
      'Bạn thuộc nhóm người cảm thấy an toàn hơn khi mọi thứ được nói ra rõ ràng. Khi đối phương im lặng hoặc không phản hồi, bạn có thể dễ rơi vào trạng thái tự hỏi "không biết họ đang nghĩ gì". Bạn không yêu cầu quá nhiều — chỉ cần những lời nói thật lòng là đủ để bạn cảm thấy được kết nối.',
      'Với bạn, lời nói không chỉ là thông tin — nó là cầu nối. Bạn cần sự rõ ràng để cảm thấy an toàn, và điều đó hoàn toàn bình thường. Đôi khi bạn lo lắng nhiều hơn mức cần thiết khi đối phương im lặng, nhưng đó là vì bạn thực sự quan tâm.',
      'Bạn là người coi trọng giao tiếp — và đó là một điểm mạnh. Bạn không ngại nói ra điều mình nghĩ, nhưng bạn cũng dễ bị tổn thương khi đối phương không đáp lại cùng mức độ. Hãy nhớ rằng mỗi người có một tốc độ mở lòng khác nhau.',
    ],
    'space': [
      'Bạn là người cần thời gian để xử lý cảm xúc trước khi sẵn sàng kết nối lại. Khi có chuyện, bạn thường lặng im để suy nghĩ thay vì phản ứng ngay. Điều này không có nghĩa là bạn ít quan tâm — đó chỉ là cách bạn xử lý khác mà thôi. Vấn đề là không phải ai cũng hiểu được sự im lặng của bạn.',
      'Không gian riêng không phải là bức tường — nó là khoảng lặng để bạn thở. Bạn cần thời gian với chính mình, và đó không phải là ích kỷ. Nhưng đối phương chỉ có thể hiểu nếu bạn cho họ biết điều đó.',
      'Im lặng của bạn không phải là rút lui — nó là cách bạn sắp xếp lại mọi thứ. Có thể bạn sợ nói ra sẽ làm mọi chuyện tệ hơn, nhưng một lời giải thích ngắn cũng đủ để đối phương không phải đoán.',
    ],
    'emotional_depth': [
      'Bạn trân trọng những kết nối có chiều sâu. Với bạn, được thấu hiểu còn quan trọng hơn được đồng tình. Bạn dễ cảm thấy cô đơn trong mối quan hệ nếu thiếu đi sự đồng cảm, dù đối phương vẫn ở đó. Bạn muốn một người không chỉ nghe mà còn cảm nhận được những gì bạn đang trải qua.',
      'Bạn không tìm kiếm ai đó sửa mọi thứ cho mình — bạn chỉ muốn có người ngồi cùng trong cảm xúc đó, một lúc thôi. Điều này khiến bạn trở thành một người kết nối sâu sắc, nhưng cũng khiến bạn dễ thấy cô đơn khi cảm xúc không được đáp lại.',
      'Bạn có một thế giới nội tâm rất phong phú — và bạn muốn chia sẻ nó với người sẵn sàng bước vào. Không phải ai cũng có thể hiểu được ngay, và không sao cả. Điều quan trọng là bạn không đánh mất nhu cầu được thấu hiểu của mình.',
    ],
    'actions': [
      'Bạn thuộc tuýp người thể hiện tình cảm qua hành động hơn là lời nói. Một ly nước đặt sẵn, một món quà nhỏ không dịp đặc biệt, hay việc nhớ một thói quen nhỏ của đối phương — đó là cách bạn nói "mình quan tâm". Vấn đề là không phải ai cũng đọc được ngôn ngữ yêu thương này, và bạn có thể cảm thấy hụt hẫng khi điều đó không được để ý.',
      'Bạn yêu bằng những điều nhỏ bé hàng ngày — và đó là một thứ ngôn ngữ rất dịu dàng. Nhưng đôi khi bạn mong người kia tự hiểu, và điều đó khiến bạn mệt mỏi khi họ không nhận ra.',
      'Những hành động của bạn là minh chứng sống động nhất cho tình cảm bạn dành cho người ấy. Nhưng bạn cũng xứng đáng được nhận lại. Đừng ngại nói ra điều bạn cần — yêu thương không phải là một bài kiểm tra mà đối phương phải tự đoán.',
    ],
    'conflict_avoider': [
      'Bạn có xu hướng tránh xung đột hoặc làm hòa nhanh để mọi thứ trở lại bình thường. Điều này xuất phát từ mong muốn giữ gìn mối quan hệ, nhưng đôi khi nó khiến bạn kìm nén cảm xúc thật của mình. Về lâu dài, những điều không được nói ra có thể tích tụ thành tổn thương lớn hơn.',
      'Bạn ghét cãi vã — và điều đó xuất phát từ lòng trân trọng mối quan hệ. Nhưng hòa bình giả không bền. Có những điều cần được nói ra, dù nhẹ nhàng, để không tích tụ thành điều lớn hơn.',
      'Giữ hòa khí là một kỹ năng — nhưng nói ra điều mình không hài lòng cũng là một kỹ năng. Bạn không cần phải chọn giữa "làm mất lòng" và "kìm nén". Có một con đường ở giữa, và bạn có thể tập đi từng bước.',
    ],
    'fear': [
      'Bạn có xu hướng khá thận trọng khi thể hiện tình cảm. Không phải bạn không quan tâm — mà bạn sợ bị từ chối, sợ mình đang hiểu sai tín hiệu, hoặc sợ làm đối phương ngại. Chính sự dè dặt này đôi khi khiến bạn bỏ lỡ cơ hội kết nối sâu hơn, vì người kia cũng có thể đang chờ một tín hiệu từ bạn.',
      'Cẩn thận trong tình cảm không phải là điểm yếu — nó chỉ là cách bạn bảo vệ mình. Nhưng đôi khi chiếc khiên bạn giữ cũng ngăn những điều tốt đẹp đến gần.',
      'Bạn không lạnh lùng — bạn chỉ đang quan sát trước khi bước vào. Nhưng nếu bạn chờ đợi quá lâu, cánh cửa có thể đã khép lại. Không cần phải nói tất cả cùng lúc — chỉ cần một điều nhỏ, hôm nay.',
    ],
    'trust': [
      'Bạn coi trọng sự tin tưởng và cam kết trong mối quan hệ hơn là những cảm xúc nhất thời. Với bạn, một mối quan hệ bền vững cần có nền tảng rõ ràng: sự tôn trọng, trách nhiệm và đáng tin cậy. Bạn có thể không phải là người lãng mạn nhất, nhưng bạn là người đáng tin cậy nhất.',
      'Sự ổn định là ngôn ngữ yêu thương của bạn. Bạn không cần những màn kịch lớn — chỉ cần một người giữ lời, xuất hiện đúng lúc, và làm những gì họ nói sẽ làm.',
      'Bạn xây dựng tình cảm như xây một ngôi nhà — từng viên gạch một, chắc chắn, không vội. Nhưng đôi khi bạn đặt tiêu chuẩn quá cao cho sự hoàn hảo, mà quên rằng con người ai cũng có lúc vấp ngã.',
    ],
    'fallback': [
      'Không có cách đúng hay sai để yêu. Điều quan trọng là bạn đang dành thời gian để nhìn lại cách mình kết nối với người khác. Mỗi người có một ngôn ngữ yêu thương khác nhau — và điều thú vị là nó có thể thay đổi theo thời gian.',
      'Mỗi mối quan hệ là một câu chuyện khác nhau — và bạn đang viết chương của mình. Không có khuôn mẫu nào đúng cho tất cả.',
      'Có thể hôm nay bạn chưa thấy rõ bức tranh toàn cảnh. Đôi khi chỉ cần biết mình đang trên đường — chưa cần biết đích đến.',
    ],
  };

  static const _emotionalNeeds = <String, List<String>>{
    'communication': [
      'Sự minh bạch và những lời nói chân thành. Im lặng kéo dài làm bạn dễ bất an hơn.',
      'Bạn cần biết đối phương đang nghĩ gì — không phải để kiểm soát, mà để yên lòng.',
      'Một câu "mình đang nghĩ về chuyện này" còn tốt hơn là không nói gì cả.',
    ],
    'space': [
      'Sự tôn trọng không gian riêng. Bạn cần người kia hiểu rằng im lặng không có nghĩa là giận dỗi.',
      'Không phải lúc nào bạn cũng sẵn sàng nói chuyện — và điều đó là bình thường.',
      'Bạn cần ai đó hiểu rằng "để mình yên một lát" không phải là "đừng quan tâm mình".',
    ],
    'emotional_depth': [
      'Sự đồng cảm thực sự. Bạn cần ai đó sẵn sàng bước vào thế giới cảm xúc của bạn mà không phán xét.',
      'Bạn không cần người sửa mọi thứ — bạn chỉ cần người "thấy" những gì bạn đang cảm.',
      'Được công nhận cảm xúc của mình là có thật — đó là điều bạn cần nhất.',
    ],
    'actions': [
      'Những hành động nhỏ hàng ngày được nhìn thấy và trân trọng. Bạn cũng muốn nhận lại những cử chỉ tương tự.',
      'Bạn cảm thấy được yêu khi ai đó làm điều gì đó cho bạn — dù là điều nhỏ nhất.',
      'Hành động của bạn là cách bạn nói "mình ở đây". Bạn mong điều đó được nhận ra.',
    ],
    'conflict_avoider': [
      'Một không gian an toàn để nói ra điều mình không hài lòng mà không sợ làm tổn thương người kia.',
      'Bạn cần biết rằng mối quan hệ này đủ bền để chịu được một cuộc trò chuyện khó.',
      'Bạn cần sự trấn an rằng nói ra điều không hài lòng không có nghĩa là bạn không yêu.',
    ],
    'fear': [
      'Sự khuyến khích nhẹ nhàng từ đối phương. Bạn cần cảm thấy an toàn trước khi mở lòng.',
      'Bạn cần những tín hiệu nhỏ rằng mình được chào đón — một cái nhìn, một lời hỏi han.',
      'Bạn cần thời gian, và bạn cần biết rằng thời gian đó được tôn trọng.',
    ],
    'trust': [
      'Sự nhất quán giữa lời nói và hành động. Bạn cần đối phương giữ lời hứa và tôn trọng cam kết.',
      'Bạn cần một nền tảng mà bạn không phải liên tục kiểm tra xem nó có còn vững không.',
      'Niềm tin với bạn không phải là món quà — nó là thứ được xây dựng qua từng ngày.',
    ],
    'fallback': [
      'Ai cũng có nhu cầu khác nhau — và nhu cầu của bạn cũng xứng đáng được lắng nghe.',
      'Không cần phải gắn nhãn cho nhu cầu của mình — chỉ cần biết nó là gì.',
      'Bạn cần gì nhất lúc này? Câu trả lời không cần phải giống hôm qua.',
    ],
  };

  static const _suggestions = <String, List<String>>{
    'communication': [
      'Thử bắt đầu bằng: "Mình muốn hiểu điều này rõ hơn, bạn có thể nói thêm không?" — thay vì tự suy diễn.',
      'Khi thấy bất an, thử hỏi một câu thay vì tự trả lời trong đầu.',
      'Hãy nhớ rằng im lặng không phải lúc nào cũng là dấu hiệu xấu — đôi khi người ta chỉ đang xử lý.',
    ],
    'space': [
      'Bạn có thể thử nói: "Mình cần một chút thời gian để suy nghĩ. Mình sẽ quay lại sau nhé." — điều này giúp đối phương không lo lắng.',
      'Một câu ngắn gọn cũng đủ: "Mình ổn, chỉ cần một lát." — không cần giải thích dài.',
      'Cho đối phương biết thời gian bạn cần: "Cho mình 30 phút nhé." — cụ thể giúp họ yên tâm hơn.',
    ],
    'emotional_depth': [
      'Hãy thử nói: "Mình không cần lời khuyên ngay — mình chỉ muốn có người hiểu cảm giác này."',
      'Đôi khi chỉ cần nói: "Mình đang buồn một chút, không cần làm gì đâu." — và điều đó là đủ.',
      'Bạn có thể dẫn dắt: "Mình muốn kể bạn nghe một điều... chỉ cần nghe thôi."',
    ],
    'actions': [
      'Nếu đối phương không nhận ra, thử nói nhẹ: "Mình làm điều này vì mình quan tâm đến bạn." — giúp họ hiểu ngôn ngữ của bạn.',
      'Thỉnh thoảng hãy nói ra điều bạn làm: "Mình pha trà cho bạn vì mình biết bạn mệt." — để họ thấy.',
      'Đừng chờ họ tự đoán. Nói: "Mình thích khi bạn làm điều nhỏ cho mình." — đó không phải là đòi hỏi.',
    ],
    'conflict_avoider': [
      'Thử nói: "Mình muốn nói điều này vì mình quan trọng mối quan hệ của chúng ta." — điều này giúp đối phương hiểu bạn không công kích.',
      'Bắt đầu bằng điều tích cực: "Mình rất trân trọng... nhưng có một điều mình muốn chia sẻ."',
      'Tập nói những điều nhỏ trước — không cần phải bắt đầu bằng chủ đề lớn nhất.',
    ],
    'fear': [
      'Bắt đầu bằng những điều nhỏ: "Mình thích ở bên bạn." — không quá nặng nề, nhưng đủ để họ biết.',
      'Không cần phải nói "yêu" — chỉ cần nói "mình quan tâm đến bạn" là đủ cho bước đầu.',
      'Cho phép mình dè dặt — nhưng cũng cho phép mình thử một bước nhỏ.',
    ],
    'trust': [
      'Khi cảm thấy bất an, thử nói: "Mình chỉ muốn biết là mình vẫn có thể tin tưởng vào những điều đã nói."',
      'Hãy nhắc nhở bản thân rằng một lần lỡ hẹn không phải là một khuôn mẫu.',
      'Đôi khi bạn cần nói ra điều bạn lo lắng để đối phương có cơ hội trấn an.',
    ],
    'fallback': [
      'Hôm nay, hãy thử nói một điều bạn thực sự cần — bắt đầu bằng: "Mình đang cần..."',
      'Không cần phải biết chính xác mình muốn gì — chỉ cần bắt đầu bằng "mình đang cảm thấy..."',
      'Bạn không cần phải giải quyết mọi thứ. Chỉ cần nói ra — đó đã là bước đầu rồi.',
    ],
  };

  static const _gentleActions = <String, List<String>>{
    'communication': [
      'Hôm nay, hãy thử nói một điều bạn trân trọng về người kia — dù là một điều rất nhỏ.',
      'Hỏi đối phương một câu đơn giản: "Hôm nay có chuyện gì vui không?"',
      'Viết ra một điều bạn muốn hỏi nhưng chưa hỏi — để lần tới không quên.',
    ],
    'space': [
      'Dành 5 phút yên tĩnh để viết ra một điều bạn muốn nói nhưng chưa nói được.',
      'Nhắn một dòng ngắn: "Mình cần một chút thời gian, nhưng mình vẫn ở đây."',
      'Tự cho phép mình có một buổi tối một mình — không guilt.',
    ],
    'emotional_depth': [
      'Gửi một tin nhắn đơn giản: "Mình đang nghĩ về bạn." — không cần thêm gì hơn.',
      'Viết ra điều bạn đang cảm thấy — bằng giấy, bằng bút, không cần ai đọc.',
      'Tìm một bài hát diễn tả đúng cảm xúc của bạn và gửi cho người ấy nếu muốn.',
    ],
    'actions': [
      'Làm một điều nhỏ hôm nay chỉ để làm người kia mỉm cười — và đừng giấu, hãy để họ biết.',
      'Chuẩn bị một điều bất ngờ nho nhỏ — một món ăn, một ghi chú, một bài hát.',
      'Để ý xem hôm nay đối phương cần gì — và làm điều đó trước khi họ phải nói.',
    ],
    'conflict_avoider': [
      'Viết ra một điều bạn muốn nói nhưng chưa dám nói. Không cần gửi — chỉ cần viết ra.',
      'Tập nói "mình không đồng ý" với một điều nhỏ, an toàn — để quen dần.',
      'Tự hỏi: "Nếu mình nói ra, điều tệ nhất có thể xảy ra là gì?" — thường thì nó không tệ như mình nghĩ.',
    ],
    'fear': [
      'Hôm nay, thử nói một điều tích cực về người kia — dù chỉ là "Cảm ơn bạn vì..."',
      'Thử viết ra điều bạn muốn nói rồi xóa đi — chỉ để biết nó là gì.',
      'Cho phép mình có cảm xúc này. Không cần phải can đảm hơn — chỉ cần ở lại với nó.',
    ],
    'trust': [
      'Hôm nay, hãy thừa nhận một điều tốt đẹp mà đối phương đã làm cho mối quan hệ.',
      'Viết ra 3 điều đối phương đã làm đúng như lời hứa — để nhắc mình về sự nhất quán.',
      'Nói với người ấy: "Mình tin tưởng bạn." — đôi khi họ cũng cần nghe điều đó.',
    ],
    'fallback': [
      'Viết ra ba điều bạn trân trọng nhất trong mối quan hệ hiện tại (hoặc mong muốn có).',
      'Hôm nay, chỉ cần nhận diện một điều bạn đang cảm thấy về mối quan hệ của mình.',
      'Không cần phải đi đến kết luận gì. Chỉ cần ghi nhận — mọi thứ đang ở đâu.',
    ],
  };

  static const _reflectionQuestions = <String, List<String>>{
    'communication': [
      'Bạn có đang kỳ vọng đối phương đọc được suy nghĩ của mình không?',
      'Nếu bạn nói ra điều mình cần rõ ràng hơn, điều gì sẽ khác?',
      'Có điều gì bạn đang tự suy diễn mà chưa kiểm chứng với đối phương?',
    ],
    'space': [
      'Khi bạn im lặng, đối phương thường hiểu như thế nào? Có đúng với ý bạn không?',
      'Bạn có đang né tránh cuộc trò chuyện vì sợ nó sẽ khó không?',
      'Điều gì nhỏ nhất bạn có thể chia sẻ hôm nay, dù chỉ là một dòng?',
    ],
    'emotional_depth': [
      'Điều gì ngăn bạn yêu cầu sự đồng cảm khi bạn thực sự cần?',
      'Có phải bạn đang chờ ai đó tự hiểu mà không nói ra?',
      'Bạn có cảm thấy cô đơn ngay cả khi có người bên cạnh không?',
    ],
    'actions': [
      'Bạn có cảm thấy hành động của mình có giá trị ngay cả khi không ai để ý không?',
      'Bạn có đang cho đi nhiều hơn mức bạn được nhận lại không?',
      'Nếu đối phương hỏi bạn cần gì, bạn sẽ trả lời thế nào?',
    ],
    'conflict_avoider': [
      'Có điều gì bạn đang giữ trong lòng vì sợ làm mất lòng không?',
      'Bạn có nghĩ rằng mối quan hệ của bạn có thể chịu được một cuộc trò chuyện khó không?',
      'Điều gì sẽ xảy ra nếu bạn nói ra một điều nhỏ bạn chưa hài lòng?',
    ],
    'fear': [
      'Nếu không sợ bị từ chối, điều đầu tiên bạn muốn nói là gì?',
      'Bạn có đang tự bảo vệ mình khỏi điều chưa xảy ra không?',
      'Điều gì tồi tệ nhất có thể xảy ra nếu bạn mở lòng thêm một chút?',
    ],
    'trust': [
      'Bạn có đang đặt quá nhiều kỳ vọng vào sự hoàn hảo của đối phương không?',
      'Có điều gì đối phương đã làm đúng mà bạn chưa kịp ghi nhận?',
      'Niềm tin của bạn đến từ điều gì — lời nói hay hành động lặp lại?',
    ],
    'fallback': [
      'Nếu không sợ bị phán xét, bạn sẽ nói gì với người quan trọng nhất?',
      'Bạn có đang cho phép mình có nhu cầu riêng trong mối quan hệ không?',
      'Điều gì bạn muốn hiểu rõ hơn về cách mình yêu thương?',
    ],
  };

  static final _descVault = CopyVault(_tendencyDescs);
  static final _needVault = CopyVault(_emotionalNeeds);
  static final _suggestVault = CopyVault(_suggestions);
  static final _actionVault = CopyVault(_gentleActions);
  static final _questionVault = CopyVault(_reflectionQuestions);

  static String tendencyDesc(String profileKey, {required String seed}) =>
      _descVault.pick(profileKey, seed: 'desc:$seed');

  static String emotionalNeed(String profileKey, {required String seed}) =>
      _needVault.pick(profileKey, seed: 'need:$seed');

  static String communicationSuggestion(String profileKey, {required String seed}) =>
      _suggestVault.pick(profileKey, seed: 'suggest:$seed');

  static String gentleAction(String profileKey, {required String seed}) =>
      _actionVault.pick(profileKey, seed: 'action:$seed');

  static String reflectionQuestion(String profileKey, {required String seed}) =>
      _questionVault.pick(profileKey, seed: 'question:$seed');
}

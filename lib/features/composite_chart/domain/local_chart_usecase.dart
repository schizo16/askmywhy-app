import '../domain/birth_profile.dart';
import '../domain/composite_result.dart';

/// Generates a local reflective placeholder chart.
/// Used when backend API is unavailable.
class LocalChartUseCase {
  CompositeChartResult generate(BirthProfile profile) {
    final missingHour = !profile.hasHour;
    final missingPlace = profile.birthPlace == null || profile.birthPlace!.isEmpty;

    String overview;
    String energy;
    List<String> strengths = [];
    List<String> watchOut = [];

    if (missingHour && missingPlace) {
      overview = 'Dựa trên ngày sinh của bạn, đây là một góc nhìn rất nhẹ. '
          'Thông tin sinh càng đầy đủ, bản đồ phản tư càng cá nhân hóa hơn.';
      energy = 'Năng lượng chưa xác định rõ vì thiếu giờ và nơi sinh.';
      strengths = ['Bạn đang dành thời gian để tìm hiểu về mình'];
      watchOut = ['Cân nhắc bổ sung giờ sinh và nơi sinh để có góc nhìn chi tiết hơn'];
    } else if (missingHour) {
      overview = 'Với thông tin hiện tại, đây là một góc nhìn tham khảo. '
          'Giờ sinh có thể giúp cá nhân hóa sâu hơn về năng lượng và tính cách.';
      energy = 'Năng lượng cần thêm giờ sinh để phân tích chi tiết.';
      strengths = ['Bạn có xu hướng quan tâm đến sự phát triển bản thân'];
      watchOut = ['Có thể đôi khi bạn đặt nhiều kỳ vọng hơn mức cần thiết'];
    } else {
      overview = 'Dựa trên thông tin bạn đã cung cấp, đây là bản đồ phản tư nhẹ nhàng. '
          'Những ghi nhận này chỉ mang tính chất gợi ý để bạn nhìn lại mình.';
      energy = 'Năng lượng của bạn có nhịp khá rõ — hãy chú ý đến những gì giúp bạn cảm thấy ổn hơn.';

      if (profile.gender == 'nữ' || profile.gender == 'nu') {
        strengths = ['Nhạy cảm với cảm xúc của người khác', 'Kiên nhẫn và bền bỉ'];
        watchOut = ['Đôi khi dễ mang chuyện của người khác làm áp lực của mình'];
      } else {
        strengths = ['Có xu hướng chủ động và quyết đoán', 'Thích tìm hiểu bản chất vấn đề'];
        watchOut = ['Đôi khi dễ bị cuốn vào suy nghĩ nhiều hơn hành động'];
      }
    }

    return CompositeChartResult(
      overview: overview,
      energy: energy,
      strengths: strengths,
      watchOut: watchOut,
      reflectionSuggestion: 'Hôm nay, thử dành một phút để nhìn lại điều bạn đang làm tốt và điều bạn muốn điều chỉnh.',
      reflectionQuestion: 'Điều gì đang chiếm nhiều năng lượng của bạn nhất hiện tại?',
      isLocalPlaceholder: true,
      missingHour: missingHour,
      missingPlace: missingPlace,
    );
  }
}

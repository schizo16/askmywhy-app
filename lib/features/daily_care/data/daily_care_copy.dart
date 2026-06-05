import '../../../core/content/copy_vault.dart';

class DailyCareCopy {
  static const _waterRemaining = [
    'Còn {remaining} ml nữa — một ngụm nhỏ cũng tính.',
    '{remaining} ml nữa thôi. Từng ngụm một cũng được.',
    'Vẫn còn {remaining} ml — rót một ly và nhấp từ từ nhé.',
    'Uống thêm {remaining} ml nữa là đủ cho hôm nay.',
    'Chưa đủ đâu, còn {remaining} ml. Một ngụm bây giờ?',
  ];

  static const _waterComplete = [
    'Đủ nước rồi! Tuyệt vời.',
    'Mình uống đủ nước hôm nay rồi. Người giỏi!',
    'Uống đủ nước là một cách yêu cơ thể — và bạn đã làm được.',
    'Xong phần nước. Cảm giác đủ đầy dễ chịu ghê.',
  ];

  static const _careEncouragement = [
    'Bạn đã chăm mình thêm một chút hôm nay.',
    'Mỗi lần bạn chọn chăm mình là một lần chiến thắng nhỏ.',
    'Những điều nhỏ hôm nay cộng lại thành một ngày dịu dàng hơn.',
    'Không cần làm hết — chỉ cần làm một điều, và vậy là đủ.',
    'Bạn đã xuất hiện cho chính mình hôm nay. Đáng tự hào.',
  ];

  static const _subtitle = [
    'Một vài điều nhỏ để cơ thể và cảm xúc được nhẹ hơn.',
    'Chăm mình không cần cầu kỳ — chỉ cần bắt đầu.',
    'Những điều nhỏ xíu, nhưng cơ thể bạn sẽ cảm ơn.',
  ];

  static final _waterRemainingVault = CopyVault<String>({'k': _waterRemaining});
  static final _waterCompleteVault = CopyVault<String>({'k': _waterComplete});
  static final _careEncouragementVault = CopyVault<String>({'k': _careEncouragement});
  static final _subtitleVault = CopyVault<String>({'k': _subtitle});

  static String waterRemaining(int remainingMl, {required String seed}) {
    final template = _waterRemainingVault.pick('k', seed: seed);
    return template.replaceAll('{remaining}', remainingMl.toString());
  }

  static String waterComplete({required String seed}) =>
      _waterCompleteVault.pick('k', seed: seed);

  static String careEncouragement({required String seed}) =>
      _careEncouragementVault.pick('k', seed: seed);

  static String subtitle({required String seed}) =>
      _subtitleVault.pick('k', seed: seed);
}

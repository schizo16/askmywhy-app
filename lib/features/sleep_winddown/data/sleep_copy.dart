import 'dart:math';
import '../../../core/content/copy_vault.dart';

class SleepCopy {
  static const _notePrompts = [
    'Một điều hôm nay mình muốn đặt xuống là…',
    'Một điều nhỏ mình biết ơn là…',
    'Ngày mai, mình chỉ cần bắt đầu bằng…',
    'Có suy nghĩ nào cứ quay đi quay lại không? Viết ra cho nhẹ.',
    'Một điều hôm nay khiến mình mỉm cười…',
  ];

  static const _gentlePrompts = [
    'Ngày mai sẽ nhẹ hơn.',
    'Mình đã làm đủ rồi.',
    'Cơ thể mình đang được nghỉ ngơi.',
    'Những gì chưa xong, để ngày mai.',
    'Tối nay, mình chỉ cần hiện diện với chính mình.',
    'Không cần giải quyết gì thêm. Mọi thứ đã đủ cho hôm nay.',
    'Ngủ là cách cơ thể nói "cảm ơn" với bạn.',
  ];

  static const _completionMessages = [
    'Bạn đã dành một chút dịu dàng cho mình rồi.',
    'Tối nay bạn đã chọn chăm mình — và điều đó đáng quý.',
    'Một ngày kết thúc nhẹ nhàng là món quà bạn tặng chính mình.',
    'Không cần hoàn hảo — chỉ cần bạn đã ở đây cho mình.',
  ];

  static const _introLines = [
    'Không cần khép lại mọi thứ hoàn hảo.',
    'Tối nay không cần phải giải quyết gì thêm.',
    'Chỉ cần một chút lặng trước khi ngày khép lại.',
  ];

  static const _introSubtitles = [
    'Chỉ cần để ngày hôm nay nhẹ hơn một chút.',
    'Một vài bước nhỏ để cơ thể bạn biết đã đến lúc nghỉ.',
    'Hãy để ngày hôm nay từ từ lắng xuống.',
  ];

  static const _noteHint = [
    'Viết một dòng rồi đặt xuống…',
    'Một dòng thôi, rồi thở ra…',
    'Ghi ra để không còn giữ trong đầu…',
  ];

  static final _completionVault = CopyVault<String>({'k': _completionMessages});
  static final _introVault = CopyVault<String>({'k': _introLines});
  static final _introSubVault = CopyVault<String>({'k': _introSubtitles});
  static final _noteHintVault = CopyVault<String>({'k': _noteHint});

  static List<String> notePrompts({required String seed}) =>
      _shuffledList(_notePrompts, seed: seed);

  static List<String> gentlePrompts({required String seed}) =>
      _shuffledList(_gentlePrompts, seed: seed);

  static String completionMessage({required String seed}) =>
      _completionVault.pick('k', seed: seed);

  static String introLine({required String seed}) =>
      _introVault.pick('k', seed: seed);

  static String introSubtitle({required String seed}) =>
      _introSubVault.pick('k', seed: seed);

  static String noteHint({required String seed}) =>
      _noteHintVault.pick('k', seed: seed);

  static List<String> _shuffledList(List<String> source, {required String seed}) {
    final indices = List<int>.generate(source.length, (i) => i);
    final rng = Random(_seedHash(seed));
    indices.shuffle(rng);
    return indices.map((i) => source[i]).toList();
  }

  static int _seedHash(String seed) {
    int hash = 0;
    for (int i = 0; i < seed.length; i++) {
      hash = 0x1fffffff & (hash * 31 + seed.codeUnitAt(i));
    }
    return hash.abs();
  }
}

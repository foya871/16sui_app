//
// 会引入到独立的js中编译，不要引入太多
//
import 'dart:typed_data';

import 'package:collection/collection.dart';

enum LocalServerHandleType {
  audio,
  cachedVideo,
}

final class LocalServerCross {
  LocalServerCross._();
  static const specKeyHandleType = '__type__';
  static const specKeyUrl = '__url__';

  static const _audioKey = [97]; // 'a'

  static LocalServerHandleType? getHandleType(String? name) =>
      LocalServerHandleType.values.firstWhereOrNull((e) => e.name == name);

  static Uint8List decryptAudio(Uint8List buffer) {
    for (int i = 0; i < buffer.length; i++) {
      buffer[i] ^= _audioKey[i % _audioKey.length];
    }
    return buffer;
  }
}

import 'dart:async';

import 'package:flutter/foundation.dart';

import 'impl/local_server_native/local_server_native.dart';
import 'impl/local_server_web.dart';
import 'local_server_cross.dart';

enum LocalServerState { none, starting, running }

abstract interface class LocalServer {
  LocalServerState get state;
  FutureOr<bool> ensureRunning();
  FutureOr<void> stop();

  String getLocalUrl(String url, {required LocalServerHandleType handleType});

  // https: 只影响 android/ios
  factory LocalServer({bool https = true}) {
    if (kIsWeb) {
      return LocalServerWeb();
    } else {
      return LocalServerNative(https: https);
    }
  }
}

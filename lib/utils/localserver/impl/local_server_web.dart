import 'dart:async';

import '../local_server.dart';
import '../local_server_cross.dart';

// 基于 Service Worker
// 修改url即可
final class LocalServerWeb implements LocalServer {
  //  TODO: 监听ServiceWorker状态
  @override
  FutureOr<bool> ensureRunning() => true;
  @override
  FutureOr<void> stop() => null;

  @override
  String getLocalUrl(String url, {required LocalServerHandleType handleType}) {
    final u = Uri.parse(url);
    final localUrl = u.replace(
      queryParameters: {
        ...u.queryParameters,
        LocalServerCross.specKeyHandleType: handleType.name,
      },
    );
    return localUrl.toString();
  }

  @override
  LocalServerState get state => LocalServerState.running;
}

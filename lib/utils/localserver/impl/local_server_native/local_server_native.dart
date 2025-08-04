import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart' as d;
import 'package:dio/io.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;

import '../../../logger.dart';
import '../../local_server.dart';
import '../../local_server_cross.dart';
import 'local_server_native_cached_video_handler.dart';
import 'local_server_native_encrypted_audio_handler.dart';

part 'local_server_native_ssl.dart';

const _testUrl = '__test__';

final class LocalServerNative implements LocalServer {
  final _remoteDio = d.Dio();
  final _localDio = d.Dio();
  late HttpServer _server;
  var _state = LocalServerState.none;
  var _startingCompleter = Completer();
  final bool https;

  SecurityContext? get securityContext {
    if (!https) return null;
    final certificate = utf8.encode(_certificate);
    final privateKey = utf8.encode(_privateKey);
    return SecurityContext()
      ..useCertificateChainBytes(certificate)
      ..usePrivateKeyBytes(privateKey);
  }

  LocalServerNative({this.https = true}) {
    if (https) {
      // TODO: 考虑使用CA
      _localDio.httpClientAdapter = IOHttpClientAdapter(
        createHttpClient: () {
          return HttpClient(context: securityContext)
            ..badCertificateCallback = (cert, host, port) {
              return true;
            };
        },
      );
    }
  }

  void _requestLogger(String message, bool isError) {
    if (isError) {
      logger.d('[LocalServer][Error]:$message');
    } else {
      logger.d('[LocalServer]:$message');
    }
  }

  Future<void> _start() async {
    if (_state != LocalServerState.none) return;
    _state = LocalServerState.starting;
    _startingCompleter = Completer();
    final handler = const Pipeline()
        .addMiddleware(logRequests(logger: _requestLogger))
        .addHandler(_handleReq);

    shelf_io
        .serve(handler, 'localhost', 0, securityContext: securityContext)
        .then((v) {
      _server = v;
      _state = LocalServerState.running;
    }).catchError((e) {
      _state = LocalServerState.none;
    }).whenComplete(() {
      _startingCompleter.complete();
    });

    return _startingCompleter.future;
  }

  Future<bool> _test() async {
    try {
      final url = getLocalUrl(
        'https://www.google.com/$_testUrl',
        handleType: LocalServerHandleType.audio, // 传什么都无所谓
      );
      await _localDio.get(url);
      return true;
    } catch (e) {
      return false;
    }
  }

  (LocalServerHandleType, Uri)? _toRemoteUrl(Uri localUrl) {
    final queryParameters = localUrl.queryParameters;
    final rawUrl = queryParameters[LocalServerCross.specKeyUrl];
    final type = queryParameters[LocalServerCross.specKeyHandleType];
    if (rawUrl == null || rawUrl.isEmpty) {
      return null;
    }
    final handleType = LocalServerCross.getHandleType(type);
    final remoteUrl = Uri.tryParse(rawUrl);
    if (handleType == null || remoteUrl == null) {
      return null;
    }
    return (handleType, remoteUrl);
  }

  FutureOr<Response> _handleReq(Request request) async {
    if (request.method != 'GET') {
      assert(false, '不支持${request.method},目前只支持GET');
      return Response.internalServerError();
    }
    if (request.url.path == _testUrl) {
      return Response.ok('');
    }
    final headers = {...request.headers}..remove(HttpHeaders.hostHeader);
    final remoteUrl = _toRemoteUrl(request.url);
    if (remoteUrl == null) {
      return Response.internalServerError();
    }
    final respHandler = switch (remoteUrl.$1) {
      LocalServerHandleType.audio => LocalServerEncryptedAudioHandler(),
      LocalServerHandleType.cachedVideo =>
        LocalServerNativeCachedVideoHandler(),
    };

    {
      final resp = await respHandler.beforeRemoteRequest(
        request,
        remoteUrl: remoteUrl.$2,
        handleType: remoteUrl.$1,
      );
      if (resp != null) return resp;
    }

    d.Response<d.ResponseBody> rawResp;
    try {
      rawResp = await _remoteDio.get<d.ResponseBody>(
        remoteUrl.$2.toString(),
        options: d.Options(
          responseType: d.ResponseType.stream,
          headers: headers,
        ),
      );
    } catch (e) {
      if (e is d.DioException) {
        if (e.response != null && e.response!.statusCode != null) {
          return Response(e.response!.statusCode!);
        }
      }
      return Response.internalServerError();
    }
    // if (LocalServerCross.isValidHandleType(remoteUrl.$1)) {
    //   return LocalServerRespHandler().makeResponse(rawResp);
    // }
    return await respHandler.makeResponse(rawResp);
  }

  Future<bool> _ensureRunningInner({int retryCount = 0}) async {
    switch (_state) {
      case LocalServerState.none:
        await _start();
        break;
      case LocalServerState.starting:
        await _startingCompleter.future;
        break;
      case LocalServerState.running:
        break;
    }
    final ok = await _test();
    if (!ok && retryCount < 3) {
      await stop();
      return _ensureRunningInner(retryCount: ++retryCount);
    }
    return _state == LocalServerState.running;
  }

  @override
  FutureOr<bool> ensureRunning() => _ensureRunningInner();

  @override
  FutureOr<void> stop() async {
    switch (_state) {
      case LocalServerState.running:
        final res = await _server.close();
        _state = LocalServerState.none;
        return res;
      case LocalServerState.starting:
        await _startingCompleter.future;
        return stop();
      case LocalServerState.none:
        break;
    }
  }

  static String getLocalUrlOnlyPathAndQuery(Uri uri,
      {required LocalServerHandleType handleType}) {
    final u = uri.replace(
      queryParameters: {
        LocalServerCross.specKeyUrl: uri.toString(),
        LocalServerCross.specKeyHandleType: handleType.name,
      },
    );
    return '${u.path}${u.query.isNotEmpty ? '?${u.query}' : ''}';
  }

  @override
  String getLocalUrl(String url, {required LocalServerHandleType handleType}) {
    final u = Uri.parse(url);
    final localUrl = u.replace(
      scheme: https ? 'https' : 'http',
      host: _server.address.host,
      port: _server.port,
      queryParameters: {
        LocalServerCross.specKeyUrl: url,
        LocalServerCross.specKeyHandleType: handleType.name,
      },
    );
    return localUrl.toString();
  }

  // @override
  // String getLocalUrl(String url) => _getLocalUrl(
  //       url,
  //       handleType: LocalServerCross.handleTypeAudio,
  //     );

  @override
  LocalServerState get state => _state;
}

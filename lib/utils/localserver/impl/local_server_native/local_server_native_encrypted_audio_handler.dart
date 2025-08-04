import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart' as d;
import 'package:shelf/shelf.dart';

import '../../local_server_cross.dart';
import 'local_server_native_resp_handler.dart';

class LocalServerEncryptedAudioHandler extends LocalServerRespHandler {
  static Stream<List<int>> _decryptStream(Stream<Uint8List> stream) async* {
    await for (final chunk in stream) {
      yield LocalServerCross.decryptAudio(chunk);
    }
  }

  @override
  FutureOr<Response> makeResponse(d.Response<d.ResponseBody> rawResp) async {
    final stream = rawResp.data?.stream;
    if (rawResp.statusCode == null || stream == null) {
      return super.makeResponse(rawResp);
    }

    final decyptedStream = _decryptStream(stream);
    return Response(
      rawResp.statusCode!,
      body: decyptedStream,
      headers: rawResp.headers.map,
    );
  }
}

import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart' as d;
import 'package:shelf/shelf.dart';

import '../../local_server_cross.dart';

class LocalServerRespHandler {
  Future<Response?>? beforeRemoteRequest(
    Request request, {
    required Uri remoteUrl,
    required LocalServerHandleType handleType,
  }) {
    return null;
  }

  FutureOr<Response> makeResponse(d.Response<d.ResponseBody> rawResp) {
    final stream = rawResp.data?.stream;
    if (rawResp.statusCode == null) {
      return Response.internalServerError();
    }

    final respHeader = {...rawResp.headers.map}
      ..remove(HttpHeaders.transferEncodingHeader);

    return Response(
      rawResp.statusCode!,
      body: stream,
      headers: respHeader,
    );
  }
}

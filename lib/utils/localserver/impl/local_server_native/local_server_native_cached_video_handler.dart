import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:shelf/shelf.dart';

import '../../../logger.dart';
import '../../../m3u8_download/events/m3u8_pre_cache.dart';
import '../../local_server_cross.dart';
import 'local_server_native_resp_handler.dart';

class LocalServerNativeCachedVideoHandler extends LocalServerRespHandler {
  bool _isM3u8Url(Uri url) =>
      url.path.endsWith('.m3u8') ||
      (url.queryParameters['path']?.endsWith('m3u8') ?? false);

  bool _isTsUrl(Uri url) => url.path.endsWith('.ts');

  bool _isEncKeyUrl(Uri url) => url.path.endsWith('.key');

  @override
  Future<Response?>? beforeRemoteRequest(
    Request request, {
    required Uri remoteUrl,
    required LocalServerHandleType handleType,
  }) async {
    if (handleType != LocalServerHandleType.cachedVideo) {
      return null;
    }
    FileInfo? cache;
    String contentType = 'application/octet-stream';
    if (_isM3u8Url(remoteUrl)) {
      cache = await M3u8PreCache.getPreCachedM3u8(remoteUrl);
      contentType = 'application/vnd.apple.mpegurl';
    } else if (_isEncKeyUrl(remoteUrl)) {
      // TODO:
    } else if (_isTsUrl(remoteUrl)) {
      cache = await M3u8PreCache.getTs(remoteUrl);
      contentType = 'video/mp2t';
    }
    if (cache == null) return null;
    logger.d('CachedVideo: Cache-Hit ${request.url}->${cache.file.path}');
    final length = await cache.file.length();
    // 处理range
    final rangeHeader = request.headers[HttpHeaders.rangeHeader];
    if (rangeHeader != null) {
      final range = rangeHeader.replaceFirst('bytes=', '').split('-');
      final start = int.tryParse(range[0]) ?? 0;
      final end = range.length > 1 ? int.tryParse(range[1]) : null;
      final endByte = end ?? length - 1;

      if (start >= 0 && endByte < length && start <= endByte) {
        final stream = cache.file.openRead(start, endByte + 1);
        final header = {
          HttpHeaders.acceptRangesHeader: 'bytes',
          HttpHeaders.contentTypeHeader: contentType,
          HttpHeaders.contentLengthHeader: (endByte - start + 1).toString(),
          HttpHeaders.contentRangeHeader: 'bytes $start-$endByte/$length',
        };
        return Response(
          HttpStatus.partialContent,
          body: stream,
          headers: header,
        );
      }
    }
    final stream = cache.file.openRead();
    return Response.ok(
      stream,
      headers: {
        HttpHeaders.acceptRangesHeader: 'bytes',
        HttpHeaders.contentTypeHeader: contentType,
        HttpHeaders.contentLengthHeader: length.toString(),
      },
    );
  }
}

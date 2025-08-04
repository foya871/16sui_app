import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../../localserver/impl/local_server_native/local_server_native.dart';
import '../../localserver/local_server_cross.dart';
import '../../logger.dart';
import '../m3u8_parser.dart';



class _M3u8PreCache {
  final cacheTsCount = 2;

  final _cacheManager = CacheManager(
    Config(
      'm3u8Cache',
      stalePeriod: const Duration(hours: 1), // authKey 一个小时
      maxNrOfCacheObjects: 32,
    ),
  );

  Future<void> clearAll() => _cacheManager.emptyCache();

  final _tsQueue = Queue<(Uri m3u8Uri, Uri tsUri)>();
  bool _tsQueueLocked = false;

  String getM3u8CacheKey(Uri uri) => uri.toString();
  Future<FileInfo?> getM3u8(Uri uri) =>
      _cacheManager.getFileFromCache(getM3u8CacheKey(uri));

  String getTsCacheKey(Uri uri) => uri.path;
  Future<FileInfo?> getTs(Uri uri) =>
      _cacheManager.getFileFromCache(getTsCacheKey(uri));

  String getEncKeyCacheKey(Uri uri) => uri.toString();
  Future<FileInfo?> getEncKey(Uri uri) =>
      _cacheManager.getFileFromCache(getEncKeyCacheKey(uri));

  String getPreCachedM3u8Key(Uri m3u8Uri) =>
      '${getM3u8CacheKey(m3u8Uri)}_preCached';
  Future<FileInfo?> getPreCachedM3u8(Uri uri) =>
      _cacheManager.getFileFromCache(getPreCachedM3u8Key(uri));

  Future<void> _modifyPreCachedM3u8(Uri m3u8Uri, Uri tsFullUri) async {
    var file = await getPreCachedM3u8(m3u8Uri);
    file ??= await getM3u8(m3u8Uri);
    if (file == null) return;
    final m3u8 = M3u8File.parse(await file.file.readAsString());
    if (m3u8 == null) return;
    bool overwrite = false;
    for (int i = 0; i < m3u8.segments.length && i < cacheTsCount; i++) {
      final segment = m3u8.segments[i];
      final fullUri = segment.fullUri(m3u8Uri);
      // 只需要对比path
      if (fullUri?.path == tsFullUri.path) {
        final newUrl = LocalServerNative.getLocalUrlOnlyPathAndQuery(
          tsFullUri,
          handleType: LocalServerHandleType.cachedVideo,
        );
        m3u8.segments[i] = segment.copyWith(rawUrl: newUrl);
        overwrite = true;
      }
    }
    if (!overwrite) return;

    final preCachedKey = getPreCachedM3u8Key(m3u8Uri);
    await _cacheManager.removeFile(preCachedKey);
    final content = m3u8.toString();
    // logger.d('====> content: $content');
    final bytes = utf8.encode(content);
    await _cacheManager.putFile(
      m3u8Uri.toString(),
      bytes,
      key: preCachedKey,
      fileExtension: 'm3u8',
    );
    logger.d('Pre-cached M3U8 updated: cacheKey:$preCachedKey');
  }

  Future<void> _checkQueue() async {
    if (_tsQueueLocked) return;
    if (_tsQueue.isEmpty) return;
    try {
      _tsQueueLocked = true;
      final first = _tsQueue.removeFirst();
      await _modifyPreCachedM3u8(first.$1, first.$2);
    } finally {
      _tsQueueLocked = false;
      _checkQueue();
    }
  }

  void _addToSuccessQueue(Uri m3u8Uri, Uri tsUri) {
    _tsQueue.add((m3u8Uri, tsUri));
    _checkQueue();
  }

  Future<void> add(String m3u8Uri, {Map<String, String>? headers}) async {
    final u = Uri.tryParse(m3u8Uri);
    if (u == null) return;
    return addUri(u, headers: headers);
  }

  Future<void> addUri(Uri m3u8Uri, {Map<String, String>? headers}) async {
    // TODO: 支持web
    if (kIsWeb) return;
    final m3u8UriString = m3u8Uri.toString();
    final key = getM3u8CacheKey(m3u8Uri);
    try {
      logger.d('Pre-caching M3U8: $m3u8UriString');
      final file = await _cacheManager.downloadFile(m3u8UriString, key: key);
      final content = await file.file.readAsString();
      final m3u8 = M3u8File.parse(content);
      if (m3u8 == null) return;
      // TODO:预缓存enc.key
      for (int i = 0; i < m3u8.segments.length && i < cacheTsCount; i++) {
        final segment = m3u8.segments[i];
        final tsFullUri = segment.fullUri(m3u8Uri);
        if (tsFullUri == null) continue;
        final cacheKey = getTsCacheKey(tsFullUri);
        final tsFullUriString = tsFullUri.toString();
        _cacheManager
            .downloadFile(
          tsFullUriString,
          key: cacheKey,
          authHeaders: headers,
        )
            .then((_) {
          _addToSuccessQueue(m3u8Uri, tsFullUri);
          logger.d('Pre-cache success TS,key:$cacheKey url:$tsFullUriString');
        }).catchError((e) {
          logger.d('Pre-cache fail TS,key:$cacheKey url:$tsFullUriString e:$e');
        });
      }
    } catch (e) {
      logger.d('Failed to pre-cache M3U8: $m3u8UriString e:$e');
    }
  }
}

// ignore: non_constant_identifier_names
final M3u8PreCache = _M3u8PreCache();

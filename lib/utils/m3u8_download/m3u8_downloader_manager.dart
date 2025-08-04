import 'package:collection/collection.dart';
import 'package:get/get.dart';

import '../../env/environment_service.dart';
import '../../event_bus/event_bus.dart';
import '../../model/play/video_detail_model.dart';
import '../../model/video_base_model.dart';
import '../../services/storage_service.dart';
import '../logger.dart';
import 'events/m3u8_download_downloading_event.dart';
import 'events/m3u8_download_registered_event.dart';
import 'm3u8_download_record.dart';
import 'm3u8_download_record_state.dart';
import 'm3u8_downloader.dart';

const _tryCountMax = 5; // 重试次数
const _concurrencyCount = 3; // 下载并发数

class _M3u8DownloadManager {
  final _downloading = <int>{};
  final _downloadingDownloader = <int, M3u8Downloader>{};

  StorageService get _storageService => Get.find<StorageService>();

  void _d(String m) {
    if (Environment.enableM3u8DownloadLog) {
      logger.d('[M3u8DownloadManager] $m');
    }
  }

  void loadRecords() {
    final records = _storageService.allM3u8DownloadRecords;
    _d('loadRecords start total len:${records.length}');
    for (final e in records) {
      if (e.isFininshed) {
        _d('loadRecords videoId:${e.videoId},state:${e.state},desc:${e.stateDesc} skip.');
        continue;
      }
      register(e);
      _d('loadRecords register videoId:${e.videoId},state:${e.state}');
    }
  }

  // 时间倒序
  Iterable<M3u8DownloadRecord> get allRecordsByCreatedAtDesc =>
      _storageService.allM3u8DownloadRecords
          .sorted((a, b) => b.createdAt.difference(a.createdAt).inMicroseconds);
  // 时间正序
  Iterable<M3u8DownloadRecord> get _allRecordsByCreatedAtAsc =>
      _storageService.allM3u8DownloadRecords
          .sorted((a, b) => a.createdAt.difference(b.createdAt).inMicroseconds);

  M3u8DownloadRecord? getRecord(int videoId) =>
      _storageService.getM3u8DownloadRecord(videoId);

  Future<void> _deleteRecord(int videoId) =>
      _storageService.deleteM3u8DownloadRecord(videoId);

  bool hasRecord(int videoId) => getRecord(videoId) != null;

  Future<bool> register(M3u8DownloadRecord record) async {
    final old = getRecord(record.videoId);
    if (old != null) {
      if (old.isFininshed) {
        await _deleteRecord(record.videoId);
      }
    }
    await _storageService.saveM3u8DownloadRecord(record);

    EventBusInst.fire(M3u8DownloadRegisteredEvent(videoId: record.videoId));

    if (record.isWaiting) {
      _tryStartNext();
    }
    return true;
  }

  M3u8DownloadRecord? _tryPushToDownloading() {
    if (_downloading.length >= _concurrencyCount) return null;
    for (final e in _allRecordsByCreatedAtAsc) {
      if (e.isWaiting && !_downloading.contains(e.videoId)) {
        _downloading.add(e.videoId);
        return e;
      }
    }
    return null;
  }

  void _downloadingFinish(int videoId) {
    _downloading.remove(videoId);
    _downloadingDownloader[videoId]?.cancel();
    _downloadingDownloader.remove(videoId);
    _tryStartNext();
  }

  void _tryStartNext() {
    final record = _tryPushToDownloading();
    if (record == null) return;
    final fullUrl = record.fullUrl;
    _d('下载m3u8地址 >>>>>>>>>>>${fullUrl.toString()}');
    if (fullUrl == null) {
      record.state = M3u8DownloadRecordStateEnum.error;
      record.stateDesc = '下载链接错误';
      _storageService.saveM3u8DownloadRecord(record);

      _downloadingFinish(record.videoId);
      _d('bad url videoId:${record.videoId}');
      return;
    }

    final downloader = M3u8Downloader(
      fullUrl,
      videoId: record.videoId,
      onProgress: (downloadedTime, totalTime) {
        final rec = getRecord(record.videoId);
        if (rec == null) return;
        if (!rec.isWaiting) {
          assert(false, 'onProgress invoked when isProcessing');
          return;
        }
        EventBusInst.fire(
          M3u8DownloadDownloadingEvent(
            videoId: record.videoId,
            downloadedTime: downloadedTime,
            totalTime: totalTime,
          ),
        );
      },
      onDone: (filepath) {
        final rec = getRecord(record.videoId);
        if (rec == null) return;
        rec.state = M3u8DownloadRecordStateEnum.success;
        rec.downloadFilepath = filepath;
        _storageService.saveM3u8DownloadRecord(rec);
        _d('download success videoId:${rec.videoId}, filepath:${rec.downloadFilepath}');
        _downloadingFinish(rec.videoId);
      },
      onCancel: () {
        final rec = getRecord(record.videoId);
        if (rec == null) return;
        rec.state = M3u8DownloadRecordStateEnum.cancel;
        _storageService.saveM3u8DownloadRecord(rec);
        _downloadingFinish(rec.videoId);
      },
      onError: (desc) {
        final rec = getRecord(record.videoId);
        if (rec == null) return;
        rec.state = M3u8DownloadRecordStateEnum.error;
        rec.stateDesc = desc;
        _storageService.saveM3u8DownloadRecord(rec);
        _downloadingFinish(rec.videoId);
      },
      tryMax: _tryCountMax,
    );
    _downloadingDownloader[record.videoId] = downloader;
    downloader.start();
  }

  Future<bool> registerByDetail(VideoDetail detail) =>
      register(M3u8DownloadRecord.videoDetail(detail));

  Future<bool> registerByBase(VideoBaseModel base) =>
      register(M3u8DownloadRecord.videoBase(base));

  void _doCancel(int videoId) {
    final rec = getRecord(videoId);
    if (rec == null) return;
    rec.state = M3u8DownloadRecordStateEnum.cancel;
    _storageService.saveM3u8DownloadRecord(rec);
    _downloadingFinish(rec.videoId);
  }

  // 取消
  void cancel(int videoId) => _doCancel(videoId);
  // 取消->等待中
  bool resetToWaiting(int videoId) {
    final rec = getRecord(videoId);
    if (rec == null) return false;
    if (rec.state == M3u8DownloadRecordStateEnum.cancel ||
        rec.state == M3u8DownloadRecordStateEnum.error) {
      rec.state = M3u8DownloadRecordStateEnum.waiting;
      _storageService.saveM3u8DownloadRecord(rec);
      _tryStartNext();
      return true;
    }
    return false;
  }
}

// ignore: non_constant_identifier_names
final M3u8DownloadManager = _M3u8DownloadManager();

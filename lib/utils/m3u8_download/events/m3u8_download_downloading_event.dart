import 'm3u8_download_event.dart';

///
/// 采用时间进度，并不是大小进度
/// 当downloadedTime 有可能会大于totalTime, 这时不认为下载完成，  [M3u8DownloadNotifyState.success] 才认为完成
///

class M3u8DownloadDownloadingEvent extends M3u8DownloadEvent {
  final double? downloadedTime;
  final double? totalTime;
  M3u8DownloadDownloadingEvent({
    required super.videoId,
    required this.downloadedTime,
    required this.totalTime,
  }) : super(type: M3u8DownloadEventType.downloading);

  double? get progress {
    if (downloadedTime == null || totalTime == null) return 0;
    if (totalTime == 0) return null;
    final v = downloadedTime! / totalTime!;
    if (v < .0) return null;
    if (v >= 1.0) return 0.99999999; // 这里不返回1， 在onSuccess中处理
    return v;
  }

  double? get progressPercent {
    if (progress == null) return null;
    return progress! * 100;
  }

  String? get progressPercentStr {
    if (progressPercent == null) return null;
    return '${progressPercent!.toStringAsFixed(2)}%';
  }
}

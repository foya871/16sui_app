import 'm3u8_download_event.dart';

class M3u8DownloadRemoveFromQueueEvent extends M3u8DownloadEvent {
  M3u8DownloadRemoveFromQueueEvent({required super.videoId})
      : super(type: M3u8DownloadEventType.unregistered);
}

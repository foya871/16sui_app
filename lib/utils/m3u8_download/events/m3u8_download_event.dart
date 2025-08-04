/// 这里只有3种从record本身不能读取到信息时的事件
/// 其他时候都是通过record的自身状态来判断的
enum M3u8DownloadEventType {
  registered, // 添加到下载队列， 可能是新添加，也可能是覆盖(删除旧的)
  unregistered, // 从下载队列移除(目前没有,预留)
  downloading, // 下载中(进度)
}

abstract class M3u8DownloadEvent {
  final int videoId;
  final M3u8DownloadEventType type;
  M3u8DownloadEvent({required this.type, required this.videoId});
}

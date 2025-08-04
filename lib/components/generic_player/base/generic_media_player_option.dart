import 'package:flutter/foundation.dart';

import '../../../utils/enum.dart';
import '../../../utils/localserver/local_server_cross.dart';

class GenericMediaPlayerLocalServerOption {
  final bool enable;
  final LocalServerHandleType handleType;
  final bool https;

  const GenericMediaPlayerLocalServerOption.audio({
    this.enable = false,
    this.https = true,
  }) : handleType = LocalServerHandleType.audio;

  const GenericMediaPlayerLocalServerOption.cachedVideo({
    this.enable = false,
    this.https = true,
  }) : handleType = LocalServerHandleType.cachedVideo;

  const GenericMediaPlayerLocalServerOption({
    this.enable = false,
    this.handleType = LocalServerHandleType.cachedVideo,
    this.https = true,
  });
}

class GenericMediaPlayerOption {
  final GenericMediaPlayerLocalServerOption localServer;
  final bool autoPlay;
  final bool autoLoop;
  final double? initVolume; // 0-100
  final double? initSpeed;
  final VoidCallback? onReady; // 播放器准备就绪时调用
  final ValueCallback<bool>? onPlayOrPaused; // 播放、暂停
  final ValueCallback<bool>? onCompleted; // 播放完时
  final ValueCallback<double>? onVolume; // 音量
  final ValueCallback<Duration>? onPosition; //播放进度
  final ValueCallback<Duration>? onDuration; // 总时长
  final ValueCallback<Duration>? onBuffer; // 缓冲
  final ValueCallback<bool>? onBuffering; // 是否缓冲中
  final ValueCallback<int?>? onWidth; // 宽
  final ValueCallback<int?>? onHeight; // 高
  final ValueCallback<double>? onSpeed; // 播放速度
  final ValueCallback<String>? onError; // 错误回调

  const GenericMediaPlayerOption({
    this.localServer = const GenericMediaPlayerLocalServerOption(),
    this.autoPlay = true,
    this.autoLoop = true,
    this.initVolume,
    this.initSpeed,
    this.onReady,
    this.onPlayOrPaused,
    this.onCompleted,
    this.onVolume,
    this.onPosition,
    this.onDuration,
    this.onBuffer,
    this.onBuffering,
    this.onWidth,
    this.onHeight,
    this.onSpeed,
    this.onError,
  });
}

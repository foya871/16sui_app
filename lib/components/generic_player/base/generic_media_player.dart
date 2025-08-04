import 'dart:async';

import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../utils/localserver/local_server.dart';
import '../../../utils/logger.dart';
import 'generic_media_player_option.dart';
import 'media_kit_patch/media_kit_patch_safe_player.dart';

// audio/video
class GenericMediaPlayer {
  final GenericMediaPlayerOption option;
  late final LocalServer _localServer;
  late final Player _player;
  double get volume => _player.state.volume;
  double get speed => _player.state.rate;

  StreamSubscription? _playingSubs;
  StreamSubscription? _completedSubs;
  StreamSubscription? _volumeSubs;
  StreamSubscription? _postionSubs;
  StreamSubscription? _durationSubs;
  StreamSubscription? _bufferSubs;
  StreamSubscription? _bufferingSubs;
  StreamSubscription? _widthSubs;
  StreamSubscription? _heightSubs;
  StreamSubscription? _speedSubs;
  StreamSubscription? _errorSubs;

  final _initCompleter = Completer();
  GenericMediaPlayer({this.option = const GenericMediaPlayerOption()}) {
    _init().then((_) {
      _initCompleter.complete();
    });
  }

  Future<void> _init() async {
    _localServer = LocalServer(https: option.localServer.https);
    _player = MediaKitPatchSafePlayer(
      configuration: PlayerConfiguration(ready: option.onReady),
    );
    if (option.onPlayOrPaused != null) {
      _playingSubs = _player.stream.playing.listen(_listenPlaying);
    }
    if (option.onCompleted != null) {
      _completedSubs = _player.stream.completed.listen(_listenCompleted);
    }
    if (option.onVolume != null) {
      _volumeSubs = _player.stream.volume.listen(_listenVolume);
    }
    if (option.onPosition != null) {
      _postionSubs = _player.stream.position.listen(_listenPosition);
    }
    if (option.onDuration != null) {
      _durationSubs = _player.stream.duration.listen(_listenDuration);
    }
    if (option.onBuffer != null) {
      _bufferSubs = _player.stream.buffer.listen(_listenBuffer);
    }
    if (option.onBuffering != null) {
      _bufferSubs = _player.stream.buffering.listen(_listenBuffering);
    }
    if (option.onWidth != null) {
      _widthSubs = _player.stream.width.listen(_listenWidth);
    }
    if (option.onHeight != null) {
      _heightSubs = _player.stream.height.listen(_listenHeight);
    }
    if (option.onSpeed != null) {
      _speedSubs = _player.stream.rate.listen(_listenSpeed);
    }
    if (option.onError != null) {
      _errorSubs = _player.stream.error.listen(_listenError);
    }

    if (option.localServer.enable) {
      await _localServer.ensureRunning();
    }

    if (option.initVolume != null) {
      await _player.setVolume(option.initVolume!);
    }
    if (option.initSpeed != null) {
      await _player.setRate(option.initSpeed!);
    }
  }

  VideoController getVideoController(
          VideoControllerConfiguration? configuration) =>
      VideoController(
        _player,
        configuration: configuration ?? const VideoControllerConfiguration(),
      );

  void _listenPlaying(bool playing) {
    option.onPlayOrPaused?.call(playing);
  }

  void _listenCompleted(bool completed) {
    option.onCompleted?.call(completed);
    if (completed && option.autoLoop) {
      _player.play();
    }
  }

  void _listenVolume(double vol) {
    option.onVolume?.call(vol);
  }

  void _listenPosition(Duration postion) {
    option.onPosition?.call(postion);
  }

  void _listenDuration(Duration duration) {
    option.onDuration?.call(duration);
  }

  void _listenBuffer(Duration buffer) {
    option.onBuffer?.call(buffer);
  }

  void _listenBuffering(bool buffering) {
    option.onBuffering?.call(buffering);
  }

  void _listenWidth(int? width) {
    option.onWidth?.call(width);
  }

  void _listenHeight(int? height) {
    option.onHeight?.call(height);
  }

  void _listenSpeed(double speed) {
    option.onSpeed?.call(speed);
  }

  void _listenError(String error) {
    option.onError?.call(error);
  }

  Future<void> seek(Duration duration) async {
    await _initCompleter.future;
    await _player.seek(duration);
  }

  Future<void> open(String url, {Map<String, String>? headers}) async {
    await _initCompleter.future;
    String playUrl = url;
    if (option.localServer.enable) {
      playUrl = _localServer.getLocalUrl(
        url,
        handleType: option.localServer.handleType,
      );
      logger.d('>>>>localserver open<<<<<: $playUrl');
    }
    await _player.open(
      Media(playUrl, httpHeaders: headers),
      play: option.autoPlay,
    );
  }

  Future<void> play() async {
    await _initCompleter.future;
    await _player.play();
  }

  Future<void> pause() async {
    await _initCompleter.future;
    await _player.pause();
  }

  Future<void> stop() async {
    await _initCompleter.future;
    await _player.stop();
  }

  Future<void> setVolume(double volume) async {
    await _initCompleter.future;
    await _player.setVolume(volume);
  }

  Future<void> setSpeed(double speed) async {
    await _initCompleter.future;
    await _player.setRate(speed);
  }

  Future<void> setPlaylistMode(PlaylistMode mode) async {
    await _initCompleter.future;
    await _player.setPlaylistMode(mode);
  }

  Future<void> playOrPause() async {
    await _initCompleter.future;
    _player.playOrPause();
  }

  Future<void> dispose() async {
    if (option.localServer.enable) {
      await _localServer.stop();
    }
    _playingSubs?.cancel();
    _playingSubs = null;
    _completedSubs?.cancel();
    _completedSubs = null;
    _volumeSubs?.cancel();
    _volumeSubs = null;
    _postionSubs?.cancel();
    _postionSubs = null;
    _durationSubs?.cancel();
    _durationSubs = null;
    _bufferSubs?.cancel();
    _bufferSubs = null;
    _bufferingSubs?.cancel();
    _bufferingSubs = null;
    _widthSubs?.cancel();
    _widthSubs = null;
    _heightSubs?.cancel();
    _heightSubs = null;
    _speedSubs?.cancel();
    _speedSubs = null;
    _errorSubs?.cancel();
    _errorSubs = null;
    await _player.dispose();
  }
}

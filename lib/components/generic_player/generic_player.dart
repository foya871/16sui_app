import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:years_old_16/generate/app_image_path.dart';

import '../../utils/color.dart';
import '../../utils/logger.dart';
import '../image_view.dart';
import '../safe_state.dart';
import 'base/generic_media_player.dart';
import 'base/generic_media_player_option.dart';
import 'generic_player_model.dart';
import 'generic_player_normal_controls.dart';
import 'generic_player_option.dart';

/// [defaultExitNativeFullscreen]
Future<void> _defaultExitNativeFullscreen() async {
  try {
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      await Future.wait(
        [
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: SystemUiOverlay.values,
          ),
          SystemChrome.setPreferredOrientations(
            [
              DeviceOrientation.portraitUp,
              DeviceOrientation.portraitDown,
            ],
          ),
        ],
      );
    } else if (GetPlatform.isMacOS || Platform.isWindows || Platform.isLinux) {
      await const MethodChannel('com.alexmercerind/media_kit_video')
          .invokeMethod(
        'Utils.ExitNativeFullscreen',
      );
    }
  } catch (exception, stacktrace) {
    debugPrint(exception.toString());
    debugPrint(stacktrace.toString());
  }
}

class GenericPlayerController {
  GenericMediaPlayer? _player;
  VideoState? _videoState;

  Future<void>? play() => _player?.play();
  Future<void>? pause() => _player?.pause();
  Future<void>? playOrPause() => _player?.playOrPause();
  Future<void>? setVolume(double v) => _player?.setVolume(v);
  Future<void>? setSpeed(double v) => _player?.setSpeed(v);
  double? get volume => _player?.volume;

  Future<bool?>? toggleFullscreen() async {
    if (_videoState == null) return null;
    if (!_videoState!.mounted) return null;
    await _videoState!.toggleFullscreen();
    return _videoState!.isFullscreen();
  }
}

class GenericPlayer extends StatefulWidget {
  final GenericPlayerModel model;
  final GenericPlayerOption? option;
  const GenericPlayer(this.model, {super.key, this.option});

  @override
  State<GenericPlayer> createState() => _GenericPlayerState();
}

class _GenericPlayerState extends SafeState<GenericPlayer> {
  late final GenericMediaPlayer _player;
  late final VideoController _videoController;
  late final GenericPlayerController _controller;

  GenericPlayerModel get model => widget.model;
  GenericPlayerOption? get option => widget.option;
  bool get enableLocalServer => option?.enableLocalServer ?? false;
  var _startPlay = false;
  @override
  void initState() {
    _player = GenericMediaPlayer(
        option: GenericMediaPlayerOption(
      initVolume: option?.initVolume,
      initSpeed: option?.initSpeed,
      localServer: GenericMediaPlayerLocalServerOption.cachedVideo(
        enable: enableLocalServer,
      ),
      onPlayOrPaused: _listenPlaying,
      onCompleted: _listenCompleted,
      onVolume: _listenVolume,
      onPosition: _listenPosition,
      onDuration: _listenDuration,
      onBuffer: _listenBuffer,
    ));
    logger.d(">>>>GenericPlayer<<< init ${model.playUrl}");
    _player.open(model.playUrl);
    _controller = option?.controller ?? GenericPlayerController();
    _controller._player = _player;
    _videoController = _player.getVideoController(
      VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller._player = null;
    _controller._videoState = null;

    _player.dispose();
    super.dispose();
  }

  void _listenPlaying(bool playing) {
    // if (playing && !_startPlay) {
    //   _startPlay = true;
    //   setState(() {});
    // }
    option?.onPlayOrPaused?.call(playing);
  }

  void _listenCompleted(bool completed) {
    option?.onCompleted?.call(completed);
    if (option?.autoLoop == true) {
      _player.seek(Duration.zero);
      _player.play();
    }
  }

  void _listenVolume(double volume) => option?.onVolume?.call(volume);
  void _listenPosition(Duration position) async {
    option?.onPosition?.call(position);
    if (position.inMilliseconds >= 100 && !_startPlay && !kIsWeb) {
      _startPlay = true;
      await _player.seek(Duration.zero);
      _player.play();
      setState(() {});
    }
  }

  void _listenDuration(Duration duration) => option?.onDuration?.call(duration);

  void _listenBuffer(Duration duration) async {}

  Widget _buildBackground(BuildContext context) =>
      option?.backgroundBuilder?.call(context, model) ??
      SizedBox.expand(
        child: Container(color: COLOR.black),
      );

  Widget _buildCover(BuildContext context) =>
      option?.coverBuilder?.call(context, model) ??
      Center(
        child: ImageView(
          src: model.coverImg,
          width: Get.width,
          fit: BoxFit.fitWidth,
          defaultPlace: AppImagePath.app_default_placeholder_v,
        ),
      );

  Widget _buildVideo(BuildContext context) {
    final normalTheme =
        option?.controlsThemeNormal ?? kDefaultMaterialVideoControlsThemeData;
    final fullscreenTheme = option?.controlsThemeFullscreen ??
        kDefaultMaterialVideoControlsThemeDataFullscreen;

    return MaterialVideoControlsTheme(
      normal: normalTheme,
      fullscreen: fullscreenTheme,
      child: Video(
        fill: Colors.transparent,
        width: option?.width,
        height: option?.height,
        onEnterFullscreen: () async {
          if (!kIsWeb) await defaultEnterNativeFullscreen();
          await Future.delayed(const Duration(seconds: 1));
          await _player.play();
        },
        onExitFullscreen: _defaultExitNativeFullscreen,
        controls: (state) {
          _controller._videoState = state;
          if (state.isFullscreen()) {
            return MaterialVideoControls(state);
          } else {
            return GenericPlayerNormalControls(state);
          }
        },
        controller: _videoController,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Widget _buildBody(BuildContext context) => Stack(
        children: [
          _buildBackground(context),
          if (!_startPlay) Positioned.fill(child: _buildCover(context)),
          Positioned.fill(child: _buildVideo(context)),
        ],
      );
  @override
  Widget build(BuildContext context) => SizedBox(
        width: option?.width,
        height: option?.height,
        child: _buildBody(context),
      );
}

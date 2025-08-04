import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/app_bg_view.dart';
import '../../../../components/generic_player/base/generic_media_player.dart';
import '../../../../components/generic_player/base/generic_media_player_option.dart';
import '../../../../components/image_view.dart';
import '../../../../components/safe_state.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';

class NovelAudioPlayerController {
  _State? _state;

  Future<void>? stop() => _state?._player.stop();

  Future<void>? open(String url) => _state?._player.open(url);

  Future<void>? pause() => _state?._player.pause();

  Future<void>? play() => _state?._player.play();
}

class NovelAudioPlayer extends StatefulWidget {
  final Function(GenericMediaPlayer) initCallback;
  final VoidCallback? onTapCatalog;
  final VoidCallback? onTapPrev;
  final VoidCallback? onTapNext;
  final VoidCallback? onCompleted;
  final VoidCallback? onTapComment;
  final FutureOr<bool> Function()? playChecker;
  final FutureOr<bool> Function()? seekChecker;
  final NovelAudioPlayerController? controller;
  final int commentCount;

  const NovelAudioPlayer({
    super.key,
    required this.initCallback,
    this.onTapCatalog,
    this.onTapPrev,
    this.onTapNext,
    this.onCompleted,
    this.onTapComment,
    this.playChecker,
    this.seekChecker,
    this.controller,
    this.commentCount = 0,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<NovelAudioPlayer> {
  late final GenericMediaPlayer _player;
  var _postion = Duration.zero;
  var _duration = Duration.zero;
  var _bufferPostion = Duration.zero;
  var _playing = false;
  var _dragging = false;

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _player = GenericMediaPlayer(
      option: GenericMediaPlayerOption(
        autoLoop: false,
        autoPlay: false,
        localServer:
            const GenericMediaPlayerLocalServerOption.audio(enable: false),
        onDuration: (v) {
          setState(() => _duration = v);
        },
        onPosition: (v) {
          if (_dragging) return;
          setState(() => _postion = v);
        },
        onPlayOrPaused: (v) {
          setState(() => _playing = v);
        },
        onCompleted: (v) {
          if (v) {
            widget.onCompleted?.call();
          }
        },
        onBuffer: (v) {
          setState(() => _bufferPostion = v);
        },
      ),
    );
    widget.initCallback(_player);
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    _player.dispose();
    super.dispose();
  }

  // 不同时传入
  Future<void> _checkAndSeek({
    Duration? postion,
    Duration? offset,
  }) async {
    if (postion == null && offset == null) return;
    if (widget.seekChecker != null) {
      if (!await widget.seekChecker!()) {
        return;
      }
    }
    if (offset != null) {
      postion = _postion + offset;
      if (postion < Duration.zero) {
        postion = Duration.zero;
      } else if (postion > _duration) {
        postion = _duration - const Duration(milliseconds: 500);
      }
    }
    await _player.seek(postion!);
  }

  Widget _buildSeekBar() => Slider(
        activeColor: COLOR.themeSelectedColor,
        secondaryTrackValue: _bufferPostion.inMilliseconds.toDouble(),
        secondaryActiveColor: COLOR.themeSelectedColor.withValues(alpha: 0.3),
        inactiveColor: COLOR.color_f3f5f8,
        value: _postion.inMilliseconds.toDouble(),
        min: 0.0,
        max: _duration.inMilliseconds.toDouble(),
        onChangeStart: (_) {
          _dragging = true;
        },
        onChanged: (pos) {
          setState(() {
            _postion = Duration(milliseconds: pos.toInt());
          });
        },
        onChangeEnd: (v) async {
          _dragging = false;
          await _checkAndSeek(postion: _postion);
        },
      );

  Widget _buildPlaying() => Icon(
        _playing ? Icons.pause : Icons.play_arrow,
        color: COLOR.color_676c73,
        size: 35.w,
      ).onOpaqueTap(
        () async {
          if (!_playing && widget.playChecker != null) {
            if (!await widget.playChecker!()) {
              return;
            }
          }
          await _player.playOrPause();
        },
      );

  @override
  Widget build(BuildContext context) => Container(
        color: COLOR.white,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            10.verticalSpace,
            _buildChapterTitleView(),
            8.verticalSpace,
            _buildSeekBarRow(),
            _buildOperationRow(),
            kIsWeb ? 50.verticalSpace : 15.verticalSpace,
          ],
        ),
      );

  _buildChapterTitleView() => Row(
        children: [
          ImageView(
            src: AppImagePath.comics_novel_audio,
            width: 13.w,
            height: 13.w,
          ),
          10.horizontalSpace,
          TextView(
            text: "有声小说",
            fontSize: 12.w,
            color: COLOR.black,
          ),
          const Spacer(),
          ImageView(
            src: AppImagePath.comics_vip_exclusive,
            height: 15.w,
          ),
        ],
      );

  Widget _buildSeekBarRow() => Row(
        children: [
          _buildPostion(),
          Expanded(child: _buildSeekBar()),
          _buildDuration(),
        ],
      );

  Widget _buildPostion() => Text(
        Utils.secondsToTime(_postion.inSeconds, defaultValue: '00:00'),
        style: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_8e8e93,
        ),
      );

  Widget _buildDuration() => Text(
        Utils.secondsToTime(_duration.inSeconds, defaultValue: '00:00'),
        style: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_8e8e93,
        ),
      );

  Widget _buildOperationRow() => Row(
        children: [
          _buildCatalog(),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSkipPrev(),
                25.horizontalSpace,
                _buildPlaying(),
                25.horizontalSpace,
                _buildSkipNext(),
              ],
            ),
          ),
          _buildComment(),
          10.horizontalSpace,
        ],
      );

  Widget _buildCatalog() => AppBgView(
        width: 60.w,
        height: 30.w,
        radius: 15.w,
        backgroundColor: COLOR.color_f3f5f8,
        text: "目录",
        textColor: COLOR.color_8e8e93,
        textSize: 12.w,
        onTap: (widget.onTapCatalog),
      );

  Widget _buildSkipPrev() => ImageView(
        src: AppImagePath.comics_novel_to_previous,
        width: 17.w,
        height: 17.w,
      ).onOpaqueTap(widget.onTapPrev);

  Widget _buildSkipNext() => ImageView(
        src: AppImagePath.comics_novel_to_next,
        width: 17.w,
        height: 17.w,
      ).onOpaqueTap(widget.onTapNext);

  Widget _buildComment() => Badge.count(
        count: widget.commentCount,
        offset: Offset(5.w, -10.w),
        backgroundColor: COLOR.color_FF5C5C,
        child: ImageView(
          src: AppImagePath.comics_novel_comment,
          width: 16.w,
          height: 16.w,
        ),
      ).onOpaqueTap(widget.onTapComment);
}

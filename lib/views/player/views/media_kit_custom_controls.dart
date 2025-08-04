/*
 * @Author: wangdazhuang
 * @Date: 2025-01-13 14:52:40
 * @LastEditTime: 2025-07-03 14:36:13
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/views/media_kit_custom_controls.dart
 */

import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/widgets/video_controls_theme_data_injector.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/controllers/video_play_controller.dart';
import 'package:years_old_16/views/player/utils/player_utils.dart';
import 'package:years_old_16/views/player/views/mediakit_duration.dart';
import 'package:years_old_16/views/player/views/mediakit_position.dart';
import '../../../assets/styles.dart';
import '../../../components/easy_toast.dart';
import '../../../utils/color.dart';
import '../../../utils/logger.dart';
import 'av_player_loading.dart';
import 'video_progress_download_vertical_button.dart';

// ignore: must_be_immutable
class MediaKitCustomControls extends StatefulWidget {
  final BuildContext buildContext;
  Size? viewSize;
  Rect? texturePos;
  BuildContext? pageContent;
  String? playerTitle;
  bool? hideBack;
  double? asp;

  ///顶部
  Widget? topTitle;
  List<Widget>? rightItems;

  MediaKitCustomControls({
    super.key,
    required this.buildContext,
    this.asp,
    this.viewSize,
    this.texturePos,
    this.pageContent,
    this.playerTitle,
    this.hideBack = false,
    //顶部title，
    this.topTitle,
    //右边的items
    this.rightItems,
  });

  @override
  // ignore: library_private_types_in_public_api
  _MediaKitCustomControlsState createState() => _MediaKitCustomControlsState();
}

class _MediaKitCustomControlsState extends State<MediaKitCustomControls> {
  ///是否显示倍数
  bool _showSpeed = false;
  final List<String> _speedList = ['0.5', '0.75', '1', '1.5', '2'];
  String _currentSpeed = '1';

  Timer? _hideTimer;
  bool _hideStuff = false;

  final barHeight = 55.0;
  final barContainerHeight = 35.0;

  final centerSeekBarHeight = 5.0;

  final centerBtnSize = 45.0;
  final thumbSize = 18.0;

  bool tapped = false;
  double slider = 0.0;

  bool _isBuffering = false;
  StreamSubscription? _bufferingStateSubs;

  ///下载按钮
  void _addDownloadButton() {
    if (widget.rightItems?.isNotEmpty == true) {
      final lenth = widget.rightItems!.length;
      if (lenth == 3) {
        final vc = Get.find<VideoPlayController>();
        final video = vc.video.value;
        widget.rightItems!.insert(
            2,
            VideoProgressDownloadVerticalButton(
              vc: vc,
              detail: video,
              tap: () async {
                if (PlayerUtils.isLand()) {
                  ///
                  await PlayerUtils.return2Por();
                  Get.back();
                } else {
                  Get.back();
                }
              },
            ));
      }
    }
  }

  @override
  void didChangeDependencies() {
    _addSubscriptionListeners();
    final value = controller(context).player.state.rate;
    final current = double.parse(_currentSpeed);
    if (current != value) {
      if (mounted) {
        setState(() {
          _currentSpeed = '$value';
        });
      }
    }
    super.didChangeDependencies();
  }

  ///监听器
  void _addSubscriptionListeners() {
    Player player = controller(context).player;
    _bufferingStateSubs = player.stream.buffering.listen((v) {
      if (v != _isBuffering) {
        if (mounted) {
          setState(() {
            _isBuffering = v;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _bufferingStateSubs?.cancel();
    super.dispose();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 3), () {
      setState(() {
        _hideStuff = true;
      });
    });
  }

  void _cancelAndRestartTimer() {
    if (_hideStuff == true) {
      _startHideTimer();
    }
    setState(() {
      _hideStuff = !_hideStuff;
    });
  }

  bool get _isHorizonVideo => (widget.asp ?? 16 / 9.0) >= 1;
  // 底部左下按钮
  Widget _buildPlayStateBtn() {
    return const Padding(
      padding: EdgeInsets.only(left: 5),
      child: MaterialPlayOrPauseButton(
        iconColor: Colors.white,
        iconSize: 22,
      ),
    );
  }

  ///当前位置
  Widget _buildCurrentTime() {
    return const MediakitPosition(
      style: TextStyle(
        fontSize: 14.0,
        color: Colors.white,
      ),
    );
  }

  ///时长
  Widget _buildDurationTime() {
    return const MediakitDuration(
      style: TextStyle(
        fontSize: 14.0,
        color: Colors.white,
      ),
    );
  }

  ///进度条
  Widget _buildSliderBar(BuildContext context) {
    return const Expanded(
      child: Padding(
        padding: EdgeInsets.only(right: 5, left: 5),
        child: MaterialSeekBar(),
      ),
    );
  }

  ///全屏按钮
  _buildFullScreenBtn(BuildContext context) {
    // final isLand = MediaQuery.of(context).orientation == Orientation.landscape;
    final isFull = isFullscreen(context);
    return IconButton(
      icon: const Icon(Icons.fullscreen),
      padding: const EdgeInsets.only(left: 5.0, right: 10.0),
      color: Colors.white,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onPressed: () async {
        if (isFull) {
          await PlayerUtils.exitFull(context);
          Get.find<VideoPlayController>().updateIsFull(false);
          if (!kIsWeb && _isHorizonVideo) {
            PlayerUtils.return2Por();
          }
        } else {
          await PlayerUtils.enter2Full(context);
          Get.find<VideoPlayController>().updateIsFull(true);
          if (!kIsWeb && _isHorizonVideo) {
            PlayerUtils.enter2Land();
          }
        }
      },
    );
  }

  // 底部
  AnimatedOpacity _buildBottomBar(BuildContext context) {
    return AnimatedOpacity(
      opacity: _hideStuff ? 0.0 : 0.8,
      duration: const Duration(milliseconds: 400),
      child: Container(
        alignment: Alignment.center,
        decoration: !PlayerUtils.isFull(context) && !PlayerUtils.isLand()
            ? const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(AppImagePath.app_default_gradient),
                  fit: BoxFit.fill,
                ),
              )
            : null,
        child: SizedBox(
          height: barHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // 按钮 - 播放/暂停
              _buildPlayStateBtn(),
              // 已播放时间
              _buildCurrentTime(),
              // 播放进度
              _buildSliderBar(context),
              const SizedBox(width: 10.0),
              // 时长
              _buildDurationTime(),
              const SizedBox(width: 10.0),
              Text('${_currentSpeed}X', style: kTextStyle(Colors.white))
                  .onTap(() {
                setState(() {
                  _showSpeed = true;
                });
              }),

              // 按钮 - 全屏/退出全屏
              _buildFullScreenBtn(context),
              // const MaterialFullscreenButton()
            ],
          ),
        ),
      ),
    );
  }

  bool get _hasTopTitle => widget.topTitle != null;
  bool get _hasRightItems => widget.rightItems?.isNotEmpty == true;

  ///VIP
  Widget _buildVipButtonView() {
    // final discount = Get.find<UserService>().user.vipGoldVideoDis ?? 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          alignment: Alignment.center,
          width: 160,
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: const Color(0xffffc59c).withValues(alpha: 0.7),
          ),
          child: TextView(
            text: Consts.vipMaxDiscountTips,
            style: kTextStyle(Colors.white, fontsize: 14),
          ),
        ).onTap(
          () async {
            if (isFullscreen(context)) {
              if (PlayerUtils.isLand()) {
                ///横
                await PlayerUtils.return2Por();
                Get.back();
                Get.toVip();
              } else {
                ///
                Get.back();
                Get.toVip();
              }
            } else {
              Get.toVip();
            }
          },
        ),
      ],
    );
  }

  bool get _goldReason {
    final isVIP = Get.find<UserService>().isVIP;
    final video = Get.find<VideoPlayController>().video.value;
    final canWatch = video.canWatch ?? false;
    final isPay = video.videoType == VideoTypeValueEnum.Pay;
    return !isVIP && !canWatch && isPay;
  }

  // 播放器顶部 返回 + 标题
  AnimatedOpacity _buildTopBar(BuildContext context) {
    final isFull = isFullscreen(context);
    final isLand =
        MediaQuery.of(Get.context!).orientation == Orientation.landscape;
    final vc = Get.find<VideoPlayController>();
    _addDownloadButton();
    var opac = 0.0;
    if (!isFull) opac = 1.0;
    if (!_hideStuff) opac = 1.0;
    // final sysH = MediaQuery.of(widget.buildContext).padding.top;
    const fixedH = 15.0;
    const margin = EdgeInsets.only(top: fixedH, right: 12);
    return AnimatedOpacity(
      opacity: opac,
      duration: const Duration(milliseconds: 400),
      child: Visibility(
        visible: widget.hideBack == true ? false : true,
        child: Container(
          margin: margin,
          alignment: Alignment.centerLeft,
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                color: Colors.white,
                padding: const EdgeInsets.only(left: 10.0, right: 10.0),
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onPressed: () async {
                  final full = isFullscreen(context);
                  logger.d('full screen >>>> $full isLand >>> $isLand');

                  if (full) {
                    await exitFullscreen(context);
                    //回归正常屏幕方向
                    if (!kIsWeb && isLand) {
                      PlayerUtils.return2Por();
                    }
                  } else {
                    Get.back();
                  }
                },
              ),
              if (_hasTopTitle && isLand) Expanded(child: widget.topTitle!),
              if (_hasRightItems && isLand)
                ...widget.rightItems!.mapIndexed((i, e) {
                  if (i == 2) return e.marginRight(20);
                  return e
                      .marginRight(i == widget.rightItems!.length - 1 ? 0 : 20)
                      .onOpaqueTap(() => _tapAction(
                            vc: vc,
                            index: i,
                          ));
                }).toList(),
              if (!isLand && _goldReason) Expanded(child: _buildVipButtonView())
            ],
          ),
        ),
      ),
    );
  }

// 暂停 + 播放
  _buildPlayPauseBtn() => MaterialPlayOrPauseButton(
      iconSize: centerBtnSize, iconColor: Colors.white);

  ///快退快进
  _forwardOrBackAction(bool back, BuildContext _) async {
    final player = controller(_).player;
    var current = player.state.position.inSeconds;
    final duration = player.state.duration;
    if (back) {
      ///快退
      current = current - 10;
      if (current < 0) current = 0;
      await player.seek(Duration(seconds: current));
    } else {
      ///快进
      current = current + 10;
      if (current > duration.inSeconds && duration != Duration.zero) {
        current = duration.inSeconds;
      }
      await player.seek(Duration(seconds: current));
    }
  }

//快退
  _buildBack10Btn(BuildContext _) {
    return MaterialCustomButton(
      onPressed: () => _forwardOrBackAction(true, _),
      icon: Icon(
        Icons.replay_10_outlined,
        color: Colors.white,
        size: centerBtnSize,
      ),
      iconSize: centerBtnSize,
    );
  }

  ///快进
  _buildForward10Btn(BuildContext _) {
    return MaterialCustomButton(
      onPressed: () => _forwardOrBackAction(false, _),
      icon: Icon(
        Icons.forward_10_outlined,
        color: Colors.white,
        size: centerBtnSize,
      ),
      iconSize: centerBtnSize,
    );
  }

  // 居中按钮
  Widget _buildCenterBtns(BuildContext _) {
    if (_hideStuff) return const SizedBox.shrink();
    return Container(
      color: Colors.transparent,
      height: double.infinity,
      width: double.infinity,
      child: Center(
          child: AnimatedOpacity(
        opacity: _hideStuff ? 0.0 : 0.7,
        duration: const Duration(milliseconds: 400),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildBack10Btn(_),
            const SizedBox(width: 20),
            _buildPlayPauseBtn(),
            const SizedBox(width: 20),
            _buildForward10Btn(_),
          ],
        ),
      )),
    );
  }

  ///中间
  _buildCenterBox(BuildContext context) {
    // 中间按钮
    return Expanded(
      child: GestureDetector(
        onTap: () => _cancelAndRestartTimer.call(),
        child: SizedBox(
          child: Stack(
            children: <Widget>[
              // 中间按钮
              if (!_isBuffering)
                Align(
                    alignment: Alignment.center,
                    child: _buildCenterBtns(context)),
              if (_isBuffering)
                const Align(
                    alignment: Alignment.center, child: AvPlayerLoading()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpeeds() {
    return Positioned.fill(
        child: Container(
      color: const Color.fromRGBO(0, 0, 0, 0.5),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: _speedList.map((v) {
          final current = double.parse(v) == double.parse(_currentSpeed);
          final bgColor =
              current ? COLOR.themeSelectedColor : COLOR.color_999999;
          return Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: bgColor, borderRadius: BorderRadius.circular(5)),
            height: 30,
            width: 50,
            margin: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'X$v',
              style: kTextStyle(Colors.white),
            ),
          ).onTap(() async {
            await controller(context).player.setRate(double.parse(v));
            EasyToast.show('X$v');
            setState(() {
              _currentSpeed = v;
              _showSpeed = false;
            });
          });
        }).toList(),
      ),
    ).onTap(() {
      setState(() {
        _showSpeed = false;
      });
    }));
  }

  Future<void> _tapAction({
    required VideoPlayController vc,
    required int index,
  }) async {
    if (index == 0) {
      // 收藏
      vc.toggleFav();
    } else if (index == 1) {
      //点赞
      vc.toggleLike();
    } else {
      //分享
      if (PlayerUtils.isFull(context)) {
        await PlayerUtils.return2Por();
        _jump2Share();
      } else {
        _jump2Share();
      }
    }
  }

  Future<void> _jump2Share() async {
    await PlayerUtils.exitFull(context);
    Get.toShare();
  }

  ///底部操作按钮
  Widget _buildBottomWidgets(BuildContext context) {
    final vc = Get.find<VideoPlayController>();
    final has =
        !PlayerUtils.isLand() && isFullscreen(context) && _hasRightItems;
    if (!has) return const SizedBox.shrink();
    return AnimatedOpacity(
      opacity: _hideStuff ? 0.0 : 0.8,
      duration: const Duration(milliseconds: 400),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: widget.rightItems!.mapIndexed((index, e) {
          if (index == 2) return e;
          return e.onTap(() => _tapAction(index: index, vc: vc));
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSafeArea = isFullscreen(context) || PlayerUtils.isLand();
    return SafeArea(
      top: isSafeArea,
      bottom: isSafeArea,
      child: VideoControlsThemeDataInjector(
        child: GestureDetector(
          onTap: _cancelAndRestartTimer,
          child: AbsorbPointer(
            absorbing: _hideStuff,
            child: Stack(
              children: [
                Column(
                  children: <Widget>[
                    // 播放器顶部控制器
                    _buildTopBar(context),
                    if (PlayerUtils.isLand() && _goldReason)
                      _buildVipButtonView().marginTop(10),
                    //中间
                    _buildCenterBox(context),
                    // 播放器底部控制器
                    _buildBottomBar(context),
                    //底部按钮
                    _buildBottomWidgets(context),
                    //底部间隙
                    if (kIsWeb &&
                        isFullscreen(context) &&
                        !PlayerUtils.isLand())
                      const SizedBox(height: 15),
                  ],
                ),
                if (_showSpeed) _buildSpeeds(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

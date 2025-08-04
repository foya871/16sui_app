/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barrage/flutter_barrage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/env/environment_service.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/play/cdn_model.dart';
import 'package:years_old_16/model/play/video_detail_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../model/play/barrage_model.dart';
import '../../../model/video_base_model.dart';
import '../../../utils/color.dart';
import '../utils/player_utils.dart';

class VideoPlayController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  static const aspRatio = 16.0 / 9.0;

  static double get videoH => Get.width / aspRatio;

  ///播放器初始化
  RxBool playerInitialized = false.obs;

  Rx<VideoDetail> video = VideoDetail.fromJson({}).obs;
  RxList<VideoBaseModel> guessLikeItems = <VideoBaseModel>[].obs;

  ///左下角倒计时广告
  // int timerAdCount = 0;
  // RxBool showTimerAd = false.obs;
  // Timer? timerTimer;
  // AdInfoModel timerAd = AdInfoModel.fromJson({});

  // bool get _timerAdIsNull =>
  //     timerAd.adId == AdInfoModel.fromJson({}).adId;

  int get _videoId => _video.videoId ?? 0;

  VideoDetail get _video => video.value;

  bool get videoEmpty => _video.videoId == VideoDetail.fromJson({}).videoId;

  ///获取播放地址
  String get _playPath => Environment.buildAuthPlayUrlString(
      videoUrl: _video.videoUrl,
      id: _video.cdnRes?.id,
      authKey: _video.authKey);

  // BuildContext? ctx;
  // updateBuildContext(BuildContext context) => ctx = context;

  final tfController = TextEditingController();
  final node = FocusNode();

  bool _isFull = false;

  updateIsFull(bool isFull) => _isFull = isFull;

  double get videoAsp {
    var w = _video.width ?? 0.0;
    if (w == 0) w = 16.0;
    var h = _video.height ?? 0.0;
    if (h == 0) h = 9.0;
    return w / h;
  }

  ///是否是第一次进入播放页
  bool _fisrtIn = true;

  ///刷新
  void _updateUI() => update();

  ///暂停广告
  // AdInfoModel stopAd = AdInfoModel.fromJson({});
  // bool get _stopAdIsNull => stopAd.adId == AdInfoModel.fromJson({}).adId;
  // RxBool showStopAd = false.obs;

  /// player相关
  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;

  // StreamSubscription<bool>? _playingSubs;
  Duration playPostion = Duration.zero;
  StreamSubscription<Duration>? _postionSubs;
  StreamSubscription<Duration>? _durationSubs;
  Duration _duration = Duration.zero;
  late TabController tabController;

  ///记录一开始播放了
  bool _start2Play = false;
  bool _playEnd = false;

  ///是否开了弹幕开关
  RxBool dmOpen = true.obs;

  void toggleDmOpen() => dmOpen.value = !dmOpen.value;
  final barrageLoaded = false.obs;
  final barrageInitBullets = <Bullet>[];

  final barrageController = BarrageWallController(
      timelineNotifier: ValueNotifier<BarrageValue>(BarrageValue()));
  bool playing = false;

  // ///左下角倒计时
  // _timerAdStart() {
  //   if (!_timerAdIsNull && !showTimerAd.value) {
  //     showTimerAd.value = true;
  //     timerTimer = Timer.periodic(
  //       const Duration(seconds: 1),
  //       (timer) {
  //         if (timerAdCount > 0) {
  //           timerAdCount -= 1;
  //         } else {
  //           timer.cancel();
  //           showTimerAd.value = false;
  //         }
  //         _updateUI();
  //       },
  //     );
  //   }
  // }

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    Get.find<UserService>().updateAPIAssetsInfo();
    final videoId = Get.arguments;
    assert(videoId != null && videoId is int, 'videoId illegal!');
    fetchVideoDetailByVideoId(videoId);

    ever(dmOpen, (value) {
      if (value && !barrageController.isEnabled) {
        barrageController.enable();
      } else {
        barrageController.disable();
      }
    });
    super.onInit();
  }

  ///切换播放源
  fetchVideoDetailByVideoId(int videoId) async {
    Api.reportAppEvent(event: AppEvent.click_video);
    if (_fisrtIn) change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailByVideoId(videoId: videoId);
    if (_fisrtIn) change(null, status: RxStatus.success());
    if (resp == null) return;
    video.value = resp;
    _updateUI();
    _changePlayPath(resp.playerPath);
    fetchGuessLikeList(videoId: videoId);
    _fetchBarrageList(videoId: videoId);
  }

  ///更换播放源
  _changePlayPath(String videoURL) async {
    _resetBeforePlay();
    if (player == null) {
      _initPlayController(videoURL);
    } else {
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL), play: true).then((___) {
        playerInitialized.value = true;
        _updateUI();
      });
    }
    _fisrtIn = true;
  }

  void _resetBeforePlay() {
    _start2Play = false;
    _playEnd = false;
    playerInitialized.value = false;

    // ///暂停广告
    // stopAd = AdInfoModel.fromJson({});
    // final items = initSequenceAdvertisementInfo(AdApiType.VIDEO_PAUSED);
    // if (items.isNotEmpty) {
    //   final randomIndex = Random().nextInt(items.length);
    //   stopAd = items[randomIndex];
    // }

    // ///倒计时广告
    // timerTimer?.cancel();
    // showTimerAd.value = false;
    // timerAd = AdInfoModel.fromJson({});
    // final _ = AdUtils().getAdInfo(AdApiType.PLAY_MARK);
    // if (_ != null) {
    //   timerAd = _;
    //   timerAdCount = _.minStaySecond ?? 15;
    // }
  }

  ///初始化播放器
  _initPlayController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized.value = true;
        _updateUI();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(
      player!,
      configuration: VideoControllerConfiguration(
        enableHardwareAcceleration: !GetPlatform.isAndroid,
      ),
    );
    player!.open(Media(videoURL));
    _addVideoListeners();
  }

  ///正在播放
  // void _playingListener(bool event) {
  //   playing = event;
  //   if (event) {
  //     ///正在播放
  //     if (showStopAd.value) {
  //       showStopAd.value = false;
  //       _updateUI();
  //     }
  //   } else {
  //     ///暂停了
  //     if (!showStopAd.value && !_stopAdIsNull && _start2Play && !_playEnd) {
  //       showStopAd.value = true;
  //       _updateUI();
  //     }
  //   }
  // }

  void showVIPPermission() =>
      DialogUtils.showVipDialog(VipDialogType.openVIP2Full);

  void showPayPermission() => DialogUtils.showVipDialog(
        VipDialogType.dialogTypeVipSheet,
        goldNum: '${_video.price?.toDouble() ?? 0}',
        onPayTypeSelected: (payType) {
          _buyAction(payType: payType, purSuccess: () => Get.back());
        },
      );

  void _permissionToast() {
    if (isVipVideo) {
      ///视频视频
      showVIPPermission();
    } else if (haveNoTimes) {
      //免费视频
      DialogUtils.showVipDialog(VipDialogType.freeVideoNoTimes);
    } else if (isPurVideo) {
      ///金币视频
      showPayPermission();
    }
  }

  ///播放结束
  void _playCompleteListener(bool event) async {
    if (!_playEnd && event) _playEnd = true;
    if (event) {
      if (_video.canWatch == false) {
        if (_isFull) {
          ///
          if (PlayerUtils.isLand()) {
            await PlayerUtils.return2Por();
            Timer.periodic(const Duration(seconds: 1), (t) {
              t.cancel();
              _permissionToast();
            });
          } else {
            await exitFullscreen(Get.context!);
            _permissionToast();
          }
        } else {
          _permissionToast();
        }
      }
    }
  }

  void _notifyBarrage() {
    if (isClosed) return;
    barrageController.timelineNotifier?.value = BarrageValue(
      timeline: playPostion.inMilliseconds,
      isPlaying: playing,
    );
  }

  ///播放进度
  void _playPostionListener(Duration postion) {
    final milseconds = postion.inMicroseconds;
    final dur = _duration.inSeconds;
    playPostion = postion;
    if (dur > 0) _playEnd = postion.inSeconds >= dur - 1;
    _notifyBarrage();
    if (!_start2Play && milseconds > 200) {
      _start2Play = true;
      // _timerAdStart();
      if (!kIsWeb) {
        player!.seek(Duration.zero).then((_) {
          player!.play();
        });
      }
    }
  }

  ///总时长
  void _playDurationListener(Duration duration) => _duration = duration;

  ///添加监听器
  void _addVideoListeners() {
    // _playingSubs = player!.stream.playing.listen(_playingListener);
    _completePosSubs = player!.stream.completed.listen(_playCompleteListener);
    _postionSubs = player!.stream.position.listen(_playPostionListener);
    _durationSubs = player!.stream.duration.listen(_playDurationListener);
  }

  bool get isVipVideo => _video.reasonType == VideoReasonTypeValueEnum.VIP;

  bool get haveNoTimes =>
      _video.reasonType == VideoReasonTypeValueEnum.HaveNoTimes;

  bool get isPurVideo => _video.reasonType == VideoReasonTypeValueEnum.NeedPay;

  ///卸载定时器和监听器
  void _unLoadSubscriptions() {
    // timerTimer?.cancel();
    // _playingSubs?.cancel();
    _completePosSubs?.cancel();
    _postionSubs?.cancel();
    _durationSubs?.cancel();
  }

  @override
  void onClose() {
    _unLoadSubscriptions();
    tabController.dispose();
    logger.d("destroy called,release memory!");
    player?.dispose();
    super.onClose();
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    _video.cdnRes = resp;
    _changePlayPath(_playPath);
  }

  ///业务操作接口处理

  //弹幕
  _fetchBarrageList({required int videoId}) async {
    barrageLoaded.value = false;
    final result = await Api.fetchBarrageListByVideoId(videoId: videoId);
    if (result.isNotEmpty) {
      final bullets = _generateBarrageBullets(result);
      barrageInitBullets.assignAll(bullets);
      barrageController.enable();
    }
    barrageLoaded.value = result.isNotEmpty;
  }

  //
  // 按时间线 均匀分布
  // 如果在播放中途开启，之前不会显示
  List<Bullet> _generateBarrageBullets(List<BarrageModel> comments) {
    if (comments.isEmpty) return [];
    const startOffsetTime = 3;
    const endOffsetTime = 3;
    final playTime = (_video.playTime ?? 0) - startOffsetTime - endOffsetTime;
    if (playTime <= 0) return []; // 时间也太短了吧..直接不显示
    final interval = (playTime * 1000) ~/ comments.length;
    return comments.mapIndexed(
      (i, e) {
        final showTime = startOffsetTime * 1000 + i * interval;
        return Bullet(
          child: Text(
            e.content ?? '',
            // '$showTime',
            style: TextStyle(
              color: COLOR.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          showTime: showTime,
        );
      },
    ).toList();
  }

  //发送弹幕
  sendBarrage({required String content}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.sendBarrage(
            content: content,
            videoId: _video.videoId ?? 0,
          );
        });
    tfController.text = '';
    node.unfocus();
    if (result) {
      showToast("弹幕成功！");
    }
  }

  ///猜你喜欢
  fetchGuessLikeList({required int videoId}) async {
    if (_fisrtIn) {
      final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
      if (items != null) {
        guessLikeItems.value = items;
        _updateUI();
      }
    } else {
      ///
      final items = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            return await Api.fetchGuessLikeVideoList(videoId: videoId);
          });
      if (items?.isNotEmpty == true) {
        guessLikeItems.value = items!;
        _updateUI();
      }
    }
  }

  //点赞
  toggleLike() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoLike(_videoId, like: _video.like!);
        });
    if (resp) {
      _video.like = !_video.like!;
      _video.likes = _video.like! ? _video.likes! + 1 : _video.likes! - 1;
      _updateUI();
    }
  }

  ///收藏
  toggleFav() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoFav(_videoId, fav: _video.favorite);
        });
    if (resp) {
      _video.favorite = !_video.favorite!;
      _video.favorites =
          _video.favorite! ? _video.favorites! + 1 : _video.favorites! - 1;
      if (_video.favorite == true) showToast('加入收藏!');
      _updateUI();
    }
  }

  /// 购买
  _buyAction({int payType = 1, VoidCallback? purSuccess}) async {
    final service = Get.find<UserService>();
    final isPay = payType == 1;
    final ok = isPay
        ? service.checkGold(_video.price!)
        : service.checkLuoLiCoin(_video.price! * 10);
    if (!ok) {
      DialogUtils.showVipDialog(
        VipDialogType.goldNotEnough,
        goldNum: '${_video.price!}',
      );
      return;
    }

    final purResult = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.purVideo(
          videoId: _videoId,
          payType: payType,
        );
      },
    );
    if (purResult) {
      purSuccess?.call();
      _video.canWatch = true;
      fetchVideoDetailByVideoId(_videoId);
    }
  }

  ///反馈
  feedBack({required String title, VoidCallback? done}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.feedVideo(videoId: _videoId, title: title);
        });
    if (result) showToast("感谢您的反馈！");
    Get.back();
  }
}

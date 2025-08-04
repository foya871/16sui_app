import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/utils/dialog_units.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/popup/bottomsheet/base_confirm_buy_bottom_sheet.dart';
import '../../../../components/popup/dialog/future_loading_dialog.dart';
import '../../../../http/api/api.dart';
import '../../../../model/play/cdn_model.dart';
import '../../../../routes/routes.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/busy_future.dart';
import '../../../../utils/logger.dart';
import '../short_video_player_page_controller.dart';
import 'short_video_model.dart';

class ShortVPCellController extends GetxController with BusyFuture, StateMixin {
  late final ShortVideoModel _video;
  final _videoInited = Completer<bool>(); // _video 是否初始化

  final showMuteButton = false;
  final initVolume = 100.0;

  final muted = false.obs;

  final playerController = GenericPlayerController();
  late ShortVideoPlayerPageController pageController;
  final topAdsClosed = false.obs;
  final clearMode = false.obs;

  late final StreamSubscription? _settingPlaySpeedSubs;

  ///清屏模式
  void toggleClearMode() {
    clearMode.value = !clearMode.value;
    update();
  }

  void init(
    ShortVideoModel video, {
    required ShortVideoPlayerPageController pageController,
  }) {
    logger.d('init video index:${video.index}, ${video.dynamicId}');
    if (!_videoInited.isCompleted) {
      _video = video;
      this.pageController = pageController;
      _settingPlaySpeedSubs = localStore.listen(
        StorageKey.shortSettingPlaySpeed,
        (_) => _refreshSettingPlaySpeed(),
      );
      _resetMuted(initVolume);
      _refreshSettingPlaySpeed();

      refreshPlayer();
      _videoInited.complete(true);
    }
  }

  ShortVideoModel get video => _video;

  void _refreshSettingPlaySpeed() {
    playerController.setSpeed(localStore.shortSettingPlaySpeed);
  }

  void _playOrPause() {
    if (isClosed) return;
    if (pageController.pageVisible &&
        pageController.currentIndex == video.index) {
      playerController.play();
    } else {
      playerController.pause();
    }
  }

  void onTapCloseTopAds() => topAdsClosed.value = true;

  void onPageVisibleChange(bool pageVisible) => _playOrPause();

  void onPageIndexChange(int pageIndex) => _playOrPause();

  void onTapGoldBuy() => _buyAction();

  void onTapSelectCdnConfirm(CdnRsp cdnRsp) {
    // if (video.detail == null) return;
    // if (cdnRsp.id == video.detail!.cdnRes.id) return;
    // video.detail!.cdnRes = cdnRsp;
    // refreshPlayer();
  }

  void onToggleVolume() {
    if (muted.value) {
      playerController.setVolume(100);
    } else {
      playerController.setVolume(0);
    }
  }

  void _reloadAfterBuySuccess() {
    video.fetchDetail(forceRetry: true);
    waitLoadingDetail();
  }

  // 购买
  Future _buyAction() async {
    if (video.detail == null) return;
    final detail = video.detail!;
    final userService = Get.find<UserService>();

    BaseConfirmBuyBottomSheet(
      price: detail.price!,
      onTapPay: (int payType) async {
        final ok = await FutureLoadingDialog(
          Api.buyDynamic(detail.dynamicId!, payType: 1),
          tips: '购买中...',
        ).show();
        if (ok != true) return;
        Get.back(); // BaseConfirmBuyBottomSheet
        EasyToast.show('购买成功!');
        userService.updateAPIAssetsInfo();
        _reloadAfterBuySuccess();
      },
      onTapRecharge: Get.toWallet,
    ).show();
  }

  // Future<void> toggleMute() async {
  //   final volume = webVolume.value;
  //   if (volume != 100) {
  //     await player?.setVolume(100);
  //     webVolume.value = 100;
  //   } else {
  //     await player?.setVolume(0);
  //     webVolume.value = 0;
  //   }
  // }

  Future<void> refreshPlayer() async {
    final detail = await _video.fetchDetail();
    if (isClosed) return;
    if (detail == null) return;
    final videoURL = detail.videoContent?.video?.playPath ?? '';
    logger.d('播放地址>>>>>$videoURL');
    // 全部刷新
    change(null, status: RxStatus.success());
  }

  void onPlayCompleted(bool completed) {
    if (isClosed) return;
    if (!completed) return;
    pageController.onPlayerCompleted();
    if (video.detail == null) return;
    if (video.detail!.canWatch == true) return;
    if (ScreenUtil().orientation == Orientation.portrait) {
      if (video.detail!.reasonType == 2) {
        ///金币视频
        DialogUtils.showVipDialog(
          VipDialogType.dialogTypeVipSheet,
          goldNum: '${video.detail!.price}',
          unique: true,
          onPayTypeSelected: (payType) async {
            final userService = Get.find<UserService>();
            final goldOk = userService.checkGold(video.detail!.price!);
            if (!goldOk && payType == 1) {
              DialogUtils.showVipDialog(VipDialogType.goldNotEnough,
                  goldNum: '${video.detail!.price}');
              return;
            }
            final ok = await FutureLoadingDialog(
              Api.buyDynamic(video.detail!.dynamicId!, payType: 1),
              tips: '购买中...',
            ).show();
            if (ok != true) return;
            Get.back(); // BaseConfirmBuyBottomSheet
            EasyToast.show('购买成功!');
            userService.updateAPIAssetsInfo();
            _reloadAfterBuySuccess();
          },
        );
      } else {
        DialogUtils.showVipDialog(
          VipDialogType.openVIP2Full,
          unique: true,
        );
      }
    }
  }

  void _resetMuted(double volume) {
    muted.value = volume == .0;
  }

  void onVolume(double vol) {
    if (isClosed) return;
    _resetMuted(vol);
    // pageController.volume = vol;
  }

  void waitLoadingDetail({bool forceRetry = false}) async {
    change(null, status: RxStatus.loading());
    await _videoInited.future;
    await _video.fetchDetail(forceRetry: forceRetry);
    if (isClosed) return;
    if (_video.detail == null) {
      change(null, status: RxStatus.error());
    } else {
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    logger.d('Short cell set onInit ...');
    waitLoadingDetail();
    super.onInit();
  }

  @override
  void onClose() {
    logger.d('short player dispose index:${_video.index}, ${_video.dynamicId}');
    // _disposePlayer();
    _settingPlaySpeedSubs?.cancel();

    super.onClose();
  }
}

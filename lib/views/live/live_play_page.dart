/*
 * @Author: wangdazhuang
 * @Date: 2025-03-14 19:24:45
 * @LastEditTime: 2025-07-01 11:31:10
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/live/live_play_page.dart
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/grid_view/heighted_grid_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/views/av_player_loading.dart';
import 'package:years_old_16/views/player/views/live_kit_controls.dart' as live;
import 'package:visibility_detector/visibility_detector.dart';
import '../../components/text_view.dart';
import '../../utils/utils.dart';
import 'live_play_page_controller.dart';

class LivePlayPage extends GetView<LivePlayPageController> {
  const LivePlayPage({super.key});

  ///头部
  Widget _buildHeader() {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: COLOR.transparent,
      centerTitle: false,
      title: Row(
        children: [
          ImageView(
            src: controller.model.value.avatarUrl ?? '',
            width: 34.w,
            height: 34.w,
            borderRadius: BorderRadius.circular(17.w),
            defaultPlace: AppImagePath.app_default_avatar,
          ),
          5.horizontalSpace,
          Expanded(
            child: SizedBox(
              height: 34.w,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(controller.model.value.username ?? '',
                      style: kTextStyle(COLOR.color_53575E, fontsize: 13.w)),
                  Row(
                    children: [
                      Icon(Icons.group, color: COLOR.color_676C73, size: 10.w),
                      5.horizontalSpace,
                      Text(
                          Utils.numFmt(
                              controller.model.value.viewersCount ?? 0),
                          style: kTextStyle(Colors.white, fontsize: 10.w)),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
      actions: [
        Image.asset(AppImagePath.live_share, width: 58.w, height: 28.w)
            .onTap(() => Get.toShare()),
        15.horizontalSpace,
        Image.asset(AppImagePath.live_exit, width: 33.w, height: 33.w)
            .onTap(() => Get.back()),
      ],
    );
  }

  ///权限view

  ///视频box
  Widget _buildLiveBox() {
    if (controller.model.value.username == '' || controller.playerVC == null) {
      return SizedBox(
        height: 220.w,
        width: double.infinity,
        child: const AvPlayerLoading(),
      );
    }

    final videoH = 220.w;
    const themColor = COLOR.themeSelectedColor;
    final controls = MaterialVideoControlsTheme(
      normal: const MaterialVideoControlsThemeData(
        seekBarMargin: EdgeInsets.only(bottom: 25),
        seekBarPositionColor: themColor,
        seekBarThumbColor: themColor,
      ),
      fullscreen: const MaterialVideoControlsThemeData(
        seekBarMargin: EdgeInsets.only(bottom: 15),
        seekBarPositionColor: themColor,
        seekBarThumbColor: themColor,
      ),
      child: live.LiveKitControls(
        buildContext: Get.context!,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
        vipPermission: controller.showPermissionUI.value,
      ),
    );
    return SizedBox(
        width: double.infinity,
        height: 220.w,
        child: Stack(
          children: [
            Positioned.fill(
              child: Video(
                key: const Key('c-video-player'),
                controller: controller.playerVC!,
                filterQuality: FilterQuality.none,
                controls: (__) => controls,
                onEnterFullscreen: () async {
                  _autoPlay();
                },
                onExitFullscreen: () async {
                  if (controller.showPermissionUI.value) return;
                  _autoPlay();
                },
              ),
            ),
          ],
        ));
  }

  ///推出全屏后的自动播放
  void _autoPlay() {
    Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }

  ///热门直播
  HeightedGridView _buildHotList() {
    return HeightedGridView.sliver(
      crossAxisCount: 2,
      itemCount: controller.hotList.length,
      itemBuilder: (context, index) {
        final itemW = (Get.width - 24.w - 8.w) / 2.0;
        final itemH = 92.w;
        final item = controller.hotList.value[index];
        return Container(
          width: itemW,
          height: itemH,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.w)),
          child: Stack(
            children: [
              ImageView(
                src: item.avatarUrl ?? '',
                width: itemW,
                height: itemH,
                borderRadius: BorderRadius.circular(10.w),
                defaultPlace: AppImagePath.app_default_placeholder,
              ),
              Positioned(
                right: 6.w,
                top: 3.w,
                child: SizedBox(
                  width: itemW,
                  height: 20.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(Icons.radio_button_checked_outlined,
                          size: 10.w, color: Colors.greenAccent),
                      TextView(
                          text: '直播中', color: Colors.white, fontSize: 10.w),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 6.w,
                right: 6.w,
                bottom: 3.w,
                child: SizedBox(
                  width: itemW,
                  height: 20.w,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextView(
                            text: item.username ?? '',
                            color: Colors.white,
                            fontSize: 10.w),
                      ),
                      Icon(Icons.group, size: 10.w, color: Colors.white),
                      Text(
                          Utils.numFmt(
                              controller.model.value.viewersCount ?? 0),
                          style: kTextStyle(Colors.white, fontsize: 10.w)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ).onTap(() {
          controller.changeLiveHost(item);
        });
      },
      rowSepratorBuilder: (context, index) => SizedBox(height: 8.w),
    );
  }

  Widget _liveAds() {
    final ads = controller.liveAds;
    if (ads.isEmpty) return const SizedBox.shrink();
    final gap = 8.w;
    final itemW = (Get.width - 24.w - 4 * gap) / 5.0;
    return Wrap(
      spacing: gap,
      runSpacing: gap,
      children: ads
          .map(
            (e) => SizedBox(
              width: itemW,
              child: Column(
                children: [
                  ImageView(
                    src: e.adImage ?? '',
                    borderRadius: BorderRadius.circular(4.w),
                    width: itemW,
                    height: itemW,
                  ),
                  3.verticalSpace,
                  SizedBox(
                    width: itemW,
                    child: TextView(
                      text: e.adName ?? '',
                      color: COLOR.color_18191c,
                      fontSize: 13.w,
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            ).onTap(() => kAdjump(e)),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
        (_) => VisibilityDetector(
              key: Key(controller.model.value.username ?? ''),
              onVisibilityChanged: (info) {
                final visibleValue = info.visibleFraction;
                if (visibleValue == 0.0) {
                  ///暂停
                  final isLive = Get.isRegistered<LivePlayPageController>() ||
                      Get.isPrepared<LivePlayPageController>();
                  if (isLive) {
                    Get.find<LivePlayPageController>().player?.pause();
                  }
                } else if (visibleValue == 1.0) {
                  Get.find<UserService>().updateAPIUserInfo();
                }
              },
              child: Scaffold(
                backgroundColor: Colors.white,
                body: Column(
                  children: [
                    _buildHeader(),
                    _buildLiveBox(),
                    Expanded(
                      child: SizedBox(
                        child: CustomScrollView(
                          slivers: [
                            if (controller.liveAds.isNotEmpty)
                              15.verticalSpace.sliver,
                            if (controller.liveAds.isNotEmpty)
                              Text("热门APP",
                                      style: kTextStyle(Colors.black,
                                          fontsize: 18.w,
                                          weight: FontWeight.bold))
                                  .sliver,
                            if (controller.liveAds.isNotEmpty)
                              15.verticalSpace.sliver,
                            _liveAds().sliver,
                            15.verticalSpace.sliver,
                            Text("热门直播",
                                    style: kTextStyle(Colors.black,
                                        fontsize: 18.w,
                                        weight: FontWeight.bold))
                                .sliver,
                            10.verticalSpace.sliver,
                            _buildHotList(),
                          ],
                        ),
                      ).marginHorizontal(12.w),
                    ),
                  ],
                ),
              ),
            ),
        onLoading: const AvPlayerLoading());
  }
}

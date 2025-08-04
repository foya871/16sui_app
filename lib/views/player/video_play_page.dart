/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-06-30 13:53:39
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/video_play_page.dart
 */
import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barrage/flutter_barrage.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/play/video_detail_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/views/player/views/bottom_input_box.dart';
import 'package:years_old_16/views/player/views/feed_back_view.dart';
import 'package:years_old_16/views/player/views/play_intro_view.dart';
import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../utils/widget_utils.dart';
import 'views/av_player_loading.dart';
import 'views/choose_line_view.dart';
import 'views/comment_list.dart';
import 'views/media_kit_custom_controls.dart' as custom;
import 'views/try_watch_view.dart';

class VideoPlayPage extends GetView<VideoPlayController> {
  const VideoPlayPage({super.key});

  Widget _buildTopItem({required String icon, required String title}) {
    final isshare = title == '分享';
    return Stack(
      alignment: Alignment.topRight,
      children: [
        SizedBox(
          width: 55,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(icon, width: 22, height: 22),
              const SizedBox(height: 5),
              TextView(text: title, color: Colors.white, fontSize: 16),
            ],
          ),
        ),
        if (isshare)
          Positioned(
            right: 0,
            top: 0,
            child: Image.asset(
              AppImagePath.player_zq,
              width: 24,
              height: 14,
            ),
          ),
      ],
    );
  }

  VideoDetail get video => controller.video.value;
  int get favN => video.favorites ?? 0;
  bool get fav => video.favorite ?? false;
  String get favIcon =>
      fav ? AppImagePath.player_fav_y : AppImagePath.player_fav_white;
  int get likeN => video.likes ?? 0;
  bool get like => video.like ?? false;
  String get likeIcon =>
      like ? AppImagePath.player_like_y : AppImagePath.player_like_white;

  List<Widget> get _topRightItems => [
        _buildTopItem(title: Utils.numFmt(favN), icon: favIcon),
        _buildTopItem(title: Utils.numFmt(likeN), icon: likeIcon),
        _buildTopItem(title: '分享', icon: AppImagePath.player_share_white),
      ];

  _buildPlayer(BuildContext context) {
    if (!controller.playerInitialized.value) return const AvPlayerLoading();
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.themeSelectedColor;
    final key = Key('${controller.video.value.videoId ?? 0}');
    const themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        asp: controller.videoAsp,
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
        topTitle: TextView(
            text: controller.video.value.title ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            color: Colors.white,
            fontSize: 17),
        rightItems: _topRightItems,
      ),
    );

    final h = MediaQuery.of(context).size.height;
    return Video(
      width: double.infinity,
      height: isFullscreen(context) ? h : VideoPlayController.videoH,
      key: key,
      controller: controller.playerVC!,
      controls: (videoState) => controls,
      onEnterFullscreen: () async {
        _autoplayAction(context);
      },
      onExitFullscreen: () async {
        _autoplayAction(context);
      },
    );
  }

  // 弹幕
  Widget _buildBarrageCommentLayer() => Obx(
        () {
          if (controller.barrageLoaded.isTrue) {
            return BarrageWall(
              controller: controller.barrageController,
              width: 1.sw,
              bullets: controller.barrageInitBullets,
              child: const SizedBox.shrink(),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      );

  void _visibleAction(VisibilityInfo info) {
    if (info.visibleFraction == 1) {
    } else if (info.visibleFraction == 0.0) {
      /// push了或者销毁了
      final isLive = Get.isRegistered<VideoPlayController>() ||
          Get.isPrepared<VideoPlayController>();
      if (isLive) {
        ///暂停
        final _ = Get.find<VideoPlayController>();
        _.player?.pause();
      }
    }
  }

  ///顶部播放器
  _buildPlayBox(BuildContext context) {
    return SizedBox(
      height: VideoPlayController.videoH,
      child: Stack(
        children: [
          //播放器
          _buildPlayer(context),
          Positioned(
            top: ScreenUtil().statusBarHeight + 56.w,
            height: 100.w,
            width: 1.sw,
            child: _buildBarrageCommentLayer(),
          ),
          //试看
          TryWatchView(vc: controller),
        ],
      ),
    );
  }

  Widget _buildItem(
      {required String title, required String icon, VoidCallback? onTap}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(icon, width: 16.w, height: 16.w),
        5.horizontalSpace,
        TextView(
          text: title,
          color: const Color(0xff8e8e93),
          fontSize: 13.w,
        )
      ],
    ).onTap(onTap);
  }

  List<Widget> tabs(List<String> titles) {
    return titles.mapIndexed((index, e) {
      if (index == 0) {
        return TextView(text: e).marginSymmetric(horizontal: 12.w);
      }
      final num = controller.video.value.commentNum ?? 0;
      final hasComment = num > 0;
      //评论单独处理
      return Row(
        children: [
          Tab(text: hasComment ? "$e $num" : e),
        ],
      );
    }).toList();
  }

  List<Widget> headerItems() {
    final line = controller.video.value.cdnRes?.line ?? '';
    final currentLine = line.isEmpty ? '更换线路' : line;
    return [
      Expanded(
        child: Container(
          height: 23.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: const Color(0xfff3f5f8),
              borderRadius: BorderRadius.circular(12.5.w)),
          // padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: WidgetUtils.buildTextField(
              null, 25.w, 12.w, COLOR.color_111316, "点我发弹幕",
              hintColor: COLOR.color_8e8e93,
              controller: controller.tfController,
              focusNode: controller.node,
              action: TextInputAction.send,
              backgroundColor: COLOR.transparent, onEditingComplete: () {
            final content = controller.tfController.text;
            controller.node.unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
            if (content.isNotEmpty) controller.sendBarrage(content: content);
          }),
        ),
      ),
      5.horizontalSpace,
      Obx(
        () => Image.asset(
          controller.dmOpen.value
              ? AppImagePath.player_dm
              : AppImagePath.player_dm_n,
          width: 18.w,
          height: 18.w,
        ).onTap(controller.toggleDmOpen),
      ),
      10.horizontalSpace,
      _buildItem(
        title: "反馈",
        icon: AppImagePath.player_feedback,
        onTap: () {
          Get.bottomSheet(
            isDismissible: true,
            isScrollControlled: true,
            backgroundColor: Colors.white,
            FeedBackView(onTap: (e) => controller.feedBack(title: e)),
          );
        },
      ),
      10.horizontalSpace,
      _buildItem(
        title: currentLine,
        icon: AppImagePath.player_line,
        onTap: () => Get.bottomSheet(
          isDismissible: true,
          isScrollControlled: true,
          backgroundColor: Colors.white,
          ChooseLineView(
            controller: controller,
            onTap: (line) {
              controller.changeLine(line);
              Get.back();
            },
          ),
        ),
      ),
    ];
  }

  Widget _buildTabHeaders(List<String> titles) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TabBar(
          tabs: tabs(titles),
          controller: controller.tabController,
          isScrollable: true,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          tabAlignment: TabAlignment.start,
          indicatorSize: TabBarIndicatorSize.label,
          indicator: EasyFixedIndicator(
              borderRadius: Styles.borderRadius.m,
              color: COLOR.color_08b4fd,
              width: 10.w,
              height: 3.w),
          labelStyle: TextStyle(
              color: COLOR.black, fontSize: 14.w, fontWeight: FontWeight.bold),
          unselectedLabelStyle:
              TextStyle(color: COLOR.color_8e8e93, fontSize: 14.w),
          indicatorPadding: EdgeInsets.only(bottom: 8.w),
          dividerColor: COLOR.scaffoldBg,
          labelPadding: EdgeInsets.zero,
        ),
        15.horizontalSpace,
        ...headerItems(),
        10.horizontalSpace,
      ],
    );
  }

  Widget _buildBottom() {
    final titles = ["简介", "评价"];
    return Expanded(
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles),
            Expanded(
              child: TabBarView(
                controller: controller.tabController,
                children: [
                  PlayIntroView(vc: controller),
                  PlayCommentList(
                    videoId: controller.video.value.videoId ?? 0,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('video-player'),
      onVisibilityChanged: _visibleAction,
      child: SafeArea(
        bottom: false,
        child: Scaffold(
          backgroundColor: COLOR.scaffoldBg,
          body: controller.obx(
            (_) {
              return Center(
                child: Column(
                  children: [
                    _buildPlayBox(context),
                    _buildBottom(),
                    BottomInputBox(vc: controller),
                  ],
                ),
              );
            },
            onLoading: const AvPlayerLoading(),
          ),
        ),
      ),
    );
  }

  ///全屏或者推出全屏吼自动播放
  void _autoplayAction(BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 500),
      (timer) {
        final isLive = Get.isRegistered<VideoPlayController>() ||
            Get.isPrepared<VideoPlayController>();
        if (isLive) {
          final vc = Get.find<VideoPlayController>();
          vc.player?.play();
        }
        timer.cancel();
      },
    );
  }
}

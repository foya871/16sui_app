import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../../assets/styles.dart';
import '../../../../components/base_page/base_error_widget.dart';
import '../../../../components/generic_player/generic_player.dart';
import '../../../../components/generic_player/generic_player_model.dart';
import '../../../../components/generic_player/generic_player_option.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/community/community_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/extension.dart';
import '../../../community/detail/community_operation_cell.dart';
import '../../../player/views/av_player_loading.dart';
import 'short_v_p_cell_controller.dart';
import 'short_v_p_desc_area.dart';
import 'short_v_p_pause_widget.dart';
import 'short_video_model.dart';

class ShortVPCell extends StatelessWidget {
  final ShortVideoModel video;
  final ShortVPCellController controller;
  final double topHeight;
  final Alignment? seekBarAlignment;
  final double? uiLayerBottomMargin;
  final EdgeInsets? bottomButtonBarMargin;

  const ShortVPCell(
    this.video, {
    super.key,
    required this.controller,
    required this.topHeight,
    this.seekBarAlignment,
    this.uiLayerBottomMargin,
    this.bottomButtonBarMargin,
  });

  Widget _buildMute() => Obx(
        () {
          final muted = controller.muted.value;
          return Image.asset(
            muted ? AppImagePath.short_mute_y : AppImagePath.short_mute,
            width: 20.w,
            height: 20.w,
          ).onTap(controller.onToggleVolume);
        },
      );

  Widget _buildPlayer(BuildContext context) => GenericPlayer(
        key: ValueKey(video.detail?.videoContent?.video?.playPath ?? ''),
        GenericPlayerModel(
          coverImg: video.detail?.videoContent?.video?.coverImg ?? '',
          playUrl: video.detail?.videoContent?.video?.playPath ?? '',
        ),
        option: GenericPlayerOption(
          enableLocalServer: false,
          controller: controller.playerController,
          onCompleted: controller.onPlayCompleted,
          onVolume: controller.onVolume,
          initVolume: controller.initVolume,
          initSpeed: controller.pageController.initSpeed,
          controlsThemeFullscreen:
              kDefaultMaterialVideoControlsThemeDataFullscreen.copyWith(
            seekBarThumbColor: COLOR.playerThemColor,
            seekBarPositionColor: COLOR.playerThemColor,
            bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
            topButtonBar: [
              IconButton(
                onPressed: () => controller.playerController.toggleFullscreen(),
                icon: const Icon(
                  Consts.defaultBackButtonIcon,
                  color: COLOR.white,
                ),
              ),
              5.horizontalSpace,
              Expanded(child: Text(video.detail!.title!)),
            ],
          ),
          controlsThemeNormal: GeneriVideoControlsNormalThemeData(
              pause: const ShortVPPauseWidget(),
              bufferingIndicatorBuilder: (_) => const AvPlayerLoading(),
              displaySeekBar: true,
              visibleOnMount: true,
              bottomButtonBarMargin: bottomButtonBarMargin ??
                  const EdgeInsets.only(left: 16.0, right: 8.0),
              seekBarAlignment: Alignment.center,
              bottomButtonBar: [
                5.horizontalSpace,
                if (controller.showMuteButton) _buildMute().marginRight(10.w),
                MaterialPositionIndicator(
                    style: kTextStyle(Colors.white, fontsize: 13.w)),
                5.horizontalSpace,
                const Expanded(child: MaterialSeekBar()),
                5.horizontalSpace,
              ]),
        ),
      );

  Widget _buildFullscreen() => LayoutBuilder(builder: (context, constraints) {
        final videoDetailWidth = video.detail!.videoContent?.video?.width ?? 0;
        final videoDetailHeight =
            video.detail!.videoContent?.video?.height ?? 0;
        if (videoDetailWidth == 0 || videoDetailHeight == 0) {
          return const SizedBox.shrink();
        }
        final asp = videoDetailWidth / videoDetailHeight;
        if (asp < (16 / 9)) return const SizedBox.shrink();
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        if (maxWidth.isInfinite || maxHeight.isInfinite) {
          assert(false, 'short_v_p_cell bad fullscreen constraints');
          return const SizedBox.shrink();
        }
        final videoRealHeight = maxWidth / asp;
        final paddingTop = maxHeight / 2 + videoRealHeight / 2 + 7.w;
        return SizedBox.expand(
          child: Column(
            children: [
              SizedBox(height: paddingTop),
              Image.asset(
                AppImagePath.short_fullscreen,
                width: 97.w,
                height: 33.w,
              ).onTap(controller.playerController.toggleFullscreen),
            ],
          ),
        );
      });

  // Widget _buildOperations() => ShortVPOperationArea(
  //       controller.video.base,
  //       controller: controller,
  //       onTapLine: controller.onTapSelectCdnConfirm,
  //       onTapClearMode: () => controller.toggleClearMode(),
  //     );

  // Widget _buildUILayer() => Column(
  //       mainAxisSize: MainAxisSize.min,
  //       children: [
  //         Row(
  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //           crossAxisAlignment: CrossAxisAlignment.end,
  //           children: [
  //             if (!controller.clearMode.value)
  //               Expanded(
  //                   child: ShortVPDescArea(
  //                 controller.video.base,
  //                 onTapBuy: controller.onTapGoldBuy,
  //               )),
  //             30.horizontalSpace,
  //             _buildOperations(),
  //           ],
  //         ).marginOnly(left: 14.w, right: 2.w),
  //       ],
  //     );

  Widget _buildUILayer() => Obx(
        () => ShortVPDescArea(
          controller.video.detail ?? CommunityModel.fromJson({}),
          onTapBuy: controller.onTapGoldBuy,
          onTapClearMode: controller.toggleClearMode,
          clearMode: controller.clearMode.value,
        ).baseMarginHorizontal,
      );

  Widget _buildBody(BuildContext context) {
    return Column(children: [
      Expanded(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 播放器
            Positioned.fill(
              child: Center(child: _buildPlayer(context))
                  .onTap(controller.playerController.playOrPause),
            ),

            // 全屏按钮
            Positioned.fill(child: Center(child: _buildFullscreen())),

            Align(
              alignment: Alignment.bottomCenter,
              child: _buildUILayer().marginBottom(uiLayerBottomMargin),
            ),
          ],
        ),
      ),
      Container(
        color: COLOR.white,
        child: SafeArea(
          top: false,
          child: CommunityOperationCell(controller.video.detail!),
        ),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
      (_) => _buildBody(context),
      onLoading: const AvPlayerLoading(),
      onError: (_) => BaseErrorWidget(
        onTap: () {
          controller.waitLoadingDetail(forceRetry: true);
        },
      ),
    );
  }
}

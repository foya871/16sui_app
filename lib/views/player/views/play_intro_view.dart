import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad_banner/insert_ad.dart';
import 'package:years_old_16/components/notice_marquee_view.dart';
import 'package:years_old_16/components/short_widget/video_base_cell.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/play/video_detail_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/player/controllers/video_play_controller.dart';

import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../model/tag/tags_model.dart';
import 'video_progress_download_button.dart';

class PlayIntroView extends StatelessWidget {
  final VideoPlayController vc;

  const PlayIntroView({super.key, required this.vc});

  ///横向按钮
  Widget _buildHorizonButton({
    required String icon,
    required String title,
    Widget? topRightItem,
    VoidCallback? onTap,
  }) {
    return Container(
      height: 33.w,
      width: 70.w,
      alignment: Alignment.centerLeft,
      child: Stack(
        children: [
          Positioned.fill(
            child: Row(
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
            ),
          ),
          if (topRightItem != null)
            Positioned(right: 0, top: 0, child: topRightItem)
        ],
      ),
    ).onTap(() => onTap?.call());
  }

  Widget _buildCenterBtns() {
    return Row(
      children: [
        _buildHorizonButton(icon: AppImagePath.player_playnum, title: _playnum),
        const Expanded(child: SizedBox(width: double.infinity)),
        _buildHorizonButton(
            icon: AppImagePath.player_share,
            title: '分享',
            topRightItem:
                Image.asset(AppImagePath.player_zq, width: 24.w, height: 14.w),
            onTap: () => Get.toShare()),
        5.horizontalSpace,
        VideoProgressDownloadButton(detail: vc.video.value, vc: vc),
      ],
    );
  }

  Widget _buildTitle() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_vip)
          Image.asset(AppImagePath.player_vip, width: 30.w, height: 18.w),
        Expanded(
          child: TextView(
            text: _title,
            fontSize: 15.w,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildGuessHeader() {
    return Row(
      children: [
        Container(
          width: 3.w,
          height: 15.w,
          decoration: BoxDecoration(
              color: const Color(0xff63d2ff),
              borderRadius: BorderRadius.circular(3.w)),
        ),
        5.horizontalSpace,
        TextView(
          text: '精彩推荐',
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextView(
                text: "换一批",
                color: const Color(0xff8e8e93),
                fontSize: 13.w,
              ),
              5.horizontalSpace,
              Image.asset(
                AppImagePath.player_refresh,
                width: 12.w,
                height: 12.w,
              )
            ],
          ).onTap(() {
            vc.fetchGuessLikeList(videoId: vc.video.value.videoId ?? 0);
          }),
        )
      ],
    );
  }

  VideoDetail get _video => vc.video.value;

  bool get _vip => _video.videoType == VideoTypeValueEnum.VIP;

  bool get _hasTags => _video.tags?.isNotEmpty == true;

  bool get _guessLike => vc.guessLikeItems.value.isNotEmpty;

  String get _title => _video.title ?? '';

  String get _playnum => Utils.numFmt(_video.watchNum ?? 0);

  Widget _buildGuessLikeList() {
    return HeightedGridView.sliver(
      scrollDirection: Axis.vertical,
      crossAxisCount: 2,
      rowMainAxisAlignment: MainAxisAlignment.start,
      itemCount: vc.guessLikeItems.length,
      columnSpacing: 7.w,
      itemBuilder: (ctx, i) => VideoBaseCell.small(
        video: vc.guessLikeItems[i],
        onTap: () =>
            vc.fetchVideoDetailByVideoId(vc.guessLikeItems[i].videoId ?? 0),
      ),
      rowSepratorBuilder: (ctx, i) => 10.verticalSpace,
    );
  }

  void jump2Tag(String e) {
    if (_video.mark == 2) {
      Get.toComicTagList(e);
    } else {
      Get.toTagVideos(TagsModel.fromJson({'tagsTitle': e}));
    }
  }

  Widget _buildTagItem({required String e, required int index}) {
    final txtColor = index % 3 == 0
        ? const Color(0xff63d2ff)
        : index % 3 == 1
            ? const Color(0xffff9f63)
            : const Color(0xffff7497);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      height: 27.w,
      decoration: BoxDecoration(
          color: txtColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(5.w)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [TextView(text: '#$e', fontSize: 13.w, color: txtColor)],
      ),
    ).onTap(() => jump2Tag(e));
  }

  Widget _buildTags() {
    return Wrap(
      spacing: 5.w,
      runSpacing: 5.w,
      alignment: WrapAlignment.start,
      children: _video.tags!
          .mapIndexed((index, e) => _buildTagItem(e: e, index: index))
          .toList(),
    );
  }

  bool get _hasSerialVieos => _video.serialVideos?.isNotEmpty == true;

  Widget _buildSeralHeader() {
    final len = _video.serialVideos!.length ?? 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextView(
            text: "选集",
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
            color: Colors.black),
        10.horizontalSpace,
        TextView(
            text: "${_video.isEnd == true ? '' : '未'} 完结 · 共$len集",
            color: const Color(0xff8e8e93)),
        5.horizontalSpace,
        Image.asset(AppImagePath.player_arrow, width: 12.w, height: 12.w),
      ],
    );
  }

  Widget _buildVideoType(VideoBaseModel e) {
    final img = e.videoType == VideoTypeValueEnum.Commmon
        ? AppImagePath.player_free_lite
        : e.videoType == VideoTypeValueEnum.Pay
            ? AppImagePath.player_jinbi_lite
            : AppImagePath.player_vip_lite;
    return Positioned(
      right: 0,
      top: 0,
      child: Image.asset(img, width: 18.w, height: 11.w),
    );
  }

  Widget _buildSerialVideos() {
    final gap = 8.w;
    final itemW = (Get.width - 28.w - 56.w) / 8.0;
    return Wrap(
      runSpacing: gap,
      spacing: gap,
      children: _video.serialVideos!.mapIndexed((index, e) {
        final isme = e.videoId == _video.videoId;
        final txtColor = isme ? Colors.white : const Color(0xff8e8e93);
        final bgColor =
            isme ? COLOR.themeSelectedColor : const Color(0xfff3f5f8);
        return SizedBox(
          width: itemW,
          height: 38.w,
          child: Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Container(
                alignment: Alignment.center,
                width: itemW,
                height: 32.w,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(3.w),
                ),
                child: TextView(
                    text: '${index + 1}', color: txtColor, fontSize: 14.w),
              ),
              _buildVideoType(e),
            ],
          ),
        ).onTap(() {
          if (isme) return;
          vc.fetchVideoDetailByVideoId(e.videoId ?? 0);
        });
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              10.verticalSpace.sliverBox,
              _buildTitle().sliverBox,
              if (_hasTags) 5.verticalSpace.sliverBox,
              if (_hasTags) _buildTags().sliverBox,
              5.verticalSpace.sliverBox,
              _buildCenterBtns().sliverBox,
              if (_hasSerialVieos) _buildSeralHeader().sliverBox,
              if (_hasSerialVieos) 10.verticalSpace.sliverBox,
              if (_hasSerialVieos) _buildSerialVideos().sliverBox,
              if (_hasSerialVieos) 5.verticalSpace.sliverBox,
              NoticeMarqueeView(isOtherAnn: false).sliverBox,
              10.verticalSpace.sliverBox,
              InsertAd(adress: AdApiType.INSERT_IMAGE, height: 100.w).sliverBox,
              if (_guessLike) _buildGuessHeader().marginTop(10.w).sliverBox,
              if (_guessLike) 5.verticalSpace.sliverBox,
              if (_guessLike) _buildGuessLikeList(),
            ],
          ),
        ),
        10.verticalSpace,
      ],
    ).marginSymmetric(horizontal: 10.w);
  }
}

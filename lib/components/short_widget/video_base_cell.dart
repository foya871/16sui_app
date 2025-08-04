import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad/ad_info_model.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/keyword_color/keyword_color.dart';
import 'package:years_old_16/components/safe_state.dart';
import 'package:years_old_16/components/short_widget/video_duration_cell.dart';
import 'package:years_old_16/components/short_widget/video_play_count_cell.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../model/axis_cover.dart';
import '../../model/video_base_model.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/extension.dart';
import '../image_view.dart';
import '../text_view.dart';
import 'video_official_recommend_cell.dart';
import 'video_rank_cell.dart';

class VideoBaseCell extends StatelessWidget {
  static final smallWidth = 174.w;
  static final smallImageHeight = 98.w;
  static final smallVerticalWidth = 119.w;
  static final smallVerticalImageHeight = 162.w;
  static final bigVerticalWidth = 163.w;
  static final bigVerticalImageHeight = 210.w;
  static const bigWidth = double.infinity;
  static final bigImageHeight = 190.w;

  static final titleHeight = 40.w;

  final VideoBaseModel _video;
  final bool _isBig;
  final double? titleFontSize;
  final int titleMaxLines;
  final BorderRadius? borderRadius;
  final double imageHeight;
  final double? width;
  final bool showTopLeftBanner; // 是否显示左上
  final bool showTopRightBanner; // 是否显示右上
  final CoverImgAxis coverAxis;
  final double shadowRowHeight; // 次数和时长的高度
  final VoidCallback? onTap;
  final bool showShare; // title行的分享按钮
  final String? keyWord;

  // rank
  final int? rank;

  static double smallAsp({double? baseHorizonW}) {
    baseHorizonW ??= 14.w;
    final w = ((Get.width - 2 * baseHorizonW) - 10.w) / 2.0;
    final h = smallImageHeight + 8.w + titleHeight;
    return w / h;
  }

  // static double bigAsp({double? baseHorizonW}) {
  //   baseHorizonW ??= 14.w;
  //   final w = (Get.width - 2 * baseHorizonW);
  //   final bigtH = 40.w;
  //   final h = bigImageHeight + 8.w + bigtH + 5.w + 25.w;
  //   return w / h;
  // }

  //横版 一行两个，图片高度104，宽度182
  VideoBaseCell.small({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showTopRightBanner = true,
    this.rank,
    this.onTap,
    this.keyWord = '',
  })  : _video = video,
        _isBig = false,
        titleFontSize = 14.w,
        titleMaxLines = 2,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = smallImageHeight,
        width = smallWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 20.w,
        showShare = false;

  //竖版(小) 一行三个，图片高度162， 宽度119
  VideoBaseCell.smallVertical({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showTopRightBanner = true,
    this.rank,
    this.onTap,
    this.keyWord,
  })  : _video = video,
        _isBig = true,
        titleFontSize = 14.w,
        borderRadius = Styles.borderRaidus.m,
        titleMaxLines = 2,
        imageHeight = smallVerticalImageHeight,
        width = smallVerticalWidth,
        coverAxis = CoverImgAxis.vertical,
        shadowRowHeight = 20.w,
        showShare = false;

  //竖版(大) 一行两个，图片高度248，宽度182
  VideoBaseCell.bigVertical({
    super.key,
    required VideoBaseModel video,
    this.showTopLeftBanner = true,
    this.showTopRightBanner = true,
    this.rank,
    this.onTap,
    this.keyWord = '',
  })  : _video = video,
        _isBig = false,
        titleFontSize = 14.w,
        borderRadius = Styles.borderRaidus.m,
        titleMaxLines = 2,
        imageHeight = bigVerticalImageHeight,
        width = bigVerticalWidth,
        coverAxis = CoverImgAxis.vertical,
        shadowRowHeight = 20.w,
        showShare = false;

  // 图片高度180 圆角，不显示操作行
  VideoBaseCell.big(
      {super.key,
      required VideoBaseModel video,
      this.showTopLeftBanner = true,
      this.showTopRightBanner = true,
      this.rank,
      this.onTap,
      this.showShare = false,
      this.keyWord = ''})
      : _video = video,
        _isBig = true,
        titleFontSize = 14.w,
        titleMaxLines = 2,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = bigImageHeight,
        width = bigWidth,
        coverAxis = CoverImgAxis.horizontal,
        shadowRowHeight = 26.w;

  // Widget _buildVideoType() => VideoTypeBanner(
  //       videoType: _video.videoType!,
  //       price: _video.price,
  //     );

  Widget _buildTopLeft() {
    if (rank != null) {
      return VideoRankCell(rank!);
    }
    return const SizedBox.shrink();
  }

  Widget _buildTopRight() {
    if (_video.officialRecommend == true) {
      return const VideoOfficialRecommendCell();
    }
    return const SizedBox.shrink();
  }

  // Widget _buildPlayCount() =>
  //     VideoPlayCountCell(playCount: _video.watchNum ?? 0);

  Widget _buildPlayCount() {
    return SizedBox(
      height: 15.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImageView(
                src: AppImagePath.comics_video_play,
                width: 13.w,
                height: 13.w,
              ),
              SizedBox(width: 5.w),
              TextView(
                text: Utils.numFmt(_video.watchNum ?? 0),
                color: COLOR.white,
                fontSize: 11.w,
              )
            ],
          ),
          // TextView(
          //   text: Utils.secondsToTime(_video.playTime),
          //   color: COLOR.white,
          //   fontSize: 11.w,
          // )
        ],
      ),
    );
  }

  Widget _buildDuration() => VideoDurationCell(playTime: _video.playTime);

  AdInfoModel? get _ad => _video.ad;
  Widget _buildCover() => ImageView(
        src: _video.isVideAdMark
            ? _ad?.adImage ?? ''
            : _video.coverByAxis(coverAxis),
        width: double.infinity,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius,
        axis: coverAxis,
      );

  Widget _buildShare() => Container(
        decoration: BoxDecoration(
          borderRadius: Styles.borderRadius.all(4.w),
          color: COLOR.color_393939,
        ),
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.w),
        child: Row(
          children: [
            Image.asset(
              AppImagePath.shi_pin_green_share,
              width: 13.w,
              height: 10.w,
            ),
            3.horizontalSpace,
            Text('无限看', style: TextStyle(fontSize: 10.w)),
          ],
        ),
      ).onTap(() => Get.toShare());

  Widget _buildTitle() {
    final hasKey = keyWord?.isNotEmpty == true;
    final txt =
        _video.isVideAdMark ? _video.ad?.adName ?? '' : _video.title ?? '';
    if (hasKey) {
      return SizedBox(
        width: width,
        child: KeywordColor(
          title: _video.title ?? '',
          keyWord: keyWord,
          style: TextStyle(
            fontSize: Styles.fontSize.s,
            color: COLOR.color_18191c,
          ),
          kstyle: TextStyle(
            color: COLOR.themeSelectedColor,
            fontSize: Styles.fontSize.s,
          ),
        ),
      );
    }
    Widget title = const SizedBox.shrink();
    if (_isBig) {
      title = SizedBox(
        width: width,
        child: Text(
          txt,
          maxLines: 2,
          style: TextStyle(
            fontSize: titleFontSize,
            overflow: TextOverflow.ellipsis,
            color: COLOR.color_18191c,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    } else {
      title = SizedBox(
        width: width,
        height: titleHeight,
        child: Text(
          txt,
          maxLines: 2,
          style: TextStyle(
            fontSize: titleFontSize,
            overflow: TextOverflow.ellipsis,
            color: COLOR.color_18191c,
          ),
        ),
      );
    }

    return Row(
      children: [
        Expanded(child: title),
        if (showShare) ...[
          10.horizontalSpace,
          _buildShare(),
        ]
      ],
    );
  }

  Widget _buildShadowRow() {
    return Container(
      height: shadowRowHeight,
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          image: Styles.gradient.gradientImage,
          borderRadius: Styles.borderRadius.mBottomLR),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildPlayCount(),
            _buildDuration(),
          ],
        ),
      ),
    );
  }

  Widget _buildForgeroundLayer() {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 左上
            showTopLeftBanner ? _buildTopLeft() : const SizedBox.shrink(),
            // 右上
            showTopRightBanner ? _buildTopRight() : const SizedBox.shrink(),
          ],
        ),
        _buildShadowRow(),
      ],
    );
  }

  Widget _buildBottom() {
    return SizedBox(
      height: 25.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ImageView(
                src: AppImagePath.home_ic_grey_time,
                width: 12.r,
              ),
              SizedBox(
                width: 3.w,
              ),
              Text(
                Utils.formatTime(_video.createdAt ?? ''),
                style: TextStyle(fontSize: 12.sp, color: COLOR.color_8e8e93),
              ),
            ],
          ),
          Row(
            children: [
              ImageView(
                src: AppImagePath.home_ic_grey_comment,
                width: 12.r,
              ),
              SizedBox(
                width: 3.w,
              ),
              Text(
                '${_video.commentNum ?? 0}',
                style: TextStyle(fontSize: 12.sp, color: COLOR.color_8e8e93),
              ),
            ],
          ),
          Row(
            children: [
              ImageView(
                src: AppImagePath.home_ic_grey_play,
                width: 12.r,
              ),
              SizedBox(
                width: 3.w,
              ),
              Text(
                Utils.numFmt(_video.watchNum ?? 0),
                style: TextStyle(fontSize: 12.sp, color: COLOR.color_8e8e93),
              ),
            ],
          ),
        ],
      ),
    );
  }

//视频类型：0-普通视频 1-VIP视频 2-付费视频
  Widget _buildRightTopIcon() {
    final type = _video.videoType;
    Widget img = const SizedBox.shrink();
    var price = _video.priceText ?? 0;
    if (type == VideoTypeValueEnum.VIP) {
      img = Image.asset(AppImagePath.shi_pin_vip, width: 23.w, height: 14.w);
    } else if (type == VideoTypeValueEnum.Commmon) {
      img = Image.asset(AppImagePath.shi_pin_xm, width: 23.w, height: 14.w);
    } else if (type == VideoTypeValueEnum.Pay && (_video.price ?? 0) > 0) {
      img = Container(
        height: 14.w,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.7),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(5.w),
            bottomLeft: Radius.circular(5.w),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        alignment: Alignment.center,
        child: TextView(
          text: '$price金币',
          color: const Color(0xfffffe763),
          fontSize: 10.w,
        ),
      );
    }
    return img;
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    stack.add(Positioned.fill(child: _buildForgeroundLayer()));
    stack.add(Positioned(top: 0, right: 0, child: _buildRightTopIcon()));
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(children: stack),
          8.verticalSpaceFromWidth,
          _buildTitle(),
          if (_isBig && !_video.isVideAdMark) _buildBottom(),
          // 6.verticalSpaceFromWidth,
          // _BottomRow(_video),
        ],
      ),
    ).onOpaqueTap(onTap ??
        () {
          if (_video.isVideAdMark) {
            ///
            final ad = _video.ad;
            if (ad != null) kAdjump(ad);
            return;
          }
          Get.toPlayVideo(videoId: _video.videoId!);
        });
  }
}

class _BottomRow extends StatefulWidget {
  final VideoBaseModel video;

  const _BottomRow(this.video);

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<_BottomRow> {
  VideoBaseModel get video => widget.video;

  Future<void> _onTapLike() async {
    final ok = await Api.toggleVideoLike(video.videoId ?? 0, like: video.like);
    if (!ok) return;
    setState(() {
      video.onToggleLikeSuccess();
    });
  }

  Widget _buildDate() => Text(
        Utils.dateAgo(video.reviewDate ?? ''),
        style: TextStyle(
          color: COLOR.color_A6ABB1,
          fontSize: 10.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildLike() => Row(
        children: [
          EasyButton.child(
            Image.asset(
              video.like == true
                  ? AppImagePath.shi_pin_like_y
                  : AppImagePath.shi_pin_like,
            ),
            width: 11.w,
            height: 11.w,
            onTap: _onTapLike,
            loadingSize: 5.w,
          ),
          3.horizontalSpace,
          Text(
            Utils.numFmt(video.fakeLikes ?? 0),
            style: TextStyle(
              fontSize: 10.w,
              color: COLOR.color_A6ABB1,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildDate(),
          // _buildLike(),
        ],
      );
}

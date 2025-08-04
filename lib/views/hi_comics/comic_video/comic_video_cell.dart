import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/play/video_info_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class ComicVideoCell extends StatelessWidget {
  const ComicVideoCell({super.key, required this.model});
  final VideoInfoModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ImageView(
              src: model.coverImg ?? '',
              height: 98.w,
              width: 174.w,
              borderRadius: BorderRadius.circular(5.w),
              fit: BoxFit.cover,
            ),
            Positioned(
              top: 0,
              right: 0,
              child: _buildVideoType(),
            ),
            Positioned(
              top: 0,
              left: 0,
              child: _buildEnd(),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ImageView(
                src: AppImagePath.comics_video_shadow,
                width: 174.w,
                height: 38.w,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(5.w),
                  bottomRight: Radius.circular(5.w),
                ),
              ),
            ),
            Positioned(
              bottom: 5.5.w,
              left: 5.w,
              right: 5.w,
              child: _buildPlayCount(),
            ),
          ],
        ).onOpaqueTap(() => Get.toPlayVideo(videoId: model.videoId ?? 0)),
        SizedBox(height: 5.w),
        TextView(
          text: model.title ?? '',
          color: COLOR.black,
          fontSize: 12.w,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        SizedBox(
          height: 20.w,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: model.tags?.take(3).length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              String item = model.tags![index];
              return Container(
                height: 20.w,
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: BoxDecoration(
                    color: getTagTextBackColor(index),
                    borderRadius: BorderRadius.circular(5.w)),
                constraints: BoxConstraints(minWidth: 30.w),
                child: TextView(
                  text: item,
                  fontSize: 12.w,
                  color: getTagTextColor(index),
                ),
              ).onOpaqueTap(() => Get.toComicTagList(item));
            },
            separatorBuilder: (BuildContext context, int index) {
              return 5.horizontalSpace;
            },
          ),
        )
      ],
    );
  }

  Widget _buildVideoType() {
    if (model.videoType == 0) {
      return ImageView(
        src: AppImagePath.comics_video_free,
        width: 25.w,
        height: 14.w,
      );
    } else if (model.videoType == 1) {
      return ImageView(
        src: AppImagePath.comics_video_vip,
        width: 23.w,
        height: 14.w,
      );
    }
    return Container(
      height: 14.w,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(5.w),
          bottomLeft: Radius.circular(5.w),
        ),
      ),
      child: TextView(
        text: '${model.price}金币',
        color: COLOR.color_ffe763,
        fontSize: 10.w,
      ),
    );
  }

  Widget _buildEnd() {
    if (model.videoSerial == true) {
      return Container(
        height: 20.w,
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.7),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(5.w),
            bottomRight: Radius.circular(5.w),
          ),
        ),
        child: TextView(
          text: model.isEnd == true ? '完结' : '连载中',
          color: COLOR.white,
          fontSize: 12.w,
          fontWeight: FontWeight.w600,
        ),
      );
    }
    return const SizedBox.shrink();
  }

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
                text: Utils.numFmt(model.watchNum ?? 0),
                color: COLOR.white,
                fontSize: 11.w,
              )
            ],
          ),
          TextView(
            text: Utils.secondsToTime(model.playTime),
            color: COLOR.white,
            fontSize: 11.w,
          )
        ],
      ),
    );
  }

  Color getTagTextBackColor(int index) {
    return getTagTextColor(index).withValues(alpha: 0.1);
  }

  Color getTagTextColor(int index) {
    switch (index) {
      case 0:
        return COLOR.color_63d2ff;
      case 1:
        return COLOR.color_FF9f63;
      case 2:
        return COLOR.color_FF7497;
    }
    return COLOR.color_63d2ff;
  }
}

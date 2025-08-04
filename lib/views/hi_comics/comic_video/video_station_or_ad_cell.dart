/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/video_station_or_ad_cell.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 22:36:44
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comic_video_station_model.dart';
import 'package:years_old_16/model/play/video_info_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/hi_comics/comic_video/comic_video_cell.dart';

import '../../../components/text_view.dart';

class ComicVideoStationCell extends StatelessWidget {
  final ComicVideoStationModel station;
  const ComicVideoStationCell({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 12.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStationTitle(),
          if (station.type == StationTypeEnum.h2WithHead)
            _buildGrid(station.type),
          if (station.type == StationTypeEnum.h2) _buildOneAndFour(),
        ],
      ),
    );
  }

  _buildStationTitle() {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.comics_comic_icon_channel_left,
          height: 18.w,
          width: 18.w,
        ),
        3.horizontalSpace,
        Expanded(
          child: TextView(
            text: station.stationName ?? "",
            fontWeight: FontWeight.w600,
            fontSize: 15.w,
            color: COLOR.black,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        ImageView(
          src: AppImagePath.comics_comic_icon_arrow_right,
          width: 10.w,
          height: 10.w,
        )
      ],
    ).marginBottom(8).onOpaqueTap(() {
      Get.toNamed(Routes.stationDetailMore, arguments: {'station': station});
      // Get.toStationDetail(station);
    });
  }

  ///一大四小
  _buildOneAndFour() {
    if (station.videoList.isEmpty) return const SizedBox.shrink();
    var first = station.videoList.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ImageView(
              src: first.coverImg ?? '',
              width: 355.w,
              height: 200.w,
              borderRadius: BorderRadius.circular(4.w),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: _buildVideoType(first),
            ),
            if (first.isEnd == false)
              Positioned(
                top: 0,
                left: 0,
                child: _buildEnd(first),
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
              child: _buildPlayCount(first),
            ),
          ],
        ).onOpaqueTap(() => Get.toPlayVideo(videoId: first.videoId ?? 0)),
        SizedBox(height: 5.w),
        TextView(
          text: first.title ?? '',
          color: COLOR.black,
          fontSize: 13.w,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        // const Spacer(),
        SizedBox(
          height: 20.w,
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: first.tags?.take(3).length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              String item = first.tags![index];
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
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return 5.horizontalSpace;
            },
          ),
        ),
        if (station.videoList.length > 1) _buildGrid(station.type)
      ],
    );
  }

  _buildGrid(int type) {
    if (type == StationTypeEnum.h2) {
      station.videoList.removeAt(0);
    }
    return GridView.builder(
      itemCount: station.videoList.length,
      shrinkWrap: true,
      padding: EdgeInsets.only(top: 8.w),
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 列数
        childAspectRatio: 174 / 145, // 宽高比
        mainAxisSpacing: 10.w, // 主轴间距
        crossAxisSpacing: 7.w, // 交叉轴间距
      ),
      itemBuilder: (context, index) =>
          ComicVideoCell(model: station.videoList[index]),
    );
  }

  Widget _buildVideoType(VideoInfoModel model) {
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

  Widget _buildEnd(VideoInfoModel model) {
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

  Widget _buildPlayCount(VideoInfoModel model) {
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

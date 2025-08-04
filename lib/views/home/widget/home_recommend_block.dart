import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/play/video_info_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/home/widget/home_horizontal_cell.dart';

class HomeRecommendBlock extends StatelessWidget {
  final List<VideoInfoModel> videos;

  const HomeRecommendBlock({super.key, required this.videos});

  Widget _buildTitleRow() => Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: COLOR.color_63d2ff,
                    borderRadius: BorderRadius.circular(5.w),
                  ),
                  height: 15.w,
                  width: 3.w,
                ),
                SizedBox(
                  width: 5.w,
                ),
                Text(
                  "为你推荐",
                  style: TextStyle(fontSize: 15.w, color: COLOR.black),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  "更多",
                  style: TextStyle(fontSize: 12.sp, color: COLOR.color_9f9f9f),
                ),
                SizedBox(
                  width: 2.w,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: COLOR.color_9f9f9f,
                  size: 11.r,
                ),
              ],
            ).onTap(() => Get.toNamed(Routes.homeRecommend)),
          ],
        ),
      );

  Widget _buildVideos() => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            spacing: 15.w,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: videos
                .map((v) => HomeHorizontalCell(
                      model: v,
                      width: 150.w,
                    ))
                .toList(),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => videos.isNotEmpty
      ? Column(
          children: [
            _buildTitleRow(),
            _buildVideos(),
          ],
        ).marginVertical(10.w)
      : const SizedBox.shrink();
}

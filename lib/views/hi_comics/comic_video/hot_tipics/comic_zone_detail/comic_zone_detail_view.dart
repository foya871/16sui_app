import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/comic_video/hot_tipics/comic_zone_detail/zone_video_list.dart';

import '../../../../../utils/color.dart';
import '../../../../../utils/utils.dart';
import 'comic_zone_detail_controller.dart';

class ComicZoneDetailPage extends StatelessWidget {
  ComicZoneDetailPage({super.key});

  final ComicZoneDetailController controller =
      Get.put(ComicZoneDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: COLOR.black,
          ),
          onPressed: () => Get.back(),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true,
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(
          children: [
            ImageView(
              src: controller.model.coverImg ?? '',
              width: 375.w,
              height: 211.w,
            ),
            ImageView(
              src: AppImagePath.comics_video_zone_detail_shadow,
              width: 375.w,
              height: 211.w,
            ),
            Positioned(
              left: 10.w,
              right: 10.w,
              bottom: 11.w,
              child: TextView(
                text:
                    '${controller.model.videoNum ?? 0}个作品 · ${Utils.numFmt(controller.model.watchNum ?? 0)}人气',
                fontSize: 13.w,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            Positioned(
              left: 10.w,
              right: 10.w,
              bottom: 35.w,
              child: TextView(
                text: controller.model.zoneTitle ?? '',
                fontSize: 18.w,
                color: Colors.white,
                fontWeight: FontWeight.w600,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
        SizedBox(height: 10.w),
        _buildTabBar(),
        SizedBox(height: 10.w),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              ZoneVideoListPage(zoneId: controller.model.zoneId, sortType: 5)
                  .keepAlive,
              ZoneVideoListPage(zoneId: controller.model.zoneId, sortType: 1)
                  .keepAlive,
              ZoneVideoListPage(zoneId: controller.model.zoneId, sortType: 2)
                  .keepAlive,
              ZoneVideoListPage(zoneId: controller.model.zoneId, sortType: 3)
                  .keepAlive,
              ZoneVideoListPage(zoneId: controller.model.zoneId, sortType: 4)
                  .keepAlive,
            ],
          ),
        )
      ]),
    );
  }

  Widget _buildTabBar() {
    return Obx(() {
      return TabBar(
        controller: controller.tabController,
        padding: EdgeInsets.only(left: 10.w),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        splashFactory: NoSplash.splashFactory,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: controller.menuList.mapIndexed((index, e) {
          bool isSelected = index == controller.currentIndex.value;
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 7.w),
            height: 23.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected ? COLOR.white : COLOR.color_f3f5f8,
              borderRadius: BorderRadius.circular(11.5.w),
              border: Border.all(
                color: isSelected ? COLOR.color_63d2ff : COLOR.transparent,
              ),
            ),
            child: TextView(
              text: e,
              color: isSelected ? COLOR.black : COLOR.color_8e8e93,
              fontSize: 13.w,
            ),
          );
        }).toList(),
        indicator: const BoxDecoration(),
        labelPadding: EdgeInsets.only(right: 10.w),
        dividerHeight: 0,
      );
    });
  }
}

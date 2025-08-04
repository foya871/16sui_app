import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/app_bg_view.dart';
import '../../../../utils/color.dart';
import 'comic_conten_type/comic_conten_type_view.dart';
import 'comic_video_type_controller.dart';

class ComicVideoTypePage extends StatelessWidget {
  ComicVideoTypePage({super.key});

  final ComicVideoTypeController controller =
      Get.put(ComicVideoTypeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: Text(controller.type)),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                ComicContenTypePage(
                  videoType: controller.videoType,
                  sortType: 5,
                ).keepAlive,
                ComicContenTypePage(
                  videoType: controller.videoType,
                  sortType: 1,
                ).keepAlive,
                ComicContenTypePage(
                  videoType: controller.videoType,
                  sortType: 2,
                ).keepAlive,
                ComicContenTypePage(
                  videoType: controller.videoType,
                  sortType: 3,
                ).keepAlive,
                ComicContenTypePage(
                  videoType: controller.videoType,
                  sortType: 4,
                ).keepAlive,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        children: [
          Expanded(
              child: TabBar(
            controller: controller.tabController,
            padding: EdgeInsets.only(left: 5.w),
            splashFactory: NoSplash.splashFactory,
            tabs: controller.videoTabs.asMap().entries.map((v) {
              return Obx(() {
                var selected = controller.videoTabIndex.value == v.key;
                return AppBgView(
                  text: v.value,
                  textSize: 14.w,
                  textColor: selected ? COLOR.white : COLOR.color_8e8e93,
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.5.w),
                  backgroundColor:
                      selected ? COLOR.color_63d2ff : COLOR.color_f3f5f8,
                  borderRadius: BorderRadius.circular(13.w),
                );
              });
            }).toList(),
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicator: const BoxDecoration(),
            labelPadding: EdgeInsets.symmetric(horizontal: 5.w),
            dividerHeight: 0,
            onTap: (index) {
              controller.videoTabIndex.value = index;
            },
          )),
        ],
      ),
    );
  }
}

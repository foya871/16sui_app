import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/color.dart';


import '../classify_comic/classify_comic_view.dart';
import '../classify_novel/classify_novel_view.dart';
import 'classify_main_controller.dart';

class ClassifyMainPage extends GetView<ClassifyMainController> {
  const ClassifyMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(),
        body: TabBarView(controller: controller.tabController, children: [
          const ClassifyComicPage().keepAlive,
          const ClassifyNovelPage().keepAlive,
        ]));
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),
      title: _buildTabBar(),
      actions: [
        ImageView(src: AppImagePath.comics_comic_icon_search,height: 23.w,).onOpaqueTap(controller.toSearch),
        10.horizontalSpace,
      ],
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      tabs: controller.tabs
          .map((v) => Tab(
        text: v,
      ))
          .toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.center,
      // labelPadding: EdgeInsets.zero,
      labelStyle: TextStyle(
          fontSize: 18.w,
          fontWeight: FontWeight.w600,
          color: COLOR.color_63d2ff),
      unselectedLabelStyle: TextStyle(
          fontSize: 18.w, fontWeight: FontWeight.w600, color: COLOR.black),
      indicator: EasyFixedIndicator(
          color: COLOR.color_63d2ff, width: 10.w, height: 3.w),
      dividerHeight: 0,
    );
  }
}

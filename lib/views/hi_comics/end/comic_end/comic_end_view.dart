import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/end/novel_end_tab/novel_end_tab_view.dart';

import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/color.dart';
import '../comic_end_tab/comic_end_tab_view.dart';
import 'comic_end_controller.dart';

class ComicEndPage extends GetView<ComicEndController> {
  const ComicEndPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(),
        body: TabBarView(controller: controller.tabController, children: [
          const ComicEndTabPage(
          ).keepAlive,
          const NovelEndTabPage(
          ).keepAlive,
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

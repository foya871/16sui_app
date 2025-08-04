import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/notice_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/home/home_common/home_common_page.dart';
import 'package:years_old_16/views/home/home_rank/home_rank_page.dart';
import 'package:years_old_16/views/home/widget/home_circle_progress.dart';
import 'package:years_old_16/views/home/widget/home_vertical_swiper.dart';

import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'home_controller.dart';

class HomePage extends StatelessWidget {
  ///是否是禁区
  final bool? forbidden;

  const HomePage({super.key, this.forbidden});

  bool get _isForbidden => forbidden == true;

  HomePageController get controller => Get.find<HomePageController>(
        tag: _isForbidden
            ? HomePageController.forbiddenTag
            : HomePageController.homeTag,
      );

  Widget _buildTabBarView() {
    return Obx(() {
      if (controller.stations.isEmpty) return Container();
      return TabBarView(
          controller: controller.tabController,
          children: controller.stations.map((e) {
            if (e.classifyTitle == HomePageController.fixedRank) {
              //'榜单'
              return const HomeRankPage().keepAlive;
            } else {
              return HomeCommonPage(model: e).keepAlive;
            }
          }).toList());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 10,
        toolbarHeight: 30.h,
        title: _buildAppTabBar(),
      ),
      body: _buildTabBarView(),
    );
  }

  _buildAppTabBar() {
    var indicatorColor = COLOR.color_63d2ff;
    var selectedColor = COLOR.color_63d2ff;
    var unselectedColor = COLOR.black;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w400,
    );
    return Row(
      children: [
        Expanded(
          child: Obx(() => controller.stations.isEmpty
              ? const SizedBox.shrink()
              : TabBar(
                  isScrollable: true,
                  controller: controller.tabController,
                  dividerColor: Colors.transparent,
                  tabAlignment: TabAlignment.start,
                  indicatorColor: COLOR.color_63d2ff,
                  labelStyle: selectedStyle,
                  labelColor: COLOR.color_63d2ff,
                  indicatorPadding: EdgeInsets.only(bottom: 8.w),
                  unselectedLabelColor: COLOR.black,
                  indicator: EasyFixedIndicator(
                    color: indicatorColor,
                    width: 10.w,
                    height: 3.w,
                    borderRadius: BorderRadius.circular(2.w),
                  ),
                  unselectedLabelStyle: TextStyle(fontSize: 15.w),
                  tabs: controller.stations
                      .map((e) => Tab(
                            text: e.classifyTitle,
                          ))
                      .toList(),
                )),
        ),
        if (!_isForbidden) 15.horizontalSpace,
        if (!_isForbidden)
          ImageView(
            src: AppImagePath.home_ic_black_menu,
            width: 20.r,
          ).onOpaqueTap(() => Get.toNamed(Routes.customCategory)),
        if (!_isForbidden) 15.horizontalSpace,
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/community_child_page.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';
import 'package:years_old_16/views/live/live_page.dart';

import 'community_attention_page.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  _buildTabBar() {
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

    return Row(children: <Widget>[
      Expanded(child: Obx((){
        return controller.tabs.isNotEmpty
            ? SizedBox(
          height: 30.w,
          child: Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(left: 10.w),
            child: TabBar(
              controller: controller.tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelStyle: selectedStyle,
              unselectedLabelStyle: unselectedStyle,
              indicatorColor: indicatorColor,
              dividerHeight: 0,
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.only(right: 20.w),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              indicator: EasyFixedIndicator(
                color: indicatorColor,
                width: 10.w,
                height: 3.w,
                borderRadius: BorderRadius.circular(2.w),
              ),
              tabs: controller.tabs.map((e) {
                return Tab(text: e.name);
              }).toList(),
            ),
          ),
        )
            : const SizedBox.shrink();
      })),
      Row(
        children: <Widget>[
          Image.asset(
              AppImagePath.community_ranking,
              width: 15.w,
              height: 15.w
          ).marginOnly(right: 5.w),
          Text(
            '打赏榜',
            style: TextStyle(
              color: COLOR.black,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],).marginOnly(right: 10.w).onOpaqueTap((){
          Get.toRewardPage();
      }),
    ],);
  }

  _buildTabBarView() {
    return Obx(() {
      return controller.tabs.isNotEmpty
          ? TabBarView(
              controller: controller.tabController,
              children: controller.tabs.map((e) {
                return e.name == '直播'
                    ? const LivePage()
                    : e.name == '关注'
                    ? CommunityAttentionPage()
                    : CommunityChildPage(
                        classify: e.name ?? '',
                      );
              }).toList(),
            )
          : const SizedBox.shrink();
    });
  }

  @override
  Widget build(BuildContext context) {
    controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Column(
        children: <Widget>[
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
      floatingActionButton: Image.asset(
        AppImagePath.community_release,
        width: 49.w,
        height: 49.w,
      ).onOpaqueTap(() {
        Get.toNamed(Routes.communityRelease);
      }).marginBottom(30.w),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

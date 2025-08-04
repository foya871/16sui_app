import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/community/reward/reward_ranking_list_page.dart';
import 'package:years_old_16/views/community/reward/reward_ranking_page_controller.dart';

class RewardRankingPage extends GetView<RewardRankingPageController>{
  const RewardRankingPage({super.key});

  AppBar _buildAppBar() => AppBar(
    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: COLOR.black,
      ),
      onPressed: () => Get.back(),
    ),
    shadowColor: const Color.fromRGBO(0, 0, 0, 0),
    iconTheme: const IconThemeData(color: COLOR.black),
    backgroundColor: COLOR.transparent,
    title: Text(
      '打赏榜',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: COLOR.black,
        fontSize: 18.w,
      ),
    ),
    centerTitle: true,
  );

  _buildTabBar() {
    final List<String> tags = ['日榜', '周榜', '月榜'];

    var selectedColor = COLOR.black;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 13.w,
      fontWeight: FontWeight.w400,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 13.w,
      fontWeight: FontWeight.w400,
    );

    return Obx(() {
      return SizedBox(
        height: 25.w,
        child: Center(
          child: Container(
            width: 180.w,
            height: 25.w,
            decoration: BoxDecoration(
              color: COLOR.color_f3f5f8,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: TabBar(
              controller: controller.tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelStyle: selectedStyle,
              unselectedLabelStyle: unselectedStyle,
              dividerHeight: 0,
              padding: EdgeInsets.zero,
              labelPadding: EdgeInsets.only(right: 0.w),
              indicator: const BoxDecoration(),
              indicatorPadding: EdgeInsets.zero,
              overlayColor: WidgetStateProperty.all(COLOR.transparent),

              tabs: tags.asMap().entries.map((e) {
                final isSelected = e.key == controller.tabIndex.value;
                return Container(
                  width: 60.w,
                  height: 26.w,
                  decoration: BoxDecoration(
                    color: isSelected ? COLOR.color_d0f1ff : COLOR.transparent,
                    border: Border.all(
                      color: isSelected ? COLOR.color_63d2ff : COLOR.transparent,
                      width: 0.5.w,
                    ),
                    borderRadius: BorderRadius.circular(12.w),
                  ),
                  child: Center(
                    child: Tab(text: e.value),
                  ),
                ).marginOnly(top: 1.w);
              }).toList(),
            ),
          ),
        ),
      );
    });
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        const RewardRankingListPage(type: 1).marginOnly(top: 10.w),
        const RewardRankingListPage(type: 2).marginOnly(top: 10.w),
        const RewardRankingListPage(type: 3).marginOnly(top: 10.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: Flex(
        direction: Axis.vertical,
        children: <Widget>[
          _buildTabBar(),
          Expanded(
              child: _buildTabBarView()
          ),
        ],
      ),
    );
  }
}
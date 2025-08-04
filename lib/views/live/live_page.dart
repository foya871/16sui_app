import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'live_page_controller.dart';
import 'tab_child_view.dart';

class LivePage extends GetView<LivePageController> {
  const LivePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      // appBar: AppBar(
      //   backgroundColor: COLOR.transparent,
      //   automaticallyImplyLeading: false,
      //   title: ImageView(src: AppImagePath.live_title, height: 25.w),
      //   flexibleSpace: FlexibleSpaceBar(
      //     background: Container(
      //       color: COLOR.themeSelectedColor,
      //       height: 18.w,
      //     ),
      //   ),
      // ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabBar(),
        Expanded(child: _buildTabView()),
      ],
    );
  }

  _buildTabBar() {
    return TabBar(
      tabs: controller.tabs,
      controller: controller.tabController,
      dividerHeight: 0,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelColor: COLOR.themeSelectedColor,
      unselectedLabelColor: COLOR.color_676C73,
      // indicatorColor: COLOR.themeSelectedColor,
      indicator:
          EasyFixedIndicator(width: 0.w, height: 0.w, color: COLOR.transparent),
      indicatorPadding: EdgeInsets.only(bottom: 5.w),
    );
  }

  _buildTabView() {
    return TabBarView(
      controller: controller.tabController,
      children: List.generate(controller.tabs.length, (index) {
        return TabChildView(tabIndex: index).keepAlive;
      }),
    );
  }
}

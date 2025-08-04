import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad_banner/ad_banner.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';
import 'package:years_old_16/views/community/list/community_list_page.dart';
import 'package:years_old_16/views/community/widget/tab_bar_delegate.dart';

import '../../components/ad/ad_enum.dart';

class CommunityAttentionPage extends StatelessWidget {
  CommunityAttentionPage({
    super.key,
  });

  final controller = Get.find<CommunityPageController>();

  _buildPersistentTabBar(bool innerBoxIsScrolled) {
    return SliverPersistentHeader(
      pinned: innerBoxIsScrolled,
      delegate: TabBarDelegate(
        child: _buildTabBar(),
      ),
    );
  }

  _buildTabBar() {
    var selectedColor = COLOR.color_63d2ff;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w400,
    );

    return Container(
      width: double.infinity,
      height: 37.w,
      color: COLOR.themColor,
      padding: EdgeInsets.only(left: 10.w, top: 10.w),
      child: TabBar(
        controller: controller.childTabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 45.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: const [
          Tab(text: '最新'),
          Tab(text: '最热'),
          Tab(text: '精选'),
        ],
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.childTabController,
      children: <Widget>[
        const CommunityListPage(
          dataType: 7,
          loadType: 2,
        ).marginOnly(top: 10.w),
        const CommunityListPage(
          dataType: 8,
          loadType: 3,
        ).marginOnly(top: 10.w),
        const CommunityListPage(
          dataType: 6,
          loadType: 1,
        ).marginOnly(top: 10.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdApiType.TOP_BANNER)
              .marginOnly(left: 10.w, top: 10.w, right: 10.w)
              .sliver,
          _buildPersistentTabBar(innerBoxIsScrolled),
        ];
      },
      body: _buildTabBarView(),
    );
  }
}
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/list/community_cell.dart';

import '../../../components/short_widget/video_base_cell.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'like_page_controller.dart';

class LikePage extends GetView<LikePageController> {
  const LikePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('我的喜欢')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs.map((e) {
              int tabIndex = e.item2;
              return _buildContentView(tabIndex).keepAlive;
            }).toList(),
          ),
        ),
      ],
    );
  }

  _buildTabBar() {
    return Container(
      height: 25.w,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) => Tab(text: e.item1)).toList(),
        labelStyle: TextStyle(
          color: COLOR.white,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_8e8e93,
        ),
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        indicator: EasyFixedIndicator(
          widthExtra: 25.w,
          height: 25.w,
          borderRadius: BorderRadius.circular(12.5.w),
          color: COLOR.themeSelectedColor,
        ),
        indicatorPadding: EdgeInsets.zero,
        dividerHeight: 0,
        labelPadding: EdgeInsets.symmetric(horizontal: 12.5.w),
      ),
    );
  }

  Widget _buildContentView(int tabIndex) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(tabIndex: tabIndex, isRefresh: false);
      },
      child:
          tabIndex == 2 ? _buildListView(tabIndex) : _buildGridView(tabIndex),
    );
  }

  ///视频1-2 动漫3-2
  _buildGridView(int tabIndex) {
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10.w,
        crossAxisSpacing: 7.w,
        childAspectRatio: VideoBaseCell.smallAsp(baseHorizonW: 15.w),
      ),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) =>
            VideoBaseCell.small(video: value),
      ),
    );
  }

  ///帖子
  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) =>
            CommunityCell(model: value as CommunityModel),
      ),
      separatorBuilder: (context, index) => 20.verticalSpace,
    );
  }
}

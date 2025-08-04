import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/short_widget/video_base_cell.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/adult/adult_game_cell.dart';
import 'package:years_old_16/views/community/list/community_cell.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';

import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../call_girl/views/call_girl_cell.dart';
import '../../community/comics/comics_hi_cell.dart';
import 'history_page_controller.dart';

class HistoryPage extends GetView<HistoryPageController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('浏览记录')),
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
        indicatorSize: TabBarIndicatorSize.label,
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
      child: tabIndex == 2 || tabIndex == 6
          ? _buildListView(tabIndex)
          : _buildGridView(tabIndex),
    );
  }

  ///视频1-2、漫画3-3、动漫7-2、小说5-3、外围楼凤4-2、
  _buildGridView(int tabIndex) {
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: tabIndex == 3 || tabIndex == 5 ? 3 : 2,
        mainAxisSpacing: tabIndex == 3 ? 0 : 10.w,
        crossAxisSpacing: tabIndex == 1 || tabIndex == 7 ? 7.w : 5.w,
        childAspectRatio: tabIndex == 1 || tabIndex == 7
            ? VideoBaseCell.smallAsp(baseHorizonW: 15.w)
            : tabIndex == 3
                ? 0.51
                : tabIndex == 4
                    ? 0.595
                    : 0.53,
      ),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          // 视频、动漫
          if (tabIndex == 1 || tabIndex == 7) {
            return VideoBaseCell.small(video: value);
          }
          // 漫画
          if (tabIndex == 3) {
            return ComicsHiCell(model: value);
          }
          // 小说
          if (tabIndex == 5) {
            return NovelItemView(model: value);
          }
          // 外围楼凤
          if (tabIndex == 4) {
            return CallGirlCell(user: value);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  ///帖子、成人游戏
  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: tabIndex == 6
          ? EdgeInsets.symmetric(horizontal: 15.w)
          : EdgeInsets.zero,
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          // 帖子
          if (tabIndex == 2) {
            return CommunityCell(model: value);
          }
          // 成人游戏
          if (tabIndex == 6) {
            return AdultGameCell(model: value);
          }
          return const SizedBox.shrink();
        },
      ),
      separatorBuilder: (context, index) => 0.verticalSpace,
    );
  }
}

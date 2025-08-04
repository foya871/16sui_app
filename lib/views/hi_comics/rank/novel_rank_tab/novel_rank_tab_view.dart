import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/rank/novel_rank_child/novel_rank_child_view.dart';
import 'package:years_old_16/views/hi_comics/rank/novel_rank_tab/novel_rank_tab_controller.dart';

import '../../../../components/image_view.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/enum.dart';
import '../comic_rank_child/comic_rank_child_view.dart';
import '../comic_rank_tab/comic_rank_tab_controller.dart';


class NovelRankTabPage extends StatelessWidget {
  const NovelRankTabPage({super.key});



  @override
  Widget build(BuildContext context) {
    final NovelRankTabController controller =
        Get.put(NovelRankTabController());

    return Column(
      children: [
        _buildTab(controller),
        10.verticalSpace,
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs.mapIndexed((index, item) {
              return NovelRankChildPage(
                type: item,
                index: index,
              ).keepAlive;
            }).toList(),
          ),
        ),
      ],
    );
  }

  _buildTab(NovelRankTabController controller) {
    return SizedBox(
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .mapIndexed((index, item) => Obx(() =>
                _buildClassifyItem(index == controller.tabIndex.value, item)))
            .toList(),
        onTap: (index) => controller.tabIndex.value = index,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 5.w),
        indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
      ).marginSymmetric(horizontal: 10.w),
    );
  }

  _buildClassifyItem(bool isSelected, NovelRankType item) {
    return Tab(
      child: ImageView(
        src: isSelected ? item.selectImg : item.normalImg,
        height: 20.w,
        width: 88.w,
      ),
    );
  }
}

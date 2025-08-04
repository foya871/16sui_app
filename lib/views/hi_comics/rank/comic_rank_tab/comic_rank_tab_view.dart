import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/image_view.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/enum.dart';
import '../comic_rank_child/comic_rank_child_view.dart';
import 'comic_rank_tab_controller.dart';

class ComicRankTabPage extends StatelessWidget {
  const ComicRankTabPage({super.key});



  @override
  Widget build(BuildContext context) {
    final ComicRankTabController controller =
        Get.put(ComicRankTabController());

    return Column(
      children: [
        _buildTab(controller),
        10.verticalSpace,
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs.mapIndexed((index, item) {
              return ComicRankChildPage(
                type: item,
                index: index,
              ).keepAlive;
            }).toList(),
          ),
        ),
      ],
    );
  }

  _buildTab(ComicRankTabController controller) {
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

  _buildClassifyItem(bool isSelected, ComicRankType item) {
    return Tab(
      child: ImageView(
        src: isSelected ? item.selectImg : item.normalImg,
        height: 20.w,
        width: 88.w,
      ),
    );
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/end/novel_end_child/novel_end_child_view.dart';

import '../../../../components/image_view.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../comic_end_child/comic_end_child_view.dart';
import 'novel_end_tab_controller.dart';


class NovelEndTabPage extends StatelessWidget {


  const NovelEndTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NovelEndTabController controller = Get.put(NovelEndTabController());

    return Column(
      children: [
        _buildTab(controller),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: controller.tabs.mapIndexed((index, item) {
              return NovelEndChildPage(
                type: item,
                index: index,
              ).keepAlive;
            }).toList(),
          ),
        ),
      ],
    );
  }

  _buildTab(NovelEndTabController controller) {
    return Container(
      height: 42.w,
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .mapIndexed((index, item) => Obx(() =>
            _buildClassifyItem(index == controller.tabIndex.value, item)))
            .toList(),
        onTap: (index) => controller.tabIndex.value = index,
        isScrollable: false,
        // tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 5.w),
        indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
      ),
    );
  }

  _buildClassifyItem(bool isSelected, ComicOrderType item) {
    return Tab(
      child: ImageView(
        src: isSelected ? item.selectImg : item.normalImg,
        height: 18.w,
        width: 73.w,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:years_old_16/components/grid_view/heighted_grid_view.dart';

import 'package:years_old_16/views/search/search_result/search_result_dcomic_controller.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../utils/color.dart';
import '../../hi_comics/comic_video/comic_video_cell.dart';
import '../../hi_comics/comic_video/comic_video_cell2.dart';

//动漫
class DcomicResultView extends StatelessWidget {
  late SearchResultDcomicController controller;

  DcomicResultView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    controller = Get.put(SearchResultDcomicController());
    return Column(children: [
      Align(
        alignment: Alignment.centerLeft,
        child: _buildTabBar(),
      ),
      Expanded(
        child: BaseRefreshSimpleWidget(
          controller,
          child: Obx(() {
            return GridView.builder(
              itemCount: controller.data.length,
              padding: EdgeInsets.all(8.w),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 列数
                childAspectRatio: 174 / 145, // 宽高比
                mainAxisSpacing: 10.w, // 主轴间距
                crossAxisSpacing: 7.w, // 交叉轴间距
              ),
              itemBuilder: (context, index) =>
                  ComicVideoCell2(model: controller.data[index]),
            );
          }),
        ),
      )
    ]);
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => TabBar(
                  controller: controller.videoTabController,
                  tabs: controller.videoTabs.asMap().entries.map((v) {
                    return Obx(() {
                      var selected = controller.videoTabIndex.value == v.key;
                      return AppBgView(
                        text: v.value,
                        textSize: 14.w,
                        textColor: selected ? COLOR.white : COLOR.color_8e8e93,
                        // margin: EdgeInsets.only(left: 15.w),
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 2.w),
                        backgroundColor:
                            selected ? COLOR.color_63d2ff : COLOR.color_f3f5f8,
                        borderRadius: BorderRadius.circular(13.w),
                        onTap: () {
                          controller.videoTabIndex.value = v.key;
                          controller
                              .setSortMark(controller.videoTabIndex.value);
                          controller.onRefresh();
                        },
                      );
                    });
                  }).toList(),
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicator: const BoxDecoration(),
                  labelPadding: EdgeInsets.symmetric(horizontal: 5.w),
                  dividerHeight: 0,
                )),
          ),
        ],
      ),
    );
  }
}

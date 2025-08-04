import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/views/community/same_city/same_city_cell.dart';

import 'package:years_old_16/views/search/search_result/search_result_city_controller.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';

class SameCityResultView extends StatelessWidget {
  late SearchResultCityController controller;

  SameCityResultView({super.key});

  @override
  Widget build(BuildContext context) {
    controller = Get.put(SearchResultCityController());
    return Column(children: [
      Align(
        alignment: Alignment.centerLeft,
        child: _buildTabBar(),
      ),
      Expanded(
          child: BaseRefreshSimpleWidget(
        controller,
        child: Obx(() {
          return Padding(
            padding: EdgeInsets.all(12.w),
            child: HeightedGridView(
              noData: controller.dataInited,
              itemCount: controller.data.length,
              itemBuilder: (context, index) {
                var model = controller.data[index];
                return SameCityCell(model: model);
              },
              crossAxisCount: 2,
            ),
          );
        }),
      ))
    ]);
  }

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => TabBar(
                  controller: controller.tabController,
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
                          controller.setSortMark(controller.videoTabIndex.value);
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
                  onTap: (index) {
                    controller.videoTabIndex.value = index;
                    controller.onRefresh();
                  },
                )),
          ),
        ],
      ),
    );
  }
}

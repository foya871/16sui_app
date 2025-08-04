import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bar/app_bar_view.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:years_old_16/components/no_more/no_data_grid_view.dart';

import '../../../../components/app_bg_view.dart';
import '../../../../components/short_widget/video_base_cell.dart';
import '../../../../utils/color.dart';
import 'comic_tag_list_controller.dart';

class ComicTagListPage extends StatelessWidget {
  ComicTagListPage({super.key});

  final ComicTagListController controller = Get.put(ComicTagListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: controller.tag,
      ),
      body: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: _buildTabBar(),
          ),
          Expanded(
            child: BaseRefreshSimpleWidget(
              controller,
              child: Obx(
                () {
                  return NoDataGridView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio:
                          VideoBaseCell.smallAsp(baseHorizonW: 9.w),
                      mainAxisSpacing: 10.w, // 主轴间距
                      crossAxisSpacing: 7.w, // 交叉轴间距
                    ),
                    itemBuilder: (context, index) {
                      return VideoBaseCell.small(video: controller.data[index]);
                    },
                    noData: controller.dataInited,
                    itemCount: controller.data.length,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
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

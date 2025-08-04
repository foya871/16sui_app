import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_tab_key.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_grid.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/base_refresh/base_refresh_tab_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import '../../home/home_adult_game/tab_bar_delegate.dart';
import 'classify_novel_controller.dart';

class ClassifyNovelPage extends StatelessWidget {
  const ClassifyNovelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ClassifyNovelController controller =
    Get.put(ClassifyNovelController());

    return BaseRefreshSimpleWidget(
      controller,
      child: Obx(() {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: List.generate(2, (index) {
                  return _buildLabelList(controller, index);
                }),
              ),
            ),
            SliverPersistentHeader(
                pinned: true,
                delegate: TabBarDelegate(
                    child: Obx(() {
                      return _buildLabelList(controller, 2, isPin: true);
                    }))),
            SliverToBoxAdapter(
              child: Column(
                children: List.generate(2, (index) {
                  return _buildLabelList(controller, index + 3);
                }),
              ),
            ),
            SliverToBoxAdapter(child: 10.verticalSpace,),
            NoDataSliverGrid.builder(
              noData: controller.dataInited,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: ComicAxis.gradSpanThree.width.w,
                mainAxisExtent: ComicAxis.gradSpanThree.height.w,
                crossAxisSpacing: 5.w,
              ),
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) {
                var model = controller.data[index];
                return NovelItemView(model: model);
              },
            ),
          ],
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }

  _buildLabelList(ClassifyNovelController controller, int parentIndex,
      {bool isPin = false}) {
    controller.screenWidth ??= MediaQuery
        .of(Get.context!)
        .size
        .width;
    var data = controller.getListData(parentIndex);

    return Container(
      color: isPin ? COLOR.scaffoldBg : COLOR.transparent,
      height: 40.w,
      alignment: Alignment.center,
      width: 1.sw,
      child: ListView.separated(
        itemCount: data.length,
        padding: EdgeInsets.zero,
        physics: controller.getShouldScroll(parentIndex)
            ? const ClampingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          var title = controller.getTitle(parentIndex, index);
          var isCurrent = controller.isCurrent(parentIndex, index);
          return Center(
            child: TextView(
              fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w500,
              text: title,
              fontSize: 14.w,
              color: isCurrent ? COLOR.color_1B1B1B : COLOR.color_a0a0a0,
            ).onOpaqueTap(() {
              if (isCurrent) return;
              controller.onTapLabel(parentIndex, index);
            }),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return 15.horizontalSpace;
        },
      ),
    );
  }
}

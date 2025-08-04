import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';
import 'package:years_old_16/views/hi_comics/tag/novel_tag_child/novel_tag_child_controller.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../utils/enum.dart';

class NovelTagChildPage extends StatelessWidget {
  final ComicOrderType type;
  final int index;
  final int tagId;

  const NovelTagChildPage(
      {super.key,
      required this.tagId,
      required this.type,
      required this.index});

  @override
  Widget build(BuildContext context) {
    final NovelTagChildController controller =
        Get.put(NovelTagChildController(type, tagId), tag: '$type$index$tagId');
    return BaseRefreshSimpleWidget(
      controller,
      child: Obx(() {
        return NoDataGridView.builder(
          noData: controller.dataInited,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: ComicAxis.gradSpanThree.width.w,
            mainAxisExtent: ComicAxis.gradSpanThree.height.w,
            crossAxisSpacing: 5.w,
          ),
          itemCount: controller.data.length,
          itemBuilder: (BuildContext context, int index) {
            var model = controller.data[index];
            return NovelItemView(
              model: model,
            );
          },
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }
}

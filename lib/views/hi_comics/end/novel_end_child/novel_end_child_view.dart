import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../community/comics/comics_hi_cell.dart';
import 'novel_end_child_controller.dart';

class NovelEndChildPage extends StatelessWidget {
  final ComicOrderType type;
  final int index;

  const NovelEndChildPage({super.key, required this.type, required this.index});

  @override
  Widget build(BuildContext context) {
    final NovelEndChildController controller = Get.put(
        NovelEndChildController(type: type, index: index),
        tag: 'NovelEndChildPage$type$index');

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
              showChapter: true,
            );
          },
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }
}

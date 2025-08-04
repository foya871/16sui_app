import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import 'comic_tag_child_controller.dart';

class ComicTagChildPage extends StatelessWidget {
  final ComicOrderType type;
  final int index;
  final int tagId;

  const ComicTagChildPage({
    super.key,
    required this.type,
    required this.index,
    required this.tagId,
  });

  @override
  Widget build(BuildContext context) {
    final ComicTagChildController controller =
        Get.put(ComicTagChildController(type, tagId), tag: '$type$index$tagId');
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
            return ComicsHiCell(
              model: model,
            );
          },
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }
}

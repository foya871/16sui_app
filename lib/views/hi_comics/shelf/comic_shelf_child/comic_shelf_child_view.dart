import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/no_more/no_data_grid_view.dart';
import 'package:years_old_16/utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_sliver_grid.dart';
import 'comic_shelf_child_controller.dart';

class ComicShelfChildPage extends StatelessWidget {
  final bool isEditMode;

  const ComicShelfChildPage({super.key, required this.isEditMode});

  @override
  Widget build(BuildContext context) {
    final ComicShelfChildController controller =
        Get.put(ComicShelfChildController());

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
              isEditMode: isEditMode,
              isSelected: model.isSelected,
              onSelected: () {
                model.isSelected.value = !model.isSelected.value;
              },
            );
          },
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }
}

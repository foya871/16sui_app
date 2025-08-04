import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/color.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import 'collection_more_controller.dart';

class CollectionMorePage extends GetView<CollectionMoreController> {
  const CollectionMorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: COLOR.black,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(controller.title),
      ),
      body: BaseRefreshSimpleWidget(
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
                model: model
              );
            },
          ).marginSymmetric(horizontal: 10.w);
        }),
      ),
    );
  }
}

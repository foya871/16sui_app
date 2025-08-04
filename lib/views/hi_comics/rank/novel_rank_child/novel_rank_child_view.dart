import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/no_more/no_data_list_view.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_grid.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_rank_item_view.dart';
import 'package:years_old_16/views/hi_comics/rank/novel_rank_child/novel_rank_child_controller.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import '../../../community/comics/comics_hi_rank_cell.dart';
import '../comic_rank_child/comic_rank_child_controller.dart';

class NovelRankChildPage extends StatelessWidget {
  final NovelRankType type;
  final int index;

  const NovelRankChildPage(
      {super.key, required this.type, required this.index});

  @override
  Widget build(BuildContext context) {
    final NovelRankChildController controller = Get.put(
        NovelRankChildController(type: type, index: index),
        tag: "$type$index");
    return BaseRefreshSimpleWidget(
      controller,
      child: Obx(() {
        return NoDataListView.separated(
          noData: controller.dataInited,
          itemCount: controller.data.length,
          itemBuilder: (BuildContext context, int index) {
            var model = controller.data[index];
            return NovelRankItemView(
              model: model,
              position: index,
            );
          },
          separatorBuilder: (BuildContext context, int index) {
            return 10.verticalSpace;
          },
        ).marginSymmetric(horizontal: 10.w);
      }),
    );
  }
}

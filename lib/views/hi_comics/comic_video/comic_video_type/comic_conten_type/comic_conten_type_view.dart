import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../model/play/video_info_model.dart';
import '../../comic_video_cell.dart';
import 'comic_conten_type_controller.dart';

class ComicContenTypePage extends StatelessWidget {
  ComicContenTypePage({
    super.key,
    required this.videoType,
    required this.sortType,
  });
  final int videoType;
  final int sortType;

  @override
  Widget build(BuildContext context) {
    final ComicContenTypeController controller = Get.put(
        ComicContenTypeController(
          videoType: videoType,
          sortType: sortType,
        ),
        tag: '$videoType-$sortType');

    return RefreshIndicator(
        onRefresh: () async {
          controller.pagingController.refresh();
        },
        child: PagedGridView<int, VideoInfoModel>(
          pagingController: controller.pagingController,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 列数
            childAspectRatio: 174 / 145, // 宽高比
            mainAxisSpacing: 10.w, // 主轴间距
            crossAxisSpacing: 7.w, // 交叉轴间距
          ),
          builderDelegate: PagedChildBuilderDelegate(
            itemBuilder: (context, item, index) {
              return ComicVideoCell(model: item);
            },
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          ),
        ));
  }
}

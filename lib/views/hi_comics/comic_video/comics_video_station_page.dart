/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comics_video_station_page.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 21:00:48
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_grid.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/comic_video/comic_video_cell.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/play/video_info_model.dart';
import 'comics_video_station_page_controller.dart';

class ComicsVideoStationPage extends StatelessWidget {
  final int tagsId;
  final String tagsTitle;
  ComicsVideoStationPage({
    super.key,
    required this.tagsId,
    required this.tagsTitle,
  });
  late ComicsVideoStationPageController controller;
  @override
  Widget build(BuildContext context) {
    controller = Get.put(
        ComicsVideoStationPageController(tagsId: tagsId, tagsTitle: tagsTitle),
        tag: "$tagsId");

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          Row(
            children: controller.sortTypes
                .mapIndexed((index, item) => _buildTop(item, index))
                .toList(),
          ).marginOnly(top: 3.5.w, bottom: 10.w),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                controller.pagingController.refresh();
              },
              child: PagedGridView<int, VideoInfoModel>(
                  pagingController: controller.pagingController,
                  showNewPageProgressIndicatorAsGridChild: false,
                  showNewPageErrorIndicatorAsGridChild: false,
                  showNoMoreItemsIndicatorAsGridChild: false,
                  builderDelegate: PagedChildBuilderDelegate(
                    itemBuilder: (context, item, index) {
                      return ComicVideoCell(model: item);
                    },
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 列数
                    childAspectRatio: 174 / 145, // 宽高比
                    mainAxisSpacing: 10.w, // 主轴间距
                    crossAxisSpacing: 7.w, // 交叉轴间距
                  )),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTop(ComicVideoOrderType item, int index) {
    return Obx(() {
      var isCurrent = controller.sortType.value == item;
      return Container(
        width: 40.w,
        height: 26.w,
        padding: EdgeInsets.only(bottom: 2.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isCurrent ? COLOR.white : COLOR.color_f3f5f8,
          border: isCurrent ? Border.all(color: COLOR.color_63d2ff) : null,
          borderRadius: BorderRadius.circular(20.w),
        ),
        child: TextView(
          fontSize: 13.w,
          text: item.title,
          fontWeight: FontWeight.w500,
          color: isCurrent ? COLOR.black : COLOR.color_8e8e93,
        ),
      ).marginOnly(right: 10.w).onOpaqueTap(() => controller.updateType(index));
    });
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import 'home_comic_child_controller.dart';

class HomeComicChildPage extends StatelessWidget {
  final int index;
  final int id;
  late HomeComicChildController controller;

  HomeComicChildPage({
    super.key,
    required this.index,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    controller = Get.put(HomeComicChildController(index, id), tag: "$id$index");

    return Stack(
      children: [
        Column(
          children: [
            Row(
              children: controller.tabs
                  .mapIndexed((index, item) => _buildTop(item, index))
                  .toList(),
            ),
            10.verticalSpace,
            Expanded(
              child: RefreshIndicator(
                  onRefresh: () async {
                    controller.pagingController.refresh();
                  },
                  child: PagedGridView<int, ComicsBookModel>(
                      pagingController: controller.pagingController,
                      showNewPageProgressIndicatorAsGridChild: false,
                      showNewPageErrorIndicatorAsGridChild: false,
                      showNoMoreItemsIndicatorAsGridChild: false,
                      builderDelegate: PagedChildBuilderDelegate(
                        itemBuilder: (context, item, index) {
                          return ComicsHiCell(
                              model: item, axis: ComicAxis.gridSpanTwo);
                        },
                        noItemsFoundIndicatorBuilder: (context) =>
                            const NoData(),
                        noMoreItemsIndicatorBuilder: (context) =>
                            const NoMore(),
                      ),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: ComicAxis.gridSpanTwo.width.w,
                        mainAxisExtent: ComicAxis.gridSpanTwo.height.w,
                        crossAxisSpacing: 5.w,
                      ))),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildTop(ComicOrderType item, int index) {
    return Obx(() {
      var isCurrent = controller.currentType.value == item;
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

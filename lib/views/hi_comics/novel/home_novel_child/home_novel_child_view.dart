import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:years_old_16/components/no_more/no_data_grid_view.dart';
import 'package:years_old_16/model/comics/ext.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/home_novel_child/home_novel_child_controller.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_item_view.dart';

import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_data_sliver_grid.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/novel/novel_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';

class HomeNovelChildPage extends StatelessWidget {
  final int index;
  final int id;
  late HomeNovelChildController controller;

  HomeNovelChildPage({
    super.key,
    required this.index,
    required this.id,
  });

  _buildRow1() {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.comics_comic_icon_watch_record,
          width: 15.w,
          height: 18.w,
        ),
        3.horizontalSpace,
        TextView(
          text: '近期阅读',
          fontSize: 15.w,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
        const Spacer(),
        ImageView(
          src: AppImagePath.comics_comic_icon_arrow_right,
          width: 10.w,
          height: 10.w,
        )
      ],
    ).onOpaqueTap(() => Get.toHistory(index: 4));
  }

  _buildContaint() {
    return Container(
      margin: EdgeInsets.only(top: 5.w),
      height: 57.w,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          double totalWidth = controller.recordList.length * (121.w + 5.w);
          bool shouldScroll = totalWidth > constraints.maxWidth;
          return ListView.separated(
            physics: shouldScroll
                ? const ClampingScrollPhysics()
                : const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int index) {
              var item = controller.recordList.value[index];
              return Row(
                children: [
                  ImageView(
                    src: item.coverImg ?? "",
                    width: 41.w,
                    height: 56.w,
                    borderRadius: BorderRadius.circular(5.w),
                  ),
                  5.horizontalSpace,
                  Container(
                    width: 80.w,
                    padding: EdgeInsets.symmetric(vertical: 5.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextView(
                          text: item.fictionTitle ?? "",
                          fontSize: 14.w,
                          color: COLOR.black,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        5.verticalSpace,
                        TextView(
                          text: item.watchRecord,
                          fontSize: 13.w,
                          color: COLOR.color_8e8e93,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  )
                ],
              ).onOpaqueTap(() => Get.toNovelDetailRead(
                  item.fictionId ?? 0, item.fictionType ?? 1));
            },
            separatorBuilder: (BuildContext context, int index) {
              return 5.horizontalSpace;
            },
            itemCount: controller.recordList.length,
          );
        },
      ),
    ).marginBottom(15.w);
  }

  _buildMain() {
    return Obx(() {
      return Column(
        children: [
          controller.haveRecord ? _buildRow1() : const SizedBox.shrink(),
          controller.haveRecord ? _buildContaint() : const SizedBox.shrink(),
          Row(
            children: controller.tabs
                .mapIndexed((index, item) => _buildTop(item, index))
                .toList(),
          ).marginBottom(10.w),
          Expanded(
              child: RefreshIndicator(
                  child: PagedGridView<int, NovelModel>(
                      pagingController: controller.pagingController,
                      showNewPageProgressIndicatorAsGridChild: false,
                      showNewPageErrorIndicatorAsGridChild: false,
                      showNoMoreItemsIndicatorAsGridChild: false,
                      builderDelegate: PagedChildBuilderDelegate(
                        itemBuilder: (context, item, index) {
                          return NovelItemView(model: item);
                        },
                        noItemsFoundIndicatorBuilder: (context) =>
                            const NoData(),
                        noMoreItemsIndicatorBuilder: (context) =>
                            const NoMore(),
                      ),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 5.w,
                        crossAxisSpacing: 5.w,
                        childAspectRatio: 0.53,
                      )),
                  onRefresh: () async {
                    controller.pagingController.refresh();
                  }))
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    controller = Get.put(HomeNovelChildController(index, id), tag: "$id$index");
    return controller.isMain ? _buildMain() : _buildOtherPage();
  }

  _buildOtherPage() {
    return Column(
      children: [
        Row(
          children: controller.tabs
              .mapIndexed((index, item) => _buildTop(item, index))
              .toList(),
        ).marginBottom(10.w),
        Expanded(
            child: RefreshIndicator(
                child: PagedGridView<int, NovelModel>(
                    pagingController: controller.pagingController,
                    showNewPageProgressIndicatorAsGridChild: false,
                    showNewPageErrorIndicatorAsGridChild: false,
                    showNoMoreItemsIndicatorAsGridChild: false,
                    builderDelegate: PagedChildBuilderDelegate(
                      itemBuilder: (context, item, index) {
                        return NovelItemView(model: item);
                      },
                      noItemsFoundIndicatorBuilder: (context) => const NoData(),
                      noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 5.w,
                      crossAxisSpacing: 5.w,
                      childAspectRatio: 0.53,
                    )),
                onRefresh: () async {
                  controller.pagingController.refresh();
                }))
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

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/comics_station.dart';
import 'package:years_old_16/model/comics/ext.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/mine/history/history_page.dart';
import '../../../community/comics/comics_hi_cell.dart';

import 'home_comic_main_child_controller.dart';

class HomeComicMainChildPage extends StatelessWidget {
  HomeComicMainChildPage({super.key});

  late HomeComicMainChildController controller;

  @override
  Widget build(BuildContext context) {
    controller = Get.put(HomeComicMainChildController());
    return Obx(() {
      return CustomScrollView(
        slivers: [
          if (controller.haveRecord)
            SliverToBoxAdapter(
              child: Row(
                children: [
                  ImageView(
                    src: AppImagePath.comics_comic_icon_watch_record,
                    width: 15.w,
                    height: 18.w,
                  ),
                  3.horizontalSpace,
                  TextView(
                    text: '追漫记录',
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
              ).onOpaqueTap(() => Get.toHistory(index: 2)),
            ),
          if (controller.haveRecord)
            SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.only(top: 5.w),
                height: 57.w,
                child: LayoutBuilder(
                  builder:
                      (BuildContext context, BoxConstraints constraints) {
                    double totalWidth =
                        controller.recordList.length * (121.w + 5.w);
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
                                    text: item.comicsTitle ?? "",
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
                        ).onOpaqueTap(() => Get.toComicsDetail(
                            comicsId: item.comicsId ?? 0, model: item));
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return 5.horizontalSpace;
                      },
                      itemCount: controller.recordList.length,
                    );
                  },
                ),
              ).marginBottom(15.w),
            ),
          SliverList.builder(
              itemCount: controller.list.length,
              itemBuilder: (BuildContext context, int index) {
                var parentItem = controller.list[index];
                var type = ComicAxis.fromType(parentItem.type);
                switch (type) {
                  case ComicAxis.gridSpanTwo:
                    return _buildSpanTwo(type, parentItem);
                  case ComicAxis.gradSpanThree:
                    return _buildSpanThird(type, parentItem);
                  case ComicAxis.rowHorizontal:
                    return _buildRow(type, parentItem);
                }
              }),
        ],
      );
    });
  }

  Widget _buildSpanTwo(ComicAxis axis, ComicsStationModel parentItem) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildChannelTitle(parentItem),
        5.verticalSpace,
        GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: axis.width.w,
            mainAxisExtent: axis.height.w,
            crossAxisSpacing: 5.w,
          ),
          itemCount: parentItem.comicsBaseList?.length,
          itemBuilder: (context, index) {
            var model = parentItem.comicsBaseList![index];
            return ComicsHiCell(
              model: model,
              axis: ComicAxis.gridSpanTwo,
              isShowType: true,
            );
          },
        ),
      ],
    );
  }

  Widget _buildSpanThird(ComicAxis axis, ComicsStationModel parentItem) {
    return Column(
      children: [
        _buildChannelTitle(parentItem),
        5.verticalSpace,
        GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: axis.width.w,
            mainAxisExtent: axis.height.w,
            crossAxisSpacing: 5.w,
          ),
          itemCount: parentItem.comicsBaseList?.length,
          itemBuilder: (context, index) {
            var model = parentItem.comicsBaseList![index];
            return ComicsHiCell(model: model);
          },
        ),
      ],
    );
  }

  Widget _buildRow(ComicAxis axis, ComicsStationModel parentItem) {
    return Column(
      children: [
        _buildChannelTitle(parentItem),
        5.verticalSpace,
        SizedBox(
          height: axis.height.w,
          child: ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: parentItem.comicsBaseList?.length ?? 0,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              var model = parentItem.comicsBaseList![index];
              return ComicsHiCell(
                model: model,
                axis: ComicAxis.rowHorizontal,
                isShowType: true,
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return 5.horizontalSpace;
            },
          ),
        ),
      ],
    );
  }

  _buildChannelTitle(ComicsStationModel parentItem) {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.comics_comic_icon_channel_left,
          height: 18.w,
          width: 18.w,
        ),
        3.horizontalSpace,
        Expanded(
          child: TextView(
            text: parentItem.stationName ?? "",
            fontWeight: FontWeight.w600,
            fontSize: 15.w,
            color: COLOR.black,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        ImageView(
          src: AppImagePath.comics_comic_icon_arrow_right,
          width: 10.w,
          height: 10.w,
        )
      ],
    ).onOpaqueTap(() =>
        controller.toChannel(parentItem.stationId, parentItem.stationName));
  }
}

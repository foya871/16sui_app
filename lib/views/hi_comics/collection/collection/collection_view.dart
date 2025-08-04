import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:years_old_16/components/no_more/no_data_list_view.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_list.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/model/comics/comics_base.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data_grid_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../model/comics/comics_station.dart';
import '../../../../utils/enum.dart';
import '../../../community/comics/comics_hi_cell.dart';
import 'collection_controller.dart';

class CollectionPage extends GetView<CollectionController> {
  const CollectionPage({super.key});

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
        title: const Text('合集'),
      ),
      body: BaseRefreshSimpleWidget(
        controller,
        child: Obx(() {
          return NoDataListView.separated(
            noData: controller.dataInited,
            itemBuilder: (BuildContext conte, int index) {
              var parentItem = controller.data[index];
              debugPrint(
                  'item $index comicsBaseList: ${parentItem.comicsBaseList?.length}');
              return _buildItem(parentItem, parentItem.comicsBaseList);
            },
            separatorBuilder: (BuildContext context, int index) {
              return 5.verticalSpace;
            },
            itemCount: controller.data.length,
          );
        }),
      ),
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
            text: parentItem.collectionName ?? "",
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
    ).onOpaqueTap(
        () => controller.toMore(parentItem.collectionId, parentItem.collectionName));
  }

  _buildItem(ComicsStationModel parentItem, List<ComicsBookModel>? itemList) {
    return Container(
      color: COLOR.color_f3f5f8,
      padding: EdgeInsets.all(10.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildChannelTitle(parentItem),
          5.verticalSpace,
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: ComicAxis.gradSpanThree.width.w,
              mainAxisExtent: ComicAxis.gradSpanThree.height.w,
              crossAxisSpacing: 5.w,
            ),
            itemCount: itemList?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              var model = itemList?[index];
              return model != null
                  ? ComicsHiCell(
                      model: model
                    )
                  : const SizedBox.shrink();
            },
          ),
          15.verticalSpace,
          Container(
            height: 35.w,
            width: 150.w,
            decoration: BoxDecoration(
                color: COLOR.color_d0f1ff,
                borderRadius: BorderRadius.circular(18.w),
                border: Border.all(color: COLOR.color_63d2ff)),
            alignment: Alignment.center,
            child: TextView(
              text: '查看更多',
              fontSize: 14.w,
              color: COLOR.color_63d2ff,
            ),
          ).onOpaqueTap(() {
            controller.toMore(parentItem.collectionId, parentItem.collectionName);
          })
        ],
      ),
    );
  }
}

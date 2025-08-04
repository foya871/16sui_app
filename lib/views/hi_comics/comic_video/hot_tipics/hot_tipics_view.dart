import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../utils/utils.dart';
import 'comic_zone_model.dart';
import 'hot_tipics_controller.dart';

class HotTipicsPage extends StatelessWidget {
  HotTipicsPage({super.key});

  final HotTipicsController controller = Get.put(HotTipicsController());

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
        title: const Text('热门专题'),
      ),
      body: _buildList(),
    );
  }

  _buildList() {
    return PagedListView<int, ComicZoneModel>(
      pagingController: controller.pagingController,
      padding: const EdgeInsets.all(16),
      builderDelegate: PagedChildBuilderDelegate<ComicZoneModel>(
        noItemsFoundIndicatorBuilder: (context) {
          return const NoData();
        },
        noMoreItemsIndicatorBuilder: (context) {
          return const NoMore();
        },
        itemBuilder: (context, item, index) {
          return _buildItem(item);
        },
      ),
    );
  }

  _buildItem(ComicZoneModel model) {
    return Container(
      height: 200.w,
      width: 355.w,
      margin: EdgeInsets.only(bottom: 10.w),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: ImageView(
              src: model.coverImg ?? '',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            left: 5.w,
            top: 5.w,
            height: 20.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(10.w),
              ),
              child: Text(
                '${model.videoNum ?? 0}个作品 · ${Utils.numFmt(model.watchNum ?? 0)}人气',
                style: TextStyle(color: Colors.white, fontSize: 13.w),
              ),
            ),
          ),
          Positioned(
            right: 0,
            left: 0,
            bottom: 0,
            child: ImageView(
              src: AppImagePath.comics_video_zone_shadow,
              height: 50.w,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.w),
                bottomRight: Radius.circular(10.w),
              ),
            ),
          ),
          Positioned(
            left: 5.w,
            right: 5.w,
            bottom: 5.w,
            child: Text(
              model.zoneTitle ?? '',
              style: TextStyle(color: Colors.white, fontSize: 15.w),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ).onOpaqueTap(
      () {
        Get.toComicZoneDetail(model);
      },
    );
  }
}

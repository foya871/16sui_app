/*
 * @Author: wdz
 * @Date: 2025-07-11 13:40:36
 * @LastEditTime: 2025-07-11 13:41:51
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/shi_pin/common/base/shi_pin_utils.dart
 */
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../components/ad/ad_enum.dart';
import '../../../../components/ad/ad_utils.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';

abstract class ShiPinUtils {
  static void _onTapVerticalVideo(
      VideoBaseModel video, List<VideoBaseModel> models) {
    if (models.isEmpty) return;
    final index = models.indexWhere((e) => e.videoId == video.videoId);
    int idx = 0;
    if (index >= 0) idx = index;
    // Get.toShortVideoPlay(models, idx: idx);
  }

  static Widget buildSilverLayoutVideos(
    List<VideoBaseModel> models, {
    required VideoLayout layout, // 布局 大、小
    bool isVerticalLayout = false, // 布局 横、竖
    required bool dataInited,
  }) {
    AdApiType place;
    if (isVerticalLayout) {
      if (layout == VideoLayout.big) {
        place = AdApiType.INSERT_IMAGE;
      } else {
        place = AdApiType.INSERT_IMAGE;
      }
    } else {
      if (layout == VideoLayout.big) {
        place = AdApiType.ONE_COLUMN_WATERFALL_VERTICAL;
      } else {
        place = AdApiType.ONE_COLUMN_WATERFALL_VERTICAL;
      }
    }
    final interval = AdUtils().interval(place);
    final isSmallLayout = layout == VideoLayout.small;
    if (isVerticalLayout) {
      return HeightedGridView.sliver(
        crossAxisCount: isSmallLayout ? 3 : 2,
        itemCount: AdUtils().withAdLength(models.length, interval: interval),
        rowMainAxisAlignment: isSmallLayout
            ? MainAxisAlignment.start
            : MainAxisAlignment.spaceBetween,
        rowCrossAxisAlignment: CrossAxisAlignment.start,
        columnSpacing: isSmallLayout ? 7.4.w : null,
        itemBuilder: (ctx, i) {
          final model = AdUtils().modelByBuildIndex(
            i,
            models: models,
            interval: interval,
            place: place,
          );
          return isSmallLayout
              ? VideoBaseOrAdCell.smallVertical(
                  model,
                  onTapVideo: () => _onTapVerticalVideo(model, models),
                )
              : VideoBaseOrAdCell.bigVertical(
                  model,
                  onTapVideo: () => _onTapVerticalVideo(model, models),
                );
        },
        noData: dataInited,
        rowSepratorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
      );
    } else {
      return HeightedGridView.sliver(
        crossAxisCount: isSmallLayout ? 2 : 1,
        rowCrossAxisAlignment: CrossAxisAlignment.start,
        itemCount: AdUtils().withAdLength(models.length, interval: interval),
        itemBuilder: (ctx, i) {
          final model = AdUtils().modelByBuildIndex(
            i,
            models: models,
            interval: interval,
            place: place,
          );
          return isSmallLayout
              ? VideoBaseOrAdCell.small(model)
              : VideoBaseOrAdCell.big(model);
        },
        noData: dataInited,
        rowSepratorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
      );
    }
  }
}

/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comics_video_station_main_page.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 21:00:48
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_list.dart';
import 'package:years_old_16/utils/extension.dart';

import 'comics_video_station_main_page_controller.dart';
import 'video_station_or_ad_cell.dart';

class ComicsVideoStationMainPage extends StatefulWidget {
  final int classifyId;
  final String classifyTitle;
  const ComicsVideoStationMainPage(
      {super.key, required this.classifyId, required this.classifyTitle});

  @override
  State<ComicsVideoStationMainPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ComicsVideoStationMainPage> {
  late ComicsVideoStationMainPageController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(ComicsVideoStationMainPageController(
        classifyId: widget.classifyId, classifyTitle: widget.classifyTitle));
    controller.onRefresh();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ComicsVideoStationMainPageController>(builder: (_) {
      return BaseRefreshSimpleWidget(controller,
          refreshOnStart: false,
          child: Obx(
            () => CustomScrollView(
              slivers: [
                NoDataSliverList.separated(
                  itemCount: controller.data.length,
                  itemBuilder: (ctx, i) => ComicVideoStationCell(
                    station: controller.data[i],
                    key: ValueKey("${controller.data[i].stationId}_${i}"),
                  ),
                  separatorBuilder: (ctx, i) => 8.verticalSpaceFromWidth,
                  noData: controller.dataInited,
                ).sliverPaddingHorizontal(10.w)
              ],
            ),
          ));
    });
  }
}

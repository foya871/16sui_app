import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bar/app_bar_view.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:years_old_16/components/no_more/no_data_sliver_grid.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/comic_video/comic_video_cell.dart';

import 'comic_video_station_more_page_controller.dart';

class ComicsVideoStationMorePage
    extends GetView<ComicVideoStationMorePageController> {
  const ComicsVideoStationMorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: controller.station.stationName,
      ),
      body: BaseRefreshSimpleWidget(
        controller,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(() {
            final data = controller.data;
            final dataInited = controller.dataInited;
            return NoDataSliverGrid.builder(
              noData: dataInited,
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 列数
                childAspectRatio: 174 / 145, // 宽高比
                mainAxisSpacing: 10.w, // 主轴间距
                crossAxisSpacing: 7.w, // 交叉轴间距
              ),
              itemBuilder: (context, index) =>
                  ComicVideoCell(model: data[index]),
            );
          })
        ],
      ).baseMarginHorizontal;
}

/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comic_video_station_more_page_controller.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-24 12:56:49
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:get/get.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/play/video_info_model.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../model/comic_video_station_model.dart';

const int _pageSize = 20;
const bool _useObs = true;

class ComicVideoStationMorePageController
    extends BaseRefreshSimpleController<VideoInfoModel> {
  late final ComicVideoStationModel station;
  @override
  void onInit() {
    super.onInit();
    station = Utils.asType<ComicVideoStationModel>(Get.arguments?['station'])!;
  }

  @override
  Future<List<VideoInfoModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.getVideoListByStationId(
      stationId: station.stationId,
      page: page,
      pageSize: _pageSize,
    );
  }

  @override
  bool noMoreChecker(List<VideoInfoModel> resp) => resp.length < _pageSize;

  @override
  bool get useObs => _useObs;
}

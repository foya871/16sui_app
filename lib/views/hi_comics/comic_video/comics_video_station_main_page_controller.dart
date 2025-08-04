/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comics_video_station_main_page_controller.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 21:03:13
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:get/get.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comic_video_station_model.dart';
import 'package:years_old_16/model/station_model.dart';

const _pageSize = 20;
const _useObs = true;

class ComicsVideoStationMainPageController
    extends BaseRefreshSimpleController<ComicVideoStationModel> {
  final int classifyId;
  final String classifyTitle;
  ComicsVideoStationMainPageController(
      {required this.classifyId, required this.classifyTitle});

  @override
  Future<List<ComicVideoStationModel>> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.getVideoStationList(
        classifyId: classifyId, page: page, pageSize: _pageSize);
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;

  @override
  bool get useObs => _useObs;
}

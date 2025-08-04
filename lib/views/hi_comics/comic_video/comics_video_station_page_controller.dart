/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comics_video_station_page_controller.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 21:03:13
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comic_video_station_model.dart';
import 'package:years_old_16/model/play/video_info_model.dart';
import 'package:years_old_16/model/station_model.dart';
import 'package:years_old_16/utils/enum.dart';

const _pageSize = 20;

class ComicsVideoStationPageController extends GetxController {
  final int tagsId;
  final String tagsTitle;
  ComicsVideoStationPageController(
      {required this.tagsId, required this.tagsTitle});

  final PagingController<int, VideoInfoModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
    _getVideoList(1);
  }

  Future<void> _getVideoList(int page) async {
    final newItems = await Api.queryCartoonList(
        tagsTitle: tagsTitle,
        page: page,
        pageSize: _pageSize,
        sortType: sortType.value.type);
    final isLastPage = newItems.length < _pageSize;
    if (isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      pagingController.appendPage(newItems, page + 1);
    }
  }

  // @override
  // Future<List<VideoInfoModel>> dataFetcher(int page,
  //     {required bool isRefresh}) {
  //   return Api.queryCartoonList(
  //       tagsTitle: tagsTitle,
  //       page: page,
  //       pageSize: _pageSize,
  //       sortType: sortType.value.type);
  // }

  var sortType = ComicVideoOrderType.all.obs;
  List<ComicVideoOrderType> sortTypes = ComicVideoOrderType.values;

  updateType(int index) {
    sortType.value = sortTypes[index];
    pagingController.refresh();
  }
}

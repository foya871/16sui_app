import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/search_video_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../model/comics/comics_book.dart';
import '../../../model/play/video_info_model.dart';
import '../../../model/search/search_comic_model.dart';
import '../../../model/search/search_result_model.dart';
import '../../../model/search/search_video_result_model.dart';

//动漫
class SearchResultDcomicController
    extends BaseRefreshSimpleController<VideoBaseModel>with GetTickerProviderStateMixin  {
  final service = Get.find<StorageService>();
  final _pageSize = 20;
  String keyWord = "";
  RxInt sortMark = 1.obs;
  var searchType = SearchType.comic;
  var videoTabs = ["全部", "人气", "最新", "收藏", "购买"].obs;
  late TabController tabController;
  //视频tab
  late TabController videoTabController;
  var videoTabIndex = 0.obs;
  @override
  bool get useObs => true;
  final PagingController<int, VideoInfoModel> pagingController =
  PagingController(firstPageKey: 1);
  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'];
    videoTabController = TabController(length: videoTabs.length, vsync: this);
    super.onInit();
  }

  @override
  onReady() {
    super.onReady();
    startToSearch(keyWord);
  }

  startToSearch(String key) {
    if (key.isEmpty) {
      return;
    }
    keyWord = key;
    onRefresh();
  }

  Future<List<VideoBaseModel>?> getSearchResult({
    required int page,
  }) async {
    var resultModel = await Api.searchKey(
      searchType: 7,
      searchWord: keyWord,
      page: page,
      sortMark: sortMark.value,
      pageSize: _pageSize,
    );
    debugPrint("resultModel?.comicsList = ${resultModel?.comicsList}");
    return resultModel?.videoList ?? [];
  }

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getSearchResult(page: page);
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) {
    return resp.length < _pageSize;
  }
  //0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  void setSortMark(int value) {
    if (value == 0) {
      sortMark.value = 0;
    } else if (value == 1) {
      sortMark.value = 2;
    } else if (value == 2) {
     sortMark.value = 1;
    } else if (value == 3) {
      sortMark.value = 4;
    } else if (value == 4) {
      sortMark.value = 5;
    } else {
      sortMark.value = -1;
    }
    refresh();
  }
}

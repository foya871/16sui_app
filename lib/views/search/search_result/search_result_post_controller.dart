import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/search/search_post_model.dart';
import 'package:years_old_16/model/search_video_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../model/community/community_model.dart';
import '../../../model/search/same_city_model.dart';
import '../../../model/search/search_result_model.dart';
import '../../../model/search/search_video_result_model.dart';

class SearchResultPostController
    extends BaseRefreshSimpleController<CommunityModel>
    with GetTickerProviderStateMixin {
  final service = Get.find<StorageService>();
  final _pageSize = 20;
  String keyWord = "";

  var videoTabs = ["全部", "最热", "最新"].obs;
  var videoTabIndex = 0.obs;
  var searchType = SearchType.post;
  late TabController tabController = TabController(length: 3, vsync: this);

  //  ///sortMark 排序：0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  RxInt sortMark = 0.obs;

  @override
  bool get useObs => true;

  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'];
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

  Future<List<CommunityModel>?> getSearchResult({
    required int page,
  }) async {
    var resultModel = await Api.searchKey(
      searchType: 2,
      sortMark: sortMark.value,
      searchWord: keyWord,
      page: page,
      pageSize: _pageSize,
    );
    debugPrint("resultModel?.dynamicList = ${resultModel?.dynamicList}");
    return resultModel?.dynamicList ?? [];
  }

  @override
  Future<List<CommunityModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getSearchResult(page: page);
  }

  @override
  bool noMoreChecker(List<CommunityModel> resp) {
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
    } else {
      sortMark.value = 0;
    }
    refresh();
  }
}

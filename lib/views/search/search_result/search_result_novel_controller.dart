import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/services/storage_service.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../model/novel/novel_model.dart';

//小说
class SearchResultNovelController
    extends BaseRefreshSimpleController<NovelModel>
    with GetTickerProviderStateMixin {
  final service = Get.find<StorageService>();
  final _pageSize = 20;
  String keyWord = "";

  var videoTabs = ["全部", "人气", "最新", "收藏", "购买", "有声"].obs;
  var videoTabIndex = 0.obs;
  late TabController tabController = TabController(length: 6, vsync: this);

  var sortMark = 0;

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

  Future<List<NovelModel>?> getSearchResult({
    required int page,
  }) async {
    var resultModel = await Api.searchKey(
      searchType: 6,
      sortMark: sortMark == 0 ? null : sortMark,
      searchWord: keyWord,
      page: page,
      pageSize: _pageSize,
      fictionType: videoTabIndex.value == 5 ? 2 : 1,
    );
    debugPrint("resultModel?.dynamicList = ${resultModel?.dynamicList}");
    return resultModel?.fictionList ?? [];
  }

  @override
  Future<List<NovelModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return getSearchResult(page: page);
  }

  @override
  bool noMoreChecker(List<NovelModel> resp) {
    return resp.length < _pageSize;
  }

//0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  //  var videoTabs = ["全部", "人气", "最新", "收藏", "购买", "有声"].obs;
  void setSortMark(int value) {
    videoTabIndex.value = value;
    if (value == 0) {
      sortMark = 0;
    } else if (value == 1) {
      sortMark = 2;
    } else if (value == 2) {
      sortMark = 1;
    } else if (value == 3) {
      sortMark = 4;
    } else if (value == 4) {
      sortMark = 5;
    } else {
      sortMark = 0;
    }
    refresh();
  }
}

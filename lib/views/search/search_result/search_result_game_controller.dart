import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/enum.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../model/adult/adult_game_list_item_model.dart';
import '../../../model/novel/novel_model.dart';

//游戏
class SearchResultGameController extends BaseRefreshSimpleController<AdultGameListItemModel>
    with GetTickerProviderStateMixin {
  final service = Get.find<StorageService>();
  final _pageSize = 20;
  String keyWord = "";

  var videoTabs = ["全部", "收藏", "解锁"].obs;
  var videoTabIndex = 0.obs;
  var searchType = SearchType.post;
  late TabController tabController = TabController(length: 6, vsync: this);

  int sortMark = 0;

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

  Future<List<AdultGameListItemModel>?> getSearchResult({
    required int page,
  }) async {
    var resultModel = await Api.searchKey(
      searchType: 8,
      sortMark: sortMark,
      searchWord: keyWord,
      page: page,
      pageSize: _pageSize,
    );
    debugPrint("resultModel?.dynamicList = ${resultModel?.dynamicList}");
    return resultModel?.adultGameRes ?? [];
  }

  @override
  Future<List<AdultGameListItemModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return getSearchResult(page: page);
  }

  @override
  bool noMoreChecker(List<AdultGameListItemModel> resp) {
    return resp.length < _pageSize;
  }
//  /0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  void setSortMark(int value) {
    if (value == 0) {
      sortMark = 0;
    } else if (value == 1) {
      sortMark = 4;
    } else if (value == 2) {
      sortMark = 5;
    } else {
      sortMark =0;
    }
    refresh();
  }
}

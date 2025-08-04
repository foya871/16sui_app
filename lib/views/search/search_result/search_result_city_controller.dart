
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/enum.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../model/search/same_city_model.dart';

class SearchResultCityController
    extends BaseRefreshSimpleController<SameCityModel>
    with GetTickerProviderStateMixin {
  final service = Get.find<StorageService>();
  final _pageSize = 20;
  String keyWord = "";
  var videoTabs = ["全部", "最新上架", "最多解锁", "最多喜欢"].obs;
  var searchType = SearchType.city;
  var videoTabIndex = 0.obs;
  late TabController tabController = TabController(length: 4, vsync: this);

  RxInt sortMark =0.obs;

  @override
  bool get useObs => true;

  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'] ?? '';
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

  Future<List<SameCityModel>?> getSearchResult({
    required int page,
  }) async {
    var resultModel = await Api.searchKey(
      searchType: 3,
      searchWord: keyWord,
      page: page,
      sortMark: sortMark.value,
      pageSize: 5,
    );
    debugPrint("resultModel?.meetUserList = ${resultModel?.meetUserList}");
    return resultModel?.meetUserList ?? [];
  }

  @override
  Future<List<SameCityModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getSearchResult(page: page);
  }

  @override
  bool noMoreChecker(List<SameCityModel> resp) {
    return resp.length < _pageSize;
  }
  //0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  //var videoTabs = ["全部", "最新上架", "最多解锁", "最多喜欢"].obs;
  void setSortMark(int value) {
    if (value == 0) {
      sortMark.value = 0;
    } else if (value == 1) {
      sortMark.value = 1;
    } else if (value == 2) {
      sortMark.value = 5;
    } else if (value == 3) {
      sortMark.value = 3;
    }  else {
      sortMark.value = 0;
    }
    refresh();
  }
}

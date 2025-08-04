import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';

const int _pageSize = 20;
const bool _useObs = true;

class ComicTagListController extends BaseRefreshSimpleController<VideoBaseModel>
    with GetTickerProviderStateMixin {
  late final String tag;
  late TabController tabController;
  var videoTabs = ["最热", "最新", "购买", "收藏"].obs;
  var videoTabIndex = 0.obs;

  //  //0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  RxInt sortMark = 2.obs;

  @override
  void onInit() {
    super.onInit();
    tag = Get.arguments['tag'];
    tabController = TabController(length: 4, vsync: this);
  }

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.queryCartoonListByTag(
      tagsTitle: tag,
      sortType: sortMark.value,
      page: page,
      pageSize: _pageSize,
    );
  }

  //0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  void setSortMark(int value) {
    if (value == 0) {
      sortMark.value = 2;
    } else if (value == 1) {
      sortMark.value = 1;
    } else if (value == 2) {
      sortMark.value = 4;
    } else if (value == 3) {
      sortMark.value = 3;
    } else {
      sortMark.value = -1;
    }
    refresh();
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  bool get useObs => _useObs;
}

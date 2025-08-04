import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/classify/classify_models.dart';
import 'package:years_old_16/model/tag/tags_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/utils/utils.dart';

const _useObs = true;
const _pageSize = 60;

class TagVideosPageController
    extends BaseRefreshSimpleController<VideoBaseModel>
    with GetTickerProviderStateMixin {
  late final ClassifyModel? classify;
  late final TagsModel tag;
  late final bool? short;
  var videoTabs = ["最热", "最新", "最多购买", "最多收藏"].obs;
  late TabController tabController;
  var videoTabIndex = 0.obs;

  @override
  bool get useObs => _useObs;

 // 1-最新 2-最热 3-购买 4-收藏
  RxInt sortMark = 2.obs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByTasg(
      classifyId: classify?.classifyId,
      page: page,
      pageSize: _pageSize,
      tagTitle: tag.tagsTitle,
      sortType: sortMark.value,
    );
  }

  @override
  bool noMoreChecker(List<VideoBaseModel> resp) => resp.length < _pageSize;

  @override
  void onInit() {
    tabController = TabController(length: 4, vsync: this);
    classify = Utils.asType<ClassifyModel>(Get.arguments?['classify']);
    tag = Utils.asType<TagsModel>(Get.arguments?['tag'])!;
    short = Utils.asType<bool>(Get.arguments?['short']);
    super.onInit();
  }
//最热", "最新", "最多购买", "最多收藏
  //1-最新 2-最热 3-购买 4-收藏
  void setSortMark(int value) {
    if (value == 0) {
      sortMark.value = 2;
    } else if (value == 1) {
      sortMark.value = 1;
    } else if (value == 2) {
      sortMark.value = 3;
    } else if (value == 3) {
      sortMark.value = 4;
    } else {
      sortMark.value = -1;
    }
    refresh();
  }
}

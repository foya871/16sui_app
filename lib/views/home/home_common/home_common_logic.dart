import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/video_base_model.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../http/api/api.dart';
import '../../../model/classify/classify_models.dart';
import '../../../model/community/video_label_model.dart';
import '../../../model/home_ann_modle.dart';
import 'home_common_state.dart';

class HomeCommonLogic extends GetxController with GetTickerProviderStateMixin {
  final HomeCommonState state = HomeCommonState();
  late TabController tabController;
  final ClassifyModel model;
  HomeCommonLogic({required this.model});
  RxList<HomeAnnModle> list = <HomeAnnModle>[].obs;
  RxList<VideoLabelModel> tags = <VideoLabelModel>[].obs;

  RxInt noticeH = 38.obs;

  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  bool request = false;

  ///1-最新 2-本周最热 3-最多观看 4-推荐
  var _sorType = 1;
  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: state.tabs.length, vsync: this);
    pageController.addPageRequestListener((page) {
      _loadData(page);
    });
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        _sorType = tabController.index + 1;
        pageController.refresh();
      }
    });
    _fetchTags();
  }

  void _fetchTags() async {
    final resp = await httpInstance.get(
      url: "video/getTagsByClassify",
      queryMap: {
        "classifyTitle": model.classifyTitle,
      },
      complete: VideoLabelModel.fromJson,
    );
    if (resp != null) {
      tags.addAll(resp);
    }
  }

  final _pageSize = 30;

  void _loadData(int pageKey) async {
    if (request) return;
    request = true;
    final result = await Api.fetchVideoByClassify(
      classifyTitle: model.classifyTitle,
      page: pageKey,
      pageSize: _pageSize,
      sortType: _sorType,
    );
    request = false;
    if (result != null) {
      List<VideoBaseModel> arr = result;
      final gap =
          AdUtils().getInsertInterval(AdApiType.TWO_COLUMN_WATERFALL_VERTICAL);
      if (gap > 0) {
        arr.forEachIndexed((index, e) {
          if (index != 0 && (index + 1) % gap == 0) {
            var model = VideoBaseModel.ad();
            model.ad =
                AdUtils().getAdInfo(AdApiType.ONE_COLUMN_WATERFALL_VERTICAL);
            arr.insert(
              index + 1,
              model,
            );
          }
        });
      }
      final isLastPage = result.length < _pageSize;
      if (isLastPage) {
        pageController.appendLastPage(arr);
      } else {
        final nextPageKey = pageKey + 1;
        pageController.appendPage(arr, nextPageKey as int?);
      }
      update();
    }
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    pageController.dispose();
    tabController.dispose();
    super.onClose();
  }
}

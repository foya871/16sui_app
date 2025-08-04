import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/http/api/api.dart';

class LikePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  EasyRefreshController refreshController = EasyRefreshController();
  final List<Tuple2<String, int>> tabs = const [
    Tuple2('视频', 1),
    Tuple2('帖子', 2),
    Tuple2('动漫', 3),
  ];

  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };
  final Map<int, int> pageIndexMap = {
    1: 1,
    2: 1,
    3: 1,
  };

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required int tabIndex, required bool isRefresh}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Api.getLikes(type: tabIndex, page: pageIndexMap[tabIndex]!)
        .then((response) {
      if (response.isNotEmpty) {
        pagingControllers[tabIndex]!
            .appendPage(response, pageIndexMap[tabIndex]!);
        pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
      } else {
        pagingControllers[tabIndex]!.appendLastPage([]);
        if (!isRefresh) {
          refreshController.finishLoad(IndicatorResult.noMore);
        }
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}

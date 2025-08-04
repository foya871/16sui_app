import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/http/api/api.dart';

class PurchasePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('视频', 1),
    Tuple2('帖子', 2),
    Tuple2('漫画', 3),
    Tuple2('小说', 5),
    Tuple2('外围楼凤', 6),
    Tuple2('成人游戏', 7),
  ];

  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
    6: PagingController(firstPageKey: 1),
    7: PagingController(firstPageKey: 1),
  };
  final Map<int, int> pageIndexMap = {
    1: 1,
    2: 1,
    3: 1,
    5: 1,
    6: 1,
    7: 1,
  };
  String lastIdNovel = '';

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  /// 获取指定 tab 页数据
  void getHttpData({required int tabIndex, bool isRefresh = false}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
      if (tabIndex == 5) lastIdNovel = '';
    }
    Api.getPurchases(
            type: tabIndex,
            page: pageIndexMap[tabIndex]!,
            lastId: tabIndex == 5 ? lastIdNovel : '')
        .then((response) {
      if (response.isNotEmpty) {
        pagingControllers[tabIndex]!
            .appendPage(response, pageIndexMap[tabIndex]!);
        pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
        if (tabIndex == 5) {
          lastIdNovel = response.last.id.toString();
        }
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

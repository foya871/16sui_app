import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/http/api/api.dart';

class HistoryPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('视频', 1),
    Tuple2('帖子', 2),
    Tuple2('漫画', 3),
    Tuple2('动漫', 7),
    Tuple2('小说', 5),
    Tuple2('外围楼凤', 4),
    Tuple2('成人游戏', 6),
  ];

  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
    6: PagingController(firstPageKey: 1),
    7: PagingController(firstPageKey: 1),
  };
  final Map<int, int> pageIndexMap = {
    1: 1,
    2: 1,
    3: 1,
    4: 1,
    5: 1,
    6: 1,
    7: 1,
  };

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    if (Get.arguments?['index'] != null) {
      var index = Get.arguments?['index'];
      tabController.index = index;
    }
  }

  /// 获取指定 tab 页数据
  void getHttpData({required int tabIndex, bool isRefresh = false}) {
    if (isRefresh) {
      pageIndexMap[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }
    Map<String, dynamic> requestParams = {
      'sign': tabIndex == 7 ? 1 : tabIndex,
      if (tabIndex == 1 || tabIndex == 7) 'mark': tabIndex == 1 ? 1 : 2,
      'page': pageIndexMap[tabIndex]!,
      'pageSize': 30,
    };
    Api.getWatchHistory(requestParams: requestParams).then((response) {
      if (response != null) {
        List<dynamic> dataList;
        if (tabIndex == 2) {
          dataList = response.dynamicList ?? [];
        } else if (tabIndex == 3) {
          dataList = response.comicsList ?? [];
        } else if (tabIndex == 4) {
          dataList = response.meetUserList ?? [];
        } else if (tabIndex == 5) {
          dataList = response.fictionBrowseHistories ?? [];
        } else if (tabIndex == 6) {
          dataList = response.adultGameHistories ?? [];
        } else {
          dataList = response.videoList ?? [];
        }
        if (dataList.isNotEmpty) {
          pagingControllers[tabIndex]!
              .appendPage(dataList, pageIndexMap[tabIndex]!);
          pageIndexMap[tabIndex] = pageIndexMap[tabIndex]! + 1;
        } else {
          pagingControllers[tabIndex]!.appendLastPage([]);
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

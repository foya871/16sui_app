import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/http/api/api.dart';

import '../../../../model/mine/check_in_gift_model.dart';
import '../../../../model/mine/reward_detail_model.dart';
import '../lottery_page_controller.dart';

class LotteryRecordPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();
  Map<int, PagingController<int, RewardDetailModel>> pagingController = {
    0: PagingController(firstPageKey: 1),
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
  };

  Map<int, int> pageIndex = {
    0: 1,
    1: 1,
    2: 1,
  };

  final lotteryController = Get.find<LotteryPageController>();

  late TabController tabController;

  final List<Tuple2<String, List<int>>> tabs = const [
    Tuple2('全部', [2, 3]),
    Tuple2('收入', [1]),
    Tuple2('支出', [4]),
  ];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  getHttpData({required int tabIndex, required bool isRefresh}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingController[tabIndex]!.refresh();
    }
    final type = tabs[tabIndex].item2;
    Api.getAllRewardDetail(page: pageIndex[tabIndex]!, type: type)
        .then((response) {
      if (response.isNotEmpty) {
        pagingController[tabIndex]!.appendPage(response, pageIndex[tabIndex]!);
        pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      } else {
        pagingController[tabIndex]!.appendLastPage([]);
      }
    });
  }

  String getGiftToString(List<CheckInGiftModel> gift) {
    if (gift.isEmpty) {
      return "领取成功";
    }
    StringBuffer sb = StringBuffer();
    for (var element in gift) {
      sb.write(
          "${(element.giftNum ?? 0) > 0 ? '+${(element.giftNum ?? 0)}' : (element.giftNum ?? 0)} ${element.giftName}\t");
    }
    return sb.toString().trim();
  }
}

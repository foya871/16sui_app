import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/services/user_service.dart';

class PublishPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  final EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;

  final List<Tuple2<String, int>> tabs = const [
    Tuple2('审核通过', 2),
    Tuple2('审核中', 1),
    Tuple2('审核拒绝', 3),
  ];

  final Map<int, PagingController<int, CommunityModel>> pagingControllers = {
    2: PagingController(firstPageKey: 1),
    1: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndexMap = {
    2: 1,
    1: 1,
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

  getHttpData({required int status, required bool isRefresh}) {
    if (isRefresh) {
      pageIndexMap[status] = 1;
      pagingControllers[status]!.refresh();
    }
    Api.getUserDynamicLists(
      userId: userService.user.userId ?? 0,
      page: pageIndexMap[status]!,
      status: status,
    ).then((response) {
      if (response.isNotEmpty) {
        pagingControllers[status]!.appendPage(
          response,
          pageIndexMap[status]!,
        );
        pageIndexMap[status] = pageIndexMap[status]! + 1;
      } else {
        pagingControllers[status]!.appendLastPage([]);
      }
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}

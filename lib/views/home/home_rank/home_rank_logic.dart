import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../http/api/api.dart';
import '../../../model/play/video_info_model.dart';
import '../../../utils/consts.dart';

const _useObs = true;
const _pageSize = 60;
const _cycleTypeDaily = 1; // 日
const _cycleTypeWeekly = 2; // 周
const _cycleTypeMonthly = 3; // 月
const _cycleTypeTotal = -1; // 总
const _sortTypeMostPlayed = 2; // 播放最多

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoInfoModel> {
  final int cycleType;
  _DataKeeper({required this.cycleType});

  bool _isRankingApi(int cycleType) => cycleType != _cycleTypeTotal;

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoInfoModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      _isRankingApi(cycleType)
          ? Api.getVideoRanking(cycleType)
          : Api.queryVideoByNewClassify(
              page: page,
              pageSize: _pageSize,
              sortType: _sortTypeMostPlayed,
            );

  @override
  bool noMoreChecker(List<VideoInfoModel> resp) =>
      _isRankingApi(cycleType) ? true : resp.length < _pageSize;
}

class HomeRankLogic extends BaseRefreshShareTabController
    with GetSingleTickerProviderStateMixin {
  HomeRankLogic() : super(enableJump: false);

  final tabs = ['日榜', "周榜", "月榜", "总榜"];
  static const tabIndexDaily = 0;
  static const tabIndexWeekly = 1;
  static const tabIndexMonthly = 2;
  static const tabIndexTotal = 3;

  final recommendList = <VideoInfoModel>[].obs;
  late final TabController tabController;

  int get currentTabIndex => (currentTabKey as BaseRefreshTabIndexKey).index;

  int _getCycleTypeByTabIndex(int tabIndex) => switch (tabIndex) {
        tabIndexDaily => _cycleTypeDaily,
        tabIndexWeekly => _cycleTypeWeekly,
        tabIndexMonthly => _cycleTypeMonthly,
        tabIndexTotal => _cycleTypeTotal,
        _ => throw Exception('Invalid tab index: $tabIndex'),
      };

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(cycleType: _getCycleTypeByTabIndex(key.index));
  }

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final recommendFuture = Api.getVideoRecommendedForYouInHome(
      page: Consts.pageFirst,
      pageSize: 10,
    );
    final dataFuture = super.onRefresh(checkNoMore);
    final recommend = await recommendFuture;
    if (recommend != null) {
      recommendList.assignAll(recommend);
    }
    return dataFuture;
  }

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    currentTabKey = BaseRefreshTabIndexKey(tabController.index);
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}

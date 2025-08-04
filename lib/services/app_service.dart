/*
 * @Author: wangdazhuang
 * @Date: 2025-03-11 17:00:58
 * @LastEditTime: 2025-03-15 11:48:20
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/services/app_service.dart
 */
import 'dart:async';

import 'package:get/get.dart';
import 'package:years_old_16/model/announcement/home_activity.dart';

import '../http/api/api.dart';
import '../http/service/api_service.dart';
import '../model/activity/activity_model.dart';
import '../model/classify/classify_models.dart';
import '../model/deduct/deduct_models.dart';
import '../model/home_ann_modle.dart';
import 'user_service.dart';

class AppService extends GetxService {
  // 暂时没有提供obs, 手动update, 有需要再改
  final shiPinTabs = <ClassifyModel>[];

  ActivityModel? fixedAd;
  ClassifyModel? forbiddenClassify;

  bool get hasForbidden => forbiddenClassify != null;

  // 暂时没有提供obs, 手动update, 有需要再改
  DeductTypeModel? deducts;

  RxList<String> searchTitles = <String>[].obs;

  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  // 短视频页面是否展示广告，全局生效，直至重启
  final _shortShowAd = true.obs;

  void hideShortAd() => _shortShowAd.value = false;

  bool get shortShowAd => !Get.find<UserService>().isVIP && _shortShowAd.value;

  RxList<HomeAnnModle> annHome = <HomeAnnModle>[].obs;
  RxList<HomeAnnModle> annOther = <HomeAnnModle>[].obs;

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      _updateClassifyTabs(),
      _scrollSearchTitle(),
      _fetchFixedAd(),
      fetchAnnList(prompt: false),
      fetchAnnList(prompt: true),
    ]).then((_) {
      if (shiPinTabs.isEmpty) {
        networkInitCompleter.complete(false);
      } else {
        networkInitCompleter.complete(true);
      }
    }).onError((err, stack) {
      networkInitCompleter.complete(false);
    });
    return networkInitCompleter.future;
  }

  Future<bool> _updateClassifyTabs() async {
    final shiPinClassify = await Api.fetchShiPinClasifyList();
    if (shiPinClassify != null) {
      shiPinTabs.assignAll(shiPinClassify.where((e) => !e.isForbidden));
      forbiddenClassify = shiPinClassify.firstWhereOrNull((e) => e.isForbidden);
    }
    return true;
  }

  Future<void> _fetchFixedAd() async {
    /// 弹窗广告
    //活动 +弹窗广告
    final activityRspModel = await httpInstance.get<HomeActivityModel>(
        url: 'activity/indexActs', complete: HomeActivityModel.fromJson);
    if (activityRspModel != null && activityRspModel is HomeActivityModel) {
      final activity = activityRspModel.act;
      if (activity != null) {
        fixedAd = activity;
      }
    }
  }

  Future<void> _scrollSearchTitle() async {
    final res = await Api.getScrollTitleList();
    searchTitles.value = res.map((e) => e.title ?? "").toList();
    searchTitles.refresh();
  }

  /// 获取公告列表
  Future<void> fetchAnnList({required bool prompt}) async {
    final response = await Api.fetchHomeAnnList(prompt: prompt);
    if (response.isNotEmpty) {
      if (prompt) {
        annOther.assignAll(response);
      } else {
        annHome.assignAll(response);
      }
    }
  }
}

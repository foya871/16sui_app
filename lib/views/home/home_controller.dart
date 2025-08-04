/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-06-25 18:49:21
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/home/home_controller.dart
 */
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/services/app_service.dart';
import '../../../event_bus/event_bus.dart';

import '../../http/api/api.dart';
import '../../model/classify/classify_models.dart';
import 'home_common/home_common_logic.dart';

class HomePageController extends GetxController
    with GetTickerProviderStateMixin {
  final bool? forbidden;
  HomePageController({this.forbidden});
  var videoTabIndex = 0.obs;
  static const homeTag = "home";
  static const forbiddenTag = 'forbidden';
  static const fixedRank = '榜单';

  final tabInitIndex = 0.obs;

  var stations = RxList<ClassifyModel>.empty(growable: true);

  List<String> get hotSearchList => Get.find<AppService>().searchTitles.value;
  late TabController tabController;
  StreamSubscription? classifyChangeSubs;

  final siteDomain = ''.obs;

  void changeTab(int index) {
    tabInitIndex.value = index;
  }

  @override
  void onInit() {
    final tab = Get.parameters['home_tab_index'] ?? '0';
    tabInitIndex.value = int.parse(tab);
    classifyChangeSubs = EventBusInst.listen<EditClassifyEvent>((value) {
      _initStationList();
    });

    _initStationList();
    super.onInit();
  }

  @override
  void onClose() {
    classifyChangeSubs?.cancel();
    super.onClose();
  }

  int get _type => forbidden == true ? 2 : 1;

  _initStationList() async {
    final res = await Api.fetchAllClassifyList(sign: 2, type: _type);
    if (res != null) {
      stations.clear();
      if (forbidden == false) {
        stations.add(
          ClassifyModel.fromJson(
            {"classifyTitle": HomePageController.fixedRank},
          ),
        );
      }
      stations.addAll(res);
      tabController = TabController(
          length: stations.length,
          vsync: this,
          initialIndex: res.length > 1 ? 1 : 0);
      if (stations.isNotEmpty) {
        for (var e in stations) {
          Get.lazyPut<HomeCommonLogic>(
            () => HomeCommonLogic(model: e),
            tag: e.classifyTitle,
            fenix: true,
          );
          // Get.put(HomeCommonLogic(model: e), tag: e.classifyTitle);
        }
      }
    }
  }
}

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

class NovelRankTabController extends GetxController
    with GetTickerProviderStateMixin {
  List<NovelRankType> get tabs => NovelRankType.noAll();

  late TabController tabController;

  late RxInt tabIndex;

  @override
  void onInit() {
    super.onInit();
    tabIndex = 0.obs;
    tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void onReady() {
    super.onReady();
    tabController.addStableListener((index) {
      tabIndex.value = index;
    });
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RewardRankingPageController extends GetxController
    with GetTickerProviderStateMixin{

  final RxInt tabIndex = 0.obs;
  late TabController tabController = TabController(length: 3, vsync: this);

  @override
  void onInit() {
    super.onInit();
    tabController.addListener(() {
      tabIndex.value = tabController.index;
    });
    tabController.index = tabIndex.value;
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }
}
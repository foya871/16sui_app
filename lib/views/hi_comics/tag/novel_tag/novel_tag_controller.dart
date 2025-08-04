import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../utils/enum.dart';

class NovelTagController extends GetxController
    with GetTickerProviderStateMixin {
  String get tagTitle => Get.arguments?['title'];

  int get tagId => Get.arguments?['tagId'];

  List<ComicOrderType> get tabs => ComicOrderType.noAll();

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

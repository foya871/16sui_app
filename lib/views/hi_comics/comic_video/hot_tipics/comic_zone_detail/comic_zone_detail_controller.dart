import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../comic_zone_model.dart';

class ComicZoneDetailController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final ComicZoneModel model;
  final List<String> menuList = ['全部', '人气', '最新', '收藏', '购买'];
  late final TabController tabController;
  RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    model = Get.arguments['model'] as ComicZoneModel;
    tabController = TabController(length: menuList.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        currentIndex.value = tabController.index;
      }
    });
  }
}

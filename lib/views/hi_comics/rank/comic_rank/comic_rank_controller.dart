import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComicRankController extends GetxController
    with GetTickerProviderStateMixin{
  late TabController tabController =  TabController(length: tabs.length, vsync: this);
  List<String> get  tabs => ['漫画榜','小说榜'];

  @override
  void onInit() {
    super.onInit();
    var index = Get.arguments?['index'];
    if (index != null) {
      tabController.index = index;
    }
  }
}



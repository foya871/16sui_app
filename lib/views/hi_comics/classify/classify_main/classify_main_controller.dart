import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/routes/routes.dart';

class ClassifyMainController extends GetxController   with GetTickerProviderStateMixin{
  late TabController tabController =  TabController(length: tabs.length, vsync: this);
  List<String> get  tabs => ['漫画','小说'];

  @override
  void onInit() {
    super.onInit();
    var index = Get.arguments?['index'];
    if (index != null) {
      tabController.index = index;
    }
  }

  void toSearch() {
    Get.toNamed(Routes.search);
  }
}

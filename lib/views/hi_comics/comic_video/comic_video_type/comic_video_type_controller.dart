import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ComicVideoTypeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  String type = '金币精选';
  late TabController tabController;
  final videoTabs = ["全部", "人气", "最新", "收藏", "购买"];
  var videoTabIndex = 0.obs;
  int videoType = 0; // 0-普通视频 1-VIP视频 2-付费视频

  @override
  void onInit() {
    super.onInit();
    type = Get.arguments['type'];
    if (type == '金币精选') {
      videoType = 2;
    } else if (type == '会员专享') {
      videoType = 1;
    } else {
      videoType = 0;
    }
    tabController = TabController(length: videoTabs.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        videoTabIndex.value = tabController.index;
      }
    });
  }

  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
  }
}

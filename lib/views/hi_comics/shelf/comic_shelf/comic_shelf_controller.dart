import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/shelf/comic_shelf_child/comic_shelf_child_controller.dart';
import 'package:years_old_16/views/hi_comics/shelf/novel_shelf_child/novel_shelf_child_controller.dart';

import '../../../../utils/enum.dart';

class BookShelfController extends GetxController
    with GetTickerProviderStateMixin {
  List<BookShelf> get tabs => BookShelf.values;

  var editMode = false.obs;

  late TabController tabController =
      TabController(length: tabs.length, vsync: this);
  var tabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    var index = Get.arguments?['index'];
    if (index != null) {
      tabController.index = index;
      tabIndex.value = index;
    }
  }

  void enterEditMode() {
    editMode.value = true;
  }

  void exitEditMode(bool isCancel) {
    editMode.value = false;
    if (isCancel) {
      Get.find<ComicShelfChildController>().cancelSelected();
      Get.find<NovelShelfChildController>().cancelSelected();
    } else {
      Get.find<ComicShelfChildController>().onRemoveComic();
      Get.find<NovelShelfChildController>().onRemoveNovels();
    }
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

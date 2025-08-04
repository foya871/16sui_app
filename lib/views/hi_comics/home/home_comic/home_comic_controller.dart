import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../model/comics/comics_classify.dart';
import '../../../../model/comics/comics_tag.dart';

class HomeComicController extends GetxController
    with GetTickerProviderStateMixin {
  TabController? tabController;
  List<ComicsTagModel> tabs = [];
  var tabIndex = 0.obs;

  PageController? pageController;
  @override
  void onInit() {
    if (kIsWeb) {
      pageController = PageController(initialPage: tabIndex.value);
    }
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    requestTags();
  }

  void toBookShelf() {
    Get.toNamed(Routes.bookshelf);
  }

  void toRank() {
    Get.toNamed(Routes.comicRanks);
  }

  void toCollection() {
    Get.toNamed(Routes.comicCollection);
  }

  void toCompletion() {
    Get.toNamed(Routes.comicEnd);
  }

  void toClassify() {
    Get.toNamed(Routes.comicClassify);
  }

  void requestTags() async {
    var list = await Api.getComicTagList();

    tabs.clear();
    tabs.add(ComicsTagModel(title: "推荐"));
    tabs.addAll(list);

    tabController = TabController(
        length: tabs.length, vsync: this, initialIndex: tabIndex.value);
    tabController?.addStableListener((index) {
      tabIndex.value = index;
    });
    update();
  }

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }
}

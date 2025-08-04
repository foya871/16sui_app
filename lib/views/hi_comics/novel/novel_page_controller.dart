import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../http/api/api.dart';
import '../../../model/comics/comics_classify.dart';
import '../../../model/novel/novel_classify_model.dart';
import '../../../model/novel/novel_tag_model.dart';
import '../../../routes/routes.dart';

class NovelPageController extends GetxController
    with GetTickerProviderStateMixin {
  TabController? tabController;
  List<NovelTagModel> tabs = [];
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
    Get.toNovelSecondPage(pageName: NovelSecond.shelf);
  }

  void toRank() {
    Get.toNovelSecondPage(pageName: NovelSecond.rank);
  }

  void toCompletion() {
    Get.toNovelSecondPage(pageName: NovelSecond.end);
  }

  void toClassify() {
    Get.toNovelSecondPage(pageName: NovelSecond.classify);
  }

  void requestTags() async {
    var list = await Api.getNovelTags();

    tabs.clear();
    tabs.add(NovelTagModel(title: "推荐",tagId: 0));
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

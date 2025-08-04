import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../model/adult/adult_game_model.dart';
import '../../../../model/comics/comics_classify.dart';

class HomeAdultgameController extends GetxController
    with GetTickerProviderStateMixin {
  TabController? tabController;
  List<AdultGameModel> tabs = [];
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
    requestClassify();
  }

  void toBookShelf() {
    Get.toNamed(Routes.bookshelf);
  }

  void toRank() {
    Get.toNamed(Routes.comicRanks);
  }

  void toCollection() {}

  void toCompletion() {}

  void toClassify() {}

  void requestClassify() async {
    var list = await Api.getAdultGameClassList();

    tabs.clear();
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

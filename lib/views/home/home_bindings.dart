import 'package:get/get.dart';

import 'home_controller.dart';
import 'home_rank/home_rank_logic.dart';

class HomePageBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeRankLogic());

    ///首页
    Get.lazyPut<HomePageController>(() => HomePageController(forbidden: false),
        tag: HomePageController.homeTag);

    ///禁区
    Get.lazyPut<HomePageController>(() => HomePageController(forbidden: true),
        tag: HomePageController.forbiddenTag);
  }
}

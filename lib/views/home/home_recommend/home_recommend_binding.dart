import 'package:get/get.dart';

import 'home_recommend_logic.dart';

class HomeRecommendBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeRecommendLogic());
  }
}

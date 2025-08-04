import 'package:get/get.dart';

import 'custom_category_logic.dart';

class CustomCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CustomCategoryLogic());
  }
}

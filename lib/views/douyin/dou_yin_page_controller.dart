import 'package:get/get.dart';
import 'package:years_old_16/utils/utils.dart';

class DouYinPageController extends GetxController {
  late final int? initDynamicId;
  @override
  void onInit() {
    super.onInit();
    initDynamicId = Utils.asType<int>(Get.arguments?['initDynamicId']);
  }
}

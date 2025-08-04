import 'package:get/get.dart';

import 'dou_yin_page_controller.dart';
import 'short_video_player/short_video_player_page_bindings.dart';

class DouYinPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DouYinPageController());
    ShortVideoPlayerPageBindings().dependencies();
  }
}

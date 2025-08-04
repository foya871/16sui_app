import 'package:get/get.dart';

import 'common/short_v_p_cell_controller.dart';
import 'short_video_player_page_controller.dart';

class ShortVideoPlayerPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.create(() => ShortVideoPlayerPageController());
    Get.create(() => ShortVPCellController());
  }
}

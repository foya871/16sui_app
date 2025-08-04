import 'package:get/get.dart';
import 'package:years_old_16/views/videotag/controllers/tag_videos_page_controller.dart';

class TagVideosPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TagVideosPageController());
  }
}

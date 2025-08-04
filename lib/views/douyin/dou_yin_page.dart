import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'dou_yin_page_controller.dart';
import 'short_video_player/short_video_player_page.dart';

class DouYinPage extends GetView<DouYinPageController> {
  const DouYinPage({super.key});
  @override
  Widget build(BuildContext context) =>
      ShortVideoPlayerPage.remote(initDynamicId: controller.initDynamicId);
}

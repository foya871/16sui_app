import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';

abstract class PlayerUtils {
  ///
  static bool isLand() =>
      MediaQuery.of(Get.context!).orientation == Orientation.landscape;

  ///进入全屏横屏
  static Future<void> enter2Land() =>
      SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeRight]);

  ///返回竖屏幕
  static Future<void> return2Por() =>
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  ///Full
  static Future<void> enter2Full(BuildContext context) =>
      enterFullscreen(context);

  static Future<void> exitFull(BuildContext context) => exitFullscreen(context);

  static bool isFull(BuildContext context) => isFullscreen(context);
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';

class SettingPageController extends GetxController {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();

  var autoPlay = false.obs;
  var isInquiry = false.obs;
  var imageCacheSize = "0 M".obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getImageCacheSize();
  }

  getImageCacheSize() async {
    ImageCache? imageCache = PaintingBinding.instance.imageCache;
    int byte = imageCache.currentSizeBytes;
    if (byte >= 0 && byte < 1024) {
      imageCacheSize.value = '$byte B';
    }
    if (byte >= 1024 && byte < 1024 * 1024) {
      double size = (byte * 1.0 / 1024);
      String sizeStr = size.toStringAsFixed(2);
      imageCacheSize.value = '$sizeStr KB';
    } else {
      double size = (byte * 1.0 / 1024) / 1024;
      String sizeStr = size.toStringAsFixed(2);
      imageCacheSize.value = '$sizeStr MB';
    }
  }

  clearImageCacheSize() {
    ImageCache? imageCache = PaintingBinding.instance.imageCache;
    imageCache.clear();
    getImageCacheSize();
  }
}

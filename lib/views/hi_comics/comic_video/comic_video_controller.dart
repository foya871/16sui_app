/*
 * @description: 
 * @FilePath: /16sui_app/lib/views/hi_comics/comic_video/comic_video_controller.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 18:46:08
 * 版权信息: 2025 by david, All Rights Reserved.
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/tag/tags_model.dart';

import '../../../routes/routes.dart';

class ComicVideoController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  RxInt tabIndex = 0.obs;
  final RxList<TagsModel> tabList = <TagsModel>[].obs;
  PageController? pageController;

  @override
  void onInit() async {
    super.onInit();
    if (kIsWeb) {
      pageController = PageController(initialPage: tabIndex.value);
    }

    await getComicClassifyList();
    tabController = TabController(length: tabList.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        tabIndex.value = tabController.index;
      }
    });
  }

  void onClickVideo(String tag) {
    if (tag == "hot") {
      Get.toNamed(Routes.hotTopics);
    } else if (tag == "free") {
      Get.toComicVideoType('限时免费');
    } else if (tag == "vip") {
      Get.toComicVideoType('会员专享');
    } else if (tag == "gold") {
      Get.toComicVideoType('金币精选');
    }
  }

  Future<void> getComicClassifyList() async {
    final resp =
        await Api.fetchVideoTags(hot: true, page: 1, mark: 2, pageSize: 100);
    tabList.clear();
    tabList.add(TagsModel.fromJson({"tagsId": 0, "tagsTitle": "推荐"}));
    tabList.addAll(resp ?? []);
    update();
  }
}

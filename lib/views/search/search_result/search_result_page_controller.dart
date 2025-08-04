import 'dart:math';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/search_video_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/logger.dart';

class SearchResultPageController extends GetxController
    with GetTickerProviderStateMixin {
  final service = Get.find<StorageService>();
  List<String> tabs = RxList<String>.empty(growable: true);
  RxList<String> history = <String>[].obs;
  String keyWord = "";
  late TabController tabController;

  @override
  void onInit() {
    keyWord = Get.arguments['keyWord'];
    // tabs.assignAll(["视频", "帖子", "同城兼职", "话题", "漫画"]);
    tabs.assignAll(["视频", "帖子", "漫画", "动漫", "小说", "外围楼凤", "成人游戏"]);
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }
}

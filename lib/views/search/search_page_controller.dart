import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../http/api/api.dart';
import '../../model/classify/classify_hot_model.dart';
import '../../model/search/search_hot_spot_model.dart';
import '../../model/video_base_model.dart';
import '../../routes/routes.dart';
import '../../services/storage_service.dart';
import 'search_input_widget.dart';

class SearchPageController extends GetxController {
  final service = Get.find<StorageService>();

  RxList<String> history = <String>[].obs;
  RxList<ClassifyHotModel> tags = <ClassifyHotModel>[].obs;
  RxList<SearchHotSpotModel> hotSpots = <SearchHotSpotModel>[].obs;

  PagingController<int, VideoBaseModel> pageController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);
  List<String> list1 = ["热点视频", "金币精选", "会员专享"];
  RxInt index1 = 0.obs;
  int videoType = 2;
  late final searchInputWidgetController = SearchInputWidgetController(
    onInputSubmitted: (v) => startToSearch(v, 1),
  );

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  void deleteHistoryKey(String key) async {
    debugPrint("deleteHistoryKey key = $key");
    await service.deleteHistoryKey(key);
    history.value = service.history;
    history.refresh();
  }

  @override
  onReady() {
    super.onReady();
    history.value = service.history;
    requestHotkey();
    requestHotSpot();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  /// 获取搜索的内容
  String getSearchKey() {
    final inputText = (searchInputWidgetController.intputText ?? '').trim();
    if (inputText.isEmpty) {
      ///如果输入框空 则获取默认轮播的内容
      return searchInputWidgetController.swiperText ?? '';
    }
    return inputText;
  }

  void loadData() async {
    final result = await Api.fetchSearchBottomVideos();
    if (result!.isNotEmpty) {
      pageController.appendLastPage(result);
    } else {
      pageController.appendLastPage([]);
    }
    update();
  }

  void getVideoBySearchType() async {
    final result = await Api.getVideoBySearchType(videoType: videoType);
    if (result!.isNotEmpty) {
      pageController.appendLastPage(result);
    } else {
      pageController.appendLastPage([]);
    }
    update();
  }

  // getVideoList(int page) async {
  //   final resp = await Api.getVideoByType(
  //       page: page,
  //       pageSize: 20,
  //       sortType: 5,
  //       videoType: videoType,
  //       mark: 2);
  //   if (resp == null) {
  //     pagingController.appendLastPage([]);
  //     return;
  //   }
  //   if (resp!.length < _pageSize) {
  //     pagingController.appendLastPage(resp);
  //   } else {
  //     pagingController.appendPage(resp, page + 1);
  //   }
  // }

  startToSearch(String key, int videoMark) {
    if (key.isEmpty) {
      return;
    }
    addHistory(key);
    history.value = service.history;
    Get.toNamed(
      Routes.searchResult,
      arguments: {
        'keyWord': key,
        'videoType': videoMark,
      },
    );
  }

  void addHistory(String v) async {
    if (!history.contains(v)) {
      history.insert(0, v);
      await service.setHistory(v);
    }
    history.value = service.history;
    history.refresh();
  }

  void clearHistory() {
    history.value = [];
    history.refresh();
    service.deleteHistory();
  }

  requestHotkey() async {
    var searchKey = await Api.getHotSearchKey();
    tags.addAll(searchKey);
    tags.refresh();
  }

  requestHotSpot() async {
    var hotSpot = await Api.getHorSpot();
    hotSpots.addAll(hotSpot);
    hotSpots.refresh();
  }

  toVideo(int videoId) {
    Get.toPlayVideo(videoId: videoId);
  }

  setListIndex(int index) {
    index1.value = index;
    pageController.refresh();
    if (index == 0) {
      loadData();
    } else if (index == 1) {
      videoType = 2;
      getVideoBySearchType();
    } else if (index == 2) {
      videoType = 1;
      getVideoBySearchType();
    }
    update(["buildSelectBtn"]);
  }
}

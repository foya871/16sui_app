import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad/ad_info_model.dart';
import '../../../components/ad/ad_utils.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../../model/play/cdn_model.dart';
import '../../../services/storage_service.dart';
import '../../../utils/consts.dart';
import '../../../utils/enum.dart';
import '../../../utils/logger.dart';
import '../../../utils/utils.dart';
import 'common/short_v_p_cell_controller.dart';
import 'common/short_video_model.dart';

enum ShortVideoPlayerMode {
  local,
  remote,
}

const _pageSize = 60;
const _invisibleItemsThreshold = 5; // 提前加载下一页的数量
const _preLoadDetailCount = 3; // 详情预加载数量

typedef ShortVideoOrAdModel = dynamic; // dynamicId | AdInfoModel
const adPlace = AdApiType.INVALID;

class ShortVideoPlayerPageController extends GetxController {
  late final ShortVideoPlayerMode mode;
  late final int? initDynamicId;

  ShortVideoPlayerPageController();
  late final int _adInterval;
  int _lastSliceCount = 0;
  bool _inited = false;

  AdInfoModel? getNextAd() => null;

  final pagingController = PagingController<int, ShortVideoOrAdModel>(
    firstPageKey: Consts.pageFirst,
    invisibleItemsThreshold: _invisibleItemsThreshold,
  );
  late final PageController pageController;
  var cdnLines = <CdnRsp>[];
  double volume = 100.0;
  int currentIndex = -1;
  bool pageVisible = false;
  final cellControllers = <int, ShortVPCellController>{};

  StorageService get storageService => Get.find<StorageService>();

  double get initSpeed => storageService.shortSettingPlaySpeed;

  void onPlayerCompleted() {
    if (isClosed) return;
    if (storageService.shortSettingAutoNext) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeInOut,
      );
    }
  }

  void preLoadDetail(int index) {
    final itemList = pagingController.itemList;
    if (itemList == null || itemList.isEmpty) return;
    if (index < 0) return;
    final length = itemList.length;
    int preCount = 0;
    var nextIndex = index + 1;
    while (nextIndex < length) {
      final item = itemList[nextIndex++];
      if (item is ShortVideoModel) {
        item.fetchDetail();
        preCount++;
        if (preCount >= _preLoadDetailCount) {
          break;
        }
      }
    }
  }

  void onVisibleChange(bool pageVisible) {
    this.pageVisible = pageVisible;
    // 这里分为两种情况,
    // 1. 当本页面还在加载中就切走了，cell还未创建
    // 2. 当cell 已经加载完成了再切走
    // 所以 这里不直接使用 findCellController
    cellControllers[currentIndex]?.onPageVisibleChange(pageVisible);
  }

  void onPageIndexChanged(int index) {
    logger.d('onPageIndexChanged $index');
    deleteCellController(currentIndex);
    currentIndex = index;
    preLoadDetail(currentIndex);
    cellControllers[currentIndex]?.onPageIndexChange(currentIndex);

    final itemList = pagingController.itemList;
    if (itemList == null) return;
    if (index < 0 || index >= itemList.length) return;
    final item = itemList[index];
    if (item is ShortVideoModel) {
      EventBusInst.fire(ShortPlayerPageChangeEvent(
        item.dynamicId,
        item.detail,
      ));
    }
  }

  ShortVPCellController findCellController(int index, ShortVideoModel model) {
    return cellControllers.putIfAbsent(
      index,
      () => Get.find<ShortVPCellController>()
        ..init(
          model,
          pageController: this,
        ),
    );
  }

  void deleteCellController(int index) {
    final c = cellControllers[index];
    if (c == null) return;
    Get.asap(() {
      c.onDelete();
      Get.log('"ShortVPCellController index:$index" onClose() called');
      Get.log('"ShortVPCellController index:$index" deleted from memory');
      cellControllers.remove(index);
    });
  }

  void _initAdInterval() {
    _adInterval = AdUtils().interval(adPlace);
  }

  List<ShortVideoOrAdModel> _insertAd(List<int> videos,
      {required int startIndex}) {
    final items = <ShortVideoOrAdModel>[];
    for (final e in videos) {
      items.add(ShortVideoModel(e, index: startIndex++));
      if (_adInterval > 0) {
        _lastSliceCount++;
        if (_lastSliceCount == _adInterval) {
          final ad = getNextAd();
          if (ad != null) {
            startIndex++;
            items.add(ad);
          }
          _lastSliceCount = 0;
        }
      }
    }
    return items;
  }

  void _fetchLocalVideos(int page,
      {required List<ShortVideoOrAdModel> models}) {
    pagingController.appendLastPage(models);

    if (page == Consts.pageFirst && models.isNotEmpty) {
      onPageIndexChanged(0);
    }
  }

  Future<void> _fetchRemoteVideos(int page) async {
    final resp = await Api.getCommunityRecommendVideos(
      dynamicId: initDynamicId,
    );

    if (resp == null) {
      pagingController.error = 'error';
      return;
    }

    if (page == Consts.pageFirst && initDynamicId != null) {
      resp.insert(0, initDynamicId!);
    }

    List<ShortVideoOrAdModel> items =
        _insertAd(resp, startIndex: pagingController.itemList?.length ?? 0);

    if (resp.isEmpty) {
      pagingController.appendLastPage(items);
    } else {
      pagingController.appendPage(items, page + 1);
    }

    if (page == Consts.pageFirst) {
      onPageIndexChanged(0);
    }
  }

  void _initInner() {
    _initAdInterval();

    pagingController.addStatusListener((status) {
      if (status == PagingStatus.loadingFirstPage) {
        currentIndex = -1;
        _deleteAllCellController();
      }
    });

    if (mode == ShortVideoPlayerMode.local) {
      final localVideos =
          Utils.asType<List<CommunityModel>>(Get.arguments?['videos'])!;
      final localInitId = Utils.asType<int>(Get.arguments?['initId']);

      final models = _insertAd(localVideos.map((e) => e.dynamicId!).toList(),
          startIndex: 0);
      if (localVideos.isEmpty) {
        pageController = PageController();
      } else {
        var initIndex = models.indexWhere(
          (e) => e is ShortVideoModel && e.dynamicId == localInitId,
        );
        if (initIndex < 0) initIndex = 0;
        pageController = PageController(initialPage: initIndex);
      }

      pagingController.addPageRequestListener(
        (page) => _fetchLocalVideos(page, models: models),
      );
    } else {
      pageController = PageController();
      pagingController.addPageRequestListener(_fetchRemoteVideos);
    }
  }

  void init(ShortVideoPlayerMode mode, {int? initDynamicId}) {
    if (_inited) return;
    _inited = true;
    this.mode = mode;
    this.initDynamicId = initDynamicId;

    _initInner();
  }

  @override
  void onInit() {
    // GetWidget 延迟初始
    super.onInit();
  }

  void _deleteAllCellController() {
    cellControllers.forEach((k, _) => deleteCellController(k));
  }

  @override
  void onClose() {
    _deleteAllCellController();
    pageController.dispose();
    pagingController.dispose();

    super.onClose();
  }
}

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_data_keeper.dart';
import 'package:years_old_16/components/base_refresh/base_refresh_tab_key.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../model/novel/novel_model.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';
import '../novel_item_view.dart';

class HomeNovelChildController extends GetxController {
  late final int index;
  late final int id;
  final _pageSize = 20;
  RxList<NovelModel> recordList = <NovelModel>[].obs;
  List<ComicOrderType> tabs = ComicOrderType.values;

  final PagingController<int, NovelModel> pagingController =
      PagingController(firstPageKey: 1);

  // @override
  // bool get useObs => true;

  // var showLoading = false.obs;

  HomeNovelChildController(this.index, this.id);

  var currentType = ComicOrderType.all.obs;

  void requestWatchRecord() async {
    if (isMain) {
      recordList.value = await Api.getNovelWatchRecord();
      recordList.refresh();
    }
  }

  bool get haveRecord => recordList.value.isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
    _getVideoList(1);
  }

  @override
  void onReady() {
    // showLoading.value = true;
    // debugPrint("showLoading = ${showLoading.value}");
    // onRefresh();
    if (isMain) {
      requestWatchRecord();
    }
    super.onReady();
  }

  bool get isMain => index == 0;

  // @override
  // Future<List<NovelModel>?> dataFetcher(int page,
  //     {required bool isRefresh}) async {
  //   var wrap = LoadingView.singleton.wrap(
  //       context: Get.context!,
  //       showing: false,
  //       asyncFunction: () async {
  //         var list = await getRequestResult(page: page);
  //         showLoading.value = false;
  //         debugPrint("showLoading = ${showLoading.value}");
  //         return list;
  //       });
  //   return wrap;
  // }

  // Future<List<NovelModel>?> getRequestResult({
  //   required int page,
  // }) async {
  //   return Api.getNovelList(
  //       page: page,
  //       orderType: currentType.value,
  //       tagId: id,
  //       pageSize: _pageSize);
  // }

  Future<void> _getVideoList(int page) async {
    final newItems = await Api.getNovelList(
        tagId: id,
        page: page,
        pageSize: _pageSize,
        orderType: currentType.value);
    final isLastPage = newItems.length < _pageSize;
    if (isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      pagingController.appendPage(newItems, page + 1);
    }
  }

  // @override
  // bool noMoreChecker(List<NovelModel> resp) {
  //   return resp.length < _pageSize;
  // }

  /// 更新底部分类
  updateType(int index) {
    // debugPrint("updateType");
    currentType.value = tabs[index];
    // showLoading.value = true;
    // debugPrint("showLoading = ${showLoading.value}");
    // onRefresh();
    pagingController.refresh();
  }
}

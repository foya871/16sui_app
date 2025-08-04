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
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';

class HomeComicChildController extends GetxController {
  late final int index;
  late final int id;
  final _pageSize = 20;

  List<ComicOrderType> tabs = ComicOrderType.values;
  final PagingController<int, ComicsBookModel> pagingController =
      PagingController(firstPageKey: 1);

  // @override
  // bool get useObs => true;

  // var showLoading = false.obs;

  HomeComicChildController(this.index, this.id);

  var currentType = ComicOrderType.all.obs;

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
    _getVideoList(1);
  }

  Future<void> _getVideoList(int page) async {
    final newItems = await Api.getComicsList(
        tagId: id,
        page: page,
        pageSize: _pageSize,
        orderType: currentType.value);
    final isLastPage = newItems.length < _pageSize;
    // showLoading.value = false;
    if (isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      pagingController.appendPage(newItems, page + 1);
    }
  }

  // Future<List<ComicsBookModel>?> getRequestResult({
  //   required int page,
  // }) async {
  //   return Api.getComicsList(
  //       page: page,
  //       orderType: currentType.value,
  //       tagId: id,
  //       pageSize: _pageSize);
  // }

  @override
  void onReady() {
    // showLoading.value = true;
    // debugPrint("showLoading = ${showLoading.value}");
    // onRefresh();
    super.onReady();
  }

  // @override
  // Future<List<ComicsBookModel>?> dataFetcher(int page,
  //     {required bool isRefresh}) async {
  //   var wrap = LoadingView.singleton.wrap(
  //       context: Get.context!,
  //       showing: false,
  //       asyncFunction: () async {
  //         var list = await getRequestResult(page: page);
  //         showLoading.value = false;
  //         return list;
  //       });
  //   return wrap;
  // }

  // @override
  // bool noMoreChecker(List<ComicsBookModel> resp) {
  //   return resp.length < _pageSize;
  // }

  /// 更新底部分类
  updateType(int index) {
    // debugPrint("updateType");
    currentType.value = tabs[index];
    // showLoading.value = true;
    // debugPrint("showLoading = ${showLoading.value}");
    pagingController.refresh();
  }
}

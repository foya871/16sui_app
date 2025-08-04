import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/adult/adult_game_list_item_model.dart';
import '../../../../model/adult/adult_game_model.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../utils/enum.dart';

class HomeAdultChildController extends GetxController {
  late final int index;
  late final int id;
  final _pageSize = 20;

  List<AdultOrderType> tabs = AdultOrderType.values;
  final PagingController<int, AdultGameListItemModel> pagingController =
      PagingController(firstPageKey: 1);

  HomeAdultChildController(this.index, this.id);

  var currentType = AdultOrderType.all.obs;

  // Future<List<AdultGameListItemModel>?> getAdultGameResult({
  //   required int page,
  // }) async {
  //   return Api.getGameList(
  //       page: page,
  //       hostType: currentType.value.type,
  //       gameCollectionId: id,
  //       pageSize: _pageSize);
  // }

  @override
  void onReady() {
    // showLoading.value = true;
    // debugPrint("showLoading = ${showLoading.value}");
    // onRefresh();
    super.onReady();
  }

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
    _getVideoList(1);
  }

  Future<void> _getVideoList(int page) async {
    final newItems = await Api.getGameList(
        gameCollectionId: id,
        page: page,
        pageSize: _pageSize,
        hostType: currentType.value.type);
    final isLastPage = newItems.length < _pageSize;
    if (isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      pagingController.appendPage(newItems, page + 1);
    }
  }

  // @override
  // Future<List<AdultGameListItemModel>?> dataFetcher(int page,
  //     {required bool isRefresh}) async {
  //   var wrap = LoadingView.singleton.wrap(
  //       context: Get.context!,
  //       showing: false,
  //       asyncFunction: () async {
  //         var list = await getAdultGameResult(page: page);
  //         showLoading.value = false;
  //         debugPrint("showLoading = ${list?.length}");
  //         return list;
  //       });
  //   return wrap;
  // }

  // @override
  // bool noMoreChecker(List<AdultGameListItemModel> resp) {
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

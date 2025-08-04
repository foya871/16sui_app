import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../model/comics/comics_book.dart';

class ComicShelfChildController
    extends BaseRefreshSimpleController<ComicsBookModel> {
  final _pageSize = 20;

  @override
  bool get useObs => true;

  Future<List<ComicsBookModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.getUserShelf(page: page, pageSize: _pageSize);
  }

  @override
  Future<List<ComicsBookModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  @override
  void onReady() {
    super.onReady();
    onRefresh();
  }

  void cancelSelected() {
    for (var item in data) {
      item.isSelected.value = false;
    }
  }

  void onRemoveComic() async {
    var list = data
        .where((item) => item.isSelected.value)
        .map((item) => item.comicsId ?? 0)
        .toList();
    if (list.isNotEmpty) {
      var success = await LoadingView.singleton.wrap(
          context: Get.context!,
          showing: true,
          asyncFunction: () async {
            return Api.removeComics(comicsIds: list);
          });
      if (success) {
        refreshController.callRefresh();
      } else {
        showToast('移除失败');
      }
    }
  }

  @override
  bool noMoreChecker(List<ComicsBookModel> resp) {
    return resp.length < _pageSize;
  }
}

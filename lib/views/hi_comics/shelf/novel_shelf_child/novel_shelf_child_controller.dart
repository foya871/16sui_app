import 'package:get/get.dart';
import 'package:years_old_16/model/novel/novel_model.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../components/diolog/dialog.dart';
import '../../../../components/diolog/loading/loading_view.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../model/novel/novel_tag_model.dart';

class NovelShelfChildController
    extends BaseRefreshSimpleController<NovelModel> {
  final _pageSize = 20;

  @override
  bool get useObs => true;

  Future<List<NovelModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.getNovelShelf(page: page, pageSize: _pageSize);
  }

  @override
  Future<List<NovelModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  void cancelSelected() {
    for (var item in data) {
      item.isSelected.value = false;
    }
  }

  void onRemoveNovels() async{
    var list = data
        .where((item) => item.isSelected.value)
        .map((item) => item.fictionId ?? 0)
        .toList();
    if (list.isNotEmpty) {
      var success = await LoadingView.singleton.wrap(
          context: Get.context!,
          showing: true,
          asyncFunction: () async {
            return Api.removeNovels(fictionId: list);
          });
      if (success) {
        refreshController.callRefresh();
      } else {
        showToast('移除失败');
      }
    }
  }

  @override
  void onReady() {
    super.onReady();
    onRefresh();
  }


  @override
  bool noMoreChecker(List<NovelModel> resp) {
    return resp.length < _pageSize;
  }
}

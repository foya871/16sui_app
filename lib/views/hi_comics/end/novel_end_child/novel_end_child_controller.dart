import 'package:get/get.dart';
import 'package:years_old_16/model/novel/novel_model.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_base.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../utils/enum.dart';

class NovelEndChildController
    extends BaseRefreshSimpleController<NovelModel> {
  final _pageSize = 20;
  final ComicOrderType type;
  final int index;

  NovelEndChildController({required this.type, required this.index});

  @override
  bool get useObs => true;

  Future<List<NovelModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.getNovelList(
        orderType: type, page: page, pageSize: _pageSize, isEnd: true);
  }

  @override
  void onReady() {
    super.onReady();
    onRefresh();
  }

  @override
  Future<List<NovelModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  @override
  bool noMoreChecker(List<NovelModel> resp) {
    return resp.length < _pageSize;
  }
}

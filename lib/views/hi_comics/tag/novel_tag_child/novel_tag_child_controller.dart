import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../model/novel/novel_model.dart';
import '../../../../utils/enum.dart';

class NovelTagChildController extends BaseRefreshSimpleController<NovelModel> {
  String get title => Get.arguments?["title"] ?? "";

  final _pageSize = 20;

  final int tagId;
  final ComicOrderType orderType;

  NovelTagChildController(this.orderType,this.tagId);

  @override
  bool get useObs => true;

  Future<List<NovelModel>?> getRequestResult({
    required int page,
  }) async {
    var tagId = Get.arguments?["tagId"] ?? 0;
    return Api.getNovelList(orderType:orderType,tagId: tagId, page: page, pageSize: _pageSize);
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

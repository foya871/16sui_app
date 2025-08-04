import 'package:get/get.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';
import '../../../../model/comics/comics_book.dart';
import '../../../../utils/enum.dart';

class ComicTagChildController
    extends BaseRefreshSimpleController<ComicsBookModel> {
  String get title => Get.arguments?["title"] ?? "";

  final int tagId;
  final ComicOrderType orderType;
  final _pageSize = 20;

  ComicTagChildController(this.orderType, this.tagId);

  @override
  bool get useObs => true;

  Future<List<ComicsBookModel>?> getRequestResult({
    required int page,
  }) async {
    var tagId = Get.arguments?["tagId"] ?? 0;
    return Api.getComicsList(
        orderType: orderType, tagId: tagId, page: page, pageSize: _pageSize);
  }

  @override
  Future<List<ComicsBookModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  @override
  bool noMoreChecker(List<ComicsBookModel> resp) {
    return resp.length < _pageSize;
  }
}

import 'package:get/get.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/comics/comics_base.dart';
import '../../../model/comics/comics_book.dart';

class StationMoreController
    extends BaseRefreshSimpleController<ComicsBookModel> {
  String get title => Get.arguments?["title"] ?? "";

  final _pageSize = 20;

  @override
  bool get useObs => true;

  Future<List<ComicsBookModel>?> getRequestResult({
    required int page,
  }) async {
    var stationId = Get.arguments?["stationId"] ?? 0;
    return Api.getStationComicMore(
        stationId: stationId, page: page, pageSize: _pageSize);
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

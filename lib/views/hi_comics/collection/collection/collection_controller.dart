import 'package:get/get.dart';
import 'package:years_old_16/model/comics/comics_station.dart';
import 'package:years_old_16/routes/routes.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../../http/api/api.dart';

class CollectionController
    extends BaseRefreshSimpleController<ComicsStationModel> {
  final _pageSize = 20;

  @override
  bool get useObs => true;

  Future<List<ComicsStationModel>?> getRequestResult({
    required int page,
  }) async {
    return Api.getComicsCollection(page: page, pageSize: _pageSize);
  }

  @override
  Future<List<ComicsStationModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    return getRequestResult(page: page);
  }

  @override
  bool noMoreChecker(List<ComicsStationModel> resp) {
    return resp.length < _pageSize;
  }

  void toMore(int? collectId, String? title) {
    Get.toComicCollectionMore(collectionId: collectId ?? 0, title: title ?? "");
  }
}

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';
import '../../../model/play/video_info_model.dart';

const _userObs = true;
const _pageSize = 60;

class HomeRecommendLogic extends BaseRefreshSimpleController<VideoInfoModel> {
  @override
  bool get useObs => _userObs;

  @override
  Future<List<VideoInfoModel>?> dataFetcher(int page,
          {required bool isRefresh}) =>
      Api.getVideoRecommendedForYouInList(
        page: page,
        pageSize: _pageSize,
      );

  @override
  bool noMoreChecker(List<VideoInfoModel> resp) => resp.length < _pageSize;
}

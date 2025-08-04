import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/play/video_info_model.dart';

class ComicContenTypeController extends GetxController {
  final int videoType;
  final int sortType;

  ComicContenTypeController({required this.videoType, required this.sortType});
  final PagingController<int, VideoInfoModel> pagingController =
      PagingController(firstPageKey: 1);

  final _pageSize = 20;

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      _getVideoList(pageKey);
    });
  }

  _getVideoList(int page) async {
    final resp = await Api.getVideoByType(
        page: page,
        pageSize: _pageSize,
        sortType: sortType,
        videoType: videoType,
        mark: 2);
    if (resp == null) {
      pagingController.appendLastPage([]);
      return;
    }
    if (resp!.length < _pageSize) {
      pagingController.appendLastPage(resp);
    } else {
      pagingController.appendPage(resp, page + 1);
    }
  }
}

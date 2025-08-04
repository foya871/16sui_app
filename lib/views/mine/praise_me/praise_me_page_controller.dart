import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/notice/notice_model.dart';
import '../../../utils/enum.dart';

class PraiseMePageController extends GetxController {
  final EasyRefreshController refreshController = EasyRefreshController();

  final PagingController<int, NoticeModel> pagingController =
      PagingController(firstPageKey: 1);

  int pageIndex = 1;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getHttpData({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      pagingController.refresh();
    }
    Api.getNoticeList(
      informationType: NoticeType.praiseMe,
      page: pageIndex,
      pageSize: 20,
    ).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage(response);
      }
    });
  }
}

import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/record_model.dart';

class RechargeRecordPageController extends GetxController {
  var title = '购买记录'.obs;
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, RecordModel> pagingController =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;
  int tranType = 2;

  @override
  void onInit() {
    title.value = Get.arguments['title'] ?? '开通记录';
    tranType = Get.arguments['tranType'] ?? 2;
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
    Api.geRechargeRecordList(page: pageIndex, tranType: tranType)
        .then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage([]);
      }
    });
  }
}

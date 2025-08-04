import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/http/api/api.dart';

import '../../../../model/mine/promote_income_record_model.dart';

class PromotionalDetailsPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, PromoteIncomeRecordModel> pagingController =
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

    Api.getPromoteRecord(page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        pagingController.appendPage(response, pageIndex);
        pageIndex++;
      } else {
        pagingController.appendLastPage([]);
      }
    });
  }
}

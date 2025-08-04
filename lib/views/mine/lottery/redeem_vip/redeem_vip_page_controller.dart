import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';

import '../../../../model/mine/lottery_info_model.dart';
import '../../../../model/mine/redeem_vip_model.dart';
import '../lottery_page_controller.dart';

class RedeemVipPageController extends GetxController {
  final lotteryController = Get.find<LotteryPageController>();
  final PagingController<int, RedeemVipModel> pagingController =
      PagingController(firstPageKey: 1);



  @override
  void onReady() {
    getHttpData();
    super.onReady();
  }

  getHttpData() {
    Api.getRedeemVipList().then((response) {
      if (response.isNotEmpty) {
        pagingController.appendLastPage(response);
      }
    });
  }

  startRedeem(int id) {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.startRedeem(id).then((response) {
            if (response) {
              Get.back();
              lotteryController.getLotteryInfo();
            }
          });
        });
  }
}

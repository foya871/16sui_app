import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/promote_income_stat_model.dart';

class PromotionalPageController extends GetxController {
  Rx<PromoteIncomeStatModel> promoteIncomeStat = PromoteIncomeStatModel().obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getPromoteIncomeStat();
  }

  getPromoteIncomeStat() {
    Api.getPromoteIncomeStat().then((response) {
      if (response != null) {
        promoteIncomeStat.value = response;
      }
    });
  }
}

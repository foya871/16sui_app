import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/withdraw_config_model.dart';

import '../../../../services/user_service.dart';

class WithdrawPageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController amountController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  Rx<WithdrawConfigModel> withdrawConfig = WithdrawConfigModel().obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getWithDrawConfig();
  }

  getWithDrawConfig() {
    Api.getWithdrawalConfig().then((response) {
      if (response != null) {
        withdrawConfig.value = response;
      }
    });
  }

  startWithdraw() {
    final amount = amountController.text.trim();
    if (amount.isEmpty) {
      showToast('请输入提现金额');
      return;
    }
    if (double.parse(amount) < (withdrawConfig.value.minQuota ?? 0)) {
      showToast('提现金额不能小于${withdrawConfig.value.minQuota ?? 0}');
      return;
    }
    if (double.parse(amount) > (withdrawConfig.value.maxQuota ?? 0)) {
      showToast('提现金额不能大于${withdrawConfig.value.maxQuota ?? 0}');
      return;
    }
    final name = nameController.text.trim();
    if (name.isEmpty) {
      showToast('请输入收款姓名');
      return;
    }

    final account = accountController.text.trim();
    if (account.isEmpty) {
      showToast('请输入银行卡账号');
      return;
    }
    Api.applyWithdrawal(
      payType: 3,
      purType: 1,
      money: amount,
      receiptName: name,
      accountNo: account,
    ).then((response) {
      if (response) {
        showToast("成功提交申请");
        amountController.clear();
        accountController.clear();
        Get.back();
      }
    });
  }
}

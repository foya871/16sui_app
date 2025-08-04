import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/utils/timer_utils.dart';

import '../../../../services/user_service.dart';

class BindPhonePageController extends GetxController {
  final userService = Get.find<UserService>();
  TextEditingController phoneController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  var title = "绑定手机号".obs;
  var taskId = "VerificationCode";
  var countdown = "获取验证码".obs;

  @override
  void onInit() {
    title.value = Get.arguments ?? "绑定手机号";
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  getVerificationCode() {
    final mobile = phoneController.text.trim();
    if (mobile.isEmpty) {
      showToast("请输入手机号");
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.getVerificationCode(mobile: mobile).then((response) {
            if (response) {
              showToast("验证码已发送");
              TimerUtils.instance.startTimer(
                taskId: taskId,
                intervalSeconds: 1,
                totalSeconds: 60,
                startImmediately: true,
                isCountdown: true,
                resetIfExists: true,
                onTimerTick: (duration) {
                  countdown.value = "${duration}s 后重新获取";
                },
                onTimerFinish: () {
                  countdown.value = "获取验证码";
                },
              );
            }
          });
        });
  }

  /// 绑定手机号
  bindPhone() {
    final mobile = phoneController.text.trim();
    final code = codeController.text.trim();
    if (mobile.isEmpty) {
      showToast("请输入手机号");
      return;
    }
    if (code.isEmpty) {
      showToast("请输入验证码");
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.bindPhone(mobile: mobile, captcha: code).then((response) {
            if (response) {
              showToast("绑定成功");
              userService.updateAPIUserInfo();
              Get.back();
            }
          });
        });
  }
}

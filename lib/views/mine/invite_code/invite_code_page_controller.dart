import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';

class InviteCodePageController extends GetxController {
  TextEditingController inviteCodeController = TextEditingController();

  submitInviteCode() {
    final inviteCode = inviteCodeController.text.trim();
    if (inviteCode.isEmpty) {
      showToast('请输入邀请码');
      return;
    }
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitInviteCode(inviteCode: inviteCode).then((response) {
            if (response) {
              Get.back();
            }
          });
        });
  }
}

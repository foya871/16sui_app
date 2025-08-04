/*
 * @Author: wdz
 * @Date: 2025-06-03 09:25:07
 * @LastEditTime: 2025-06-09 11:36:54
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/mine/setting/login_register/login_register_page_controller.dart
 */
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/user/user_info_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';

class LoginRegisterPageController extends GetxController {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var isHaveAccount = false.obs;
  RegExp accountRegExp = RegExp(r'^[a-zA-Z0-9_]*$');

  @override
  void onInit() {
    isHaveAccount.value = Get.arguments ?? false;
    super.onInit();
  }

  submit(bool isRegister) {
    final account = usernameController.text.trim();
    if (account.isEmpty) {
      showToast("账号不能为空！");
      return;
    }
    if (account.length < 6) {
      showToast("请输入最少6位数账号/手机号！");
      return;
    }
    if (!accountRegExp.hasMatch(account)) {
      showToast("账号只能包含字母、数字、下划线");
      return;
    }
    final password = passwordController.text.trim();
    if (password.isEmpty) {
      showToast("密码不能为空！");
      return;
    }
    if (password.length < 6) {
      showToast("请输入密码 最少6位字符！");
      return;
    }
    userRegisterLogin(isRegister, account, password);
  }

  userRegisterLogin(bool isRegister, String account, String password) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          UserInfo? response = await Api.userRegisterLogin(
              isRegister: isRegister, account: account, password: password);
          if (response != null) {
            final token = response.token ?? '';
            if (token.isNotEmpty) storageService.setToken(token);
            await userService.updateAPIUserInfo();
            Get.offHome();
          }
        });
  }
}

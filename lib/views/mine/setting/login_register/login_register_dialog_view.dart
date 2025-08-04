import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/user/user_info_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/app_bg_view.dart';
import '../../../../components/diolog/dialog.dart';
import '../../../../components/diolog/loading/loading_view.dart';
import '../../../../http/api/api.dart';
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';

class LoginRegisterDialogView extends StatefulWidget {
  final isHaveAccount;

  const LoginRegisterDialogView({super.key, required this.isHaveAccount});

  @override
  State<LoginRegisterDialogView> createState() =>
      _LoginRegisterDialogViewState();
}

class _LoginRegisterDialogViewState extends State<LoginRegisterDialogView> {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();

  TextEditingController accountController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  RegExp accountRegExp = RegExp(r'^[a-zA-Z0-9_]*$');

  submit(bool isRegister) {
    final account = accountController.text.trim();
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
            SmartDialog.dismiss();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ImageView(
            src: AppImagePath.community_close02,
            width: 30.w,
            height: 30.w,
          ).marginRight(35.w).onTap(() {
            SmartDialog.dismiss();
          }),
        ),
        10.verticalSpace,
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.w),
          ),
          margin: EdgeInsets.symmetric(horizontal: 35.w),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.verticalSpace,
              ImageView(
                src: AppImagePath.app_default_avatar,
                width: 40.w,
                height: 40.w,
              ).center,
              15.verticalSpace,
              _buildInputView(
                accountController,
                AppImagePath.mine_login_account,
                '请输入账号',
                false,
                inputFormatters: [
                  FilteringTextInputFormatter.deny(
                      RegExp(r'[\u4E00-\u9FFF\u3000-\u303F]')),
                  LengthLimitingTextInputFormatter(20),
                ],
              ),
              10.verticalSpace,
              _buildInputView(passwordController,
                  AppImagePath.mine_login_password, '请输入密码', true),
              if (!widget.isHaveAccount) ...[
                5.verticalSpace,
                TextView(
                  text: '未注册用户，注册后自动登录',
                  fontSize: 12.w,
                  color: COLOR.color_63d2ff,
                ),
              ],
              10.verticalSpace,
              _buildBottomView(),
              10.verticalSpace,
              _buildHintView(),
              20.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }

  _buildInputView(TextEditingController controller, String imagePath,
      String hintText, bool isPassword,
      {List<TextInputFormatter>? inputFormatters}) {
    return AppBgView(
      height: 40.w,
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      alignment: Alignment.centerLeft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            src: imagePath,
            width: 15.w,
            height: 15.w,
          ).center,
          10.horizontalSpace,
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: isPassword,
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 13.w, color: COLOR.themeSelectedColor),
              inputFormatters: inputFormatters,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: TextStyle(fontSize: 13.w, color: COLOR.color_999999),
                isCollapsed: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildBottomView() {
    return Row(
      children: [
        if (!widget.isHaveAccount) ...[
          Expanded(
            flex: 1,
            child: AppBgView(
              width: double.infinity,
              height: 40.w,
              backgroundColor: COLOR.color_f3f5f8,
              radius: 20.w,
              text: '注册',
              textSize: 13.w,
              textColor: COLOR.color_333333,
              onTap: (() {
                submit(true);
              }),
            ),
          ),
          16.horizontalSpace,
        ],
        Expanded(
          flex: 1,
          child: AppBgView(
            width: double.infinity,
            height: 40.w,
            backgroundColor: COLOR.themeSelectedColor,
            radius: 20.w,
            text: !widget.isHaveAccount ? '登录' : '切换账号',
            textSize: 13.w,
            textColor: COLOR.white,
            onTap: () {
              submit(false);
            },
          ),
        ),
      ],
    );
  }

  _buildHintView() {
    return TextView(
      text: '温馨提示：\n'
          '1：请备份或牢记账号密码；\n'
          '2：勿把账号分享给他人，避免账号遗失；\n'
          '3：平台站不提供修改密码及密码找回功能。',
      color: COLOR.color_8e8e93,
      fontSize: 12.w,
    );
  }
}

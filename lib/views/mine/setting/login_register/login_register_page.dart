import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'login_register_page_controller.dart';

class LoginRegisterPage extends GetView<LoginRegisterPageController> {
  const LoginRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return AppBgView(
      imagePath: AppImagePath.mine_login_register_bg,
      fit: BoxFit.fill,
      child: Column(
        children: [
          AppBar(
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: COLOR.black,
              ),
              onPressed: () => Get.back(),
            ),
            automaticallyImplyLeading: true,
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            title: const Text('账号密码'),
            iconTheme: const IconThemeData(color: COLOR.white),
          ),
          60.verticalSpace,
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ImageView(
                        src: AppImagePath.mine_login_register_title,
                        height: 57.w),
                  ),
                  50.verticalSpace,
                  _buildInputView(
                    controller.usernameController,
                    '账号',
                    '请输入账号(最好6位)或手机号',
                    inputFormatters: [
                      FilteringTextInputFormatter.deny(
                          RegExp(r'[\u4E00-\u9FFF\u3000-\u303F]')),
                      LengthLimitingTextInputFormatter(20),
                    ],
                  ),
                  15.verticalSpace,
                  _buildInputView(
                    controller.passwordController,
                    '密码',
                    '请输入密码',
                    isPassword: true,
                  ),
                  5.verticalSpace,
                  TextView(
                    text: '请勿把账号分享给他人，如遗失账号平台概不负责',
                    color: COLOR.themeSelectedColor,
                    fontSize: 11.w,
                  ),
                  20.verticalSpace,
                  Row(
                    children: [
                      if (!controller.isHaveAccount.value)
                        Expanded(
                          child: AppBgView(
                            height: 40.w,
                            radius: 20.w,
                            backgroundColor: COLOR.transparent,
                            border: Border.all(
                                color: COLOR.themeSelectedColor, width: 1.w),
                            text: '注册',
                            textSize: 15.w,
                            textColor: COLOR.white,
                            onTap: () {
                              controller.submit(true);
                            },
                          ),
                        ),
                      if (!controller.isHaveAccount.value) 15.horizontalSpace,
                      Expanded(
                        child: AppBgView(
                          height: 40.w,
                          radius: 20.w,
                          backgroundColor: COLOR.themeSelectedColor,
                          text: controller.isHaveAccount.value ? '切换账号' : '登录',
                          textSize: 15.w,
                          textColor: COLOR.white,
                          onTap: () {
                            controller.submit(false);
                          },
                        ),
                      ),
                    ],
                  ),
                  10.verticalSpace,
                  TextView(
                    text: '温馨提示：\n1：请记住自己的账号密码\n2：不提供密码修改服务\n3：不提供密码找回功能',
                    color: COLOR.color_EFEFEF,
                    fontSize: 12.w,
                  ),
                ],
              ).marginHorizontal(15.w),
            ),
          ),
        ],
      ),
    );
  }

  _buildInputView(
      TextEditingController editingController, String title, String hint,
      {bool isPassword = false, List<TextInputFormatter>? inputFormatters}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: title,
          color: COLOR.white,
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
        ),
        5.verticalSpace,
        SizedBox(
          height: 45.w,
          child: TextField(
            controller: editingController,
            obscureText: isPassword,
            inputFormatters: inputFormatters,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: COLOR.color_999999,
                fontSize: 13.w,
              ),
              filled: true,
              fillColor: COLOR.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.w),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.w),
                borderSide: BorderSide(
                  color: COLOR.themeSelectedColor,
                  width: 1.w,
                ),
              ),
            ),
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
          ),
        ),
      ],
    );
  }
}

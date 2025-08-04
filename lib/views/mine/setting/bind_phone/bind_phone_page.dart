import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'bind_phone_page_controller.dart';

class BindPhonePage extends GetView<BindPhonePageController> {
  const BindPhonePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: Obx(() => Text(controller.title.value))),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          15.verticalSpace,
          _buildPhoneView(),
          10.verticalSpace,
          _buildCodeView(),
          20.verticalSpace,
          AppBgView(
            height: 40.w,
            radius: 20.w,
            backgroundColor: COLOR.themeSelectedColor,
            text: '确定',
            textSize: 15.w,
            textColor: COLOR.white,
            onTap: () => controller.bindPhone(),
          ),
        ],
      ),
    );
  }

  _buildPhoneView() {
    return AppBgView(
      height: 40.w,
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          TextView(text: '手机号', fontSize: 14.w, color: COLOR.color_111316),
          Expanded(
            child: TextField(
              controller: controller.phoneController,
              style: TextStyle(
                color: COLOR.black,
                fontSize: 14.w,
              ),
              decoration: InputDecoration(
                hintText: '请输入手机号',
                hintStyle: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 14.w,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
              ),
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(11),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildCodeView() {
    return AppBgView(
      height: 40.w,
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          TextView(text: '验证码', fontSize: 14.w, color: COLOR.color_111316),
          Expanded(
            child: TextField(
              controller: controller.codeController,
              style: TextStyle(
                color: COLOR.black,
                fontSize: 14.w,
              ),
              decoration: InputDecoration(
                hintText: '请输入验证码',
                hintStyle: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 14.w,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
              ),
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(6),
              ],
            ),
          ),
          Obx(() => TextView(
                text: controller.countdown.value,
                fontSize: 14.w,
                color: controller.countdown.value == "获取验证码"
                    ? COLOR.themeSelectedColor
                    : COLOR.color_8e8e93,
              ).onOpaqueTap(() {
                if (controller.countdown.value == "获取验证码") {
                  controller.getVerificationCode();
                }
              })),
        ],
      ),
    );
  }
}

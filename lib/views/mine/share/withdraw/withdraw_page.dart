import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../utils/ad_jump.dart';
import 'withdraw_page_controller.dart';

class WithdrawPage extends GetView<WithdrawPageController> {
  const WithdrawPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: COLOR.black,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text("提现"),
        actions: [
          TextView(
            text: '提现记录',
            fontSize: 15.w,
            color: COLOR.black,
          ).onOpaqueTap(() => Get.toNamed(Routes.withdrawRecord)),
          15.horizontalSpace,
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.verticalSpace,
                _buildTitleView('提现金额'),
                5.verticalSpace,
                _buildWithdrawInputView(),
                5.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    TextView(
                      text: '可提现金额（元）：',
                      fontSize: 10.w,
                      color: COLOR.color_B0B0B0,
                    ),
                    Obx(() => TextView(
                          text: '${controller.userService.assets.bala ?? 0}',
                          fontSize: 10.w,
                          color: COLOR.black,
                        )),
                  ],
                ),
                15.verticalSpace,
                _buildTitleView('收款姓名'),
                5.verticalSpace,
                _buildBankCardInputView(controller.nameController, '请输入收款姓名'),
                15.verticalSpace,
                _buildTitleView('银行账号'),
                5.verticalSpace,
                _buildBankCardInputView(
                    controller.accountController, '请输入收款银行账号'),
                15.verticalSpace,
                RichTextView(
                  text: '规则说明：'
                      '\n1：每次提现金额最低${controller.withdrawConfig.value.minQuota ?? 0}元起，单笔提现最大${controller.withdrawConfig.value.maxQuota ?? 0}元，且为整数；'
                      '\n2：每次提现收取${(controller.withdrawConfig.value.balaRate ?? 0) * 100}%手续费；'
                      '\n3：仅支持银行卡提现，收款账户卡号和姓名必须一致，到账时间72小时内。'
                      '\n4：申请提现后请随时关注收款户进款通知，长时间未到账，请及时联系客服。',
                  specifyTexts: [
                    '${controller.withdrawConfig.value.minQuota ?? 0}',
                    '${controller.withdrawConfig.value.maxQuota ?? 0}',
                    '${(controller.withdrawConfig.value.balaRate ?? 0) * 100}',
                    '联系客服',
                  ],
                  style: TextStyle(fontSize: 12.w, color: COLOR.color_7B808E),
                  highlightStyle: TextStyle(
                      fontSize: 12.w, color: COLOR.themeSelectedColor),
                  maxLines: 12,
                  onTap: (value) {
                    if (value == '联系客服') {
                      kOnLineService();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
        AppBgView(
          height: 40.w,
          radius: 20.w,
          backgroundColor: COLOR.themeSelectedColor,
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 30.w),
          text: "确定提现",
          textSize: 15.w,
          textColor: COLOR.white,
          onTap: () {
            controller.startWithdraw();
          },
        ),
      ],
    );
  }

  _buildTitleView(String title) {
    return TextView(
      text: title,
      fontSize: 15.w,
      color: COLOR.black,
      fontWeight: FontWeight.w500,
    );
  }

  _buildWithdrawInputView() {
    return AppBgView(
      height: 40.w,
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          TextView(text: '¥', fontSize: 13.w, color: COLOR.black),
          Expanded(
            child: TextField(
              controller: controller.amountController,
              style: TextStyle(
                fontSize: 13.w,
                color: COLOR.black,
              ),
              decoration: InputDecoration(
                hintText: '0',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontSize: 13.w,
                  color: COLOR.color_B0B0B0,
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
              ),
            ),
          ),
          TextView(
            text: '全部提现',
            fontSize: 14.w,
            color: COLOR.themeSelectedColor,
          ).onOpaqueTap(() {
            controller.amountController.text =
                '${controller.userService.assets.bala ?? 0}';
          }),
        ],
      ),
    );
  }

  _buildBankCardInputView(TextEditingController controller, String hint) {
    return AppBgView(
      width: double.infinity,
      height: 40.w,
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      child: TextField(
        controller: controller,
        style: TextStyle(
          fontSize: 13.w,
          color: COLOR.black,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_B0B0B0,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
        ),
      ),
    );
  }
}

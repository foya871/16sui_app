import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/save_screen/save_screen.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/app_utils.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'share_page_controller.dart';

class SharePage extends GetView<SharePageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          AppBar(
            automaticallyImplyLeading: false,
            flexibleSpace: AppBgView(
              imagePath: AppImagePath.mine_share_bg,
              fit: BoxFit.fill,
              height: 630.h,
              child: Column(
                children: [
                  _buildAppBarView(),
                  10.verticalSpace,
                  _buildQrCodeView(),
                  10.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: Obx(() => _buildButtonItemView(
                            "${controller.userService.user.inviteUserNum ?? 0}人",
                            "累计邀请")),
                      ),
                      5.horizontalSpace,
                      Expanded(
                        child: Obx(() => _buildButtonItemView(
                            "${controller.userService.assets.bala ?? 0}",
                            "可提现金额")),
                      ),
                    ],
                  ).marginHorizontal(15.w),
                  15.verticalSpace,
                  const ImageView(
                    src: AppImagePath.mine_share_rule_desc,
                  ).marginHorizontal(15.w),
                ],
              ),
            ),
          ),
          15.verticalSpace,
          const ImageView(src: AppImagePath.mine_share_invitation_steps)
              .marginHorizontal(34.w),
          40.verticalSpace,
        ],
      ),
    );
  }

  _buildAppBarView() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),
      backgroundColor: COLOR.transparent,
      shadowColor: COLOR.transparent,
      title: const Text("分享赚钱"),
      actions: [
        TextView(
          text: '推广数据',
          fontSize: 15.w,
          color: COLOR.black,
        ).onOpaqueTap(() => Get.toNamed(Routes.minePromotional)),
        15.horizontalSpace,
      ],
    );
  }

  _buildQrCodeView() {
    return Screenshot(
      controller: controller.screenController,
      child: AppBgView(
        height: 320.h,
        imagePath: AppImagePath.mine_share_code_bg,
        fit: BoxFit.fill,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Obx(() => QrImageView(
                  padding: EdgeInsets.all(5.w),
                  data: controller.url.value,
                  size: 125.w,
                  backgroundColor: Colors.white,
                )),
            10.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView(
                  text: '推广码',
                  fontSize: 13.w,
                  color: COLOR.color_352c6d,
                ),
                5.horizontalSpace,
                Obx(() => TextView(
                      text: controller.inviteCode.value,
                      fontSize: 23.w,
                      color: COLOR.color_352c6d,
                    )),
              ],
            ),
            10.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ImageView(
                  src: AppImagePath.mine_share_save,
                  height: 42.w,
                  fit: BoxFit.fill,
                ).onOpaqueTap(() {
                  SaveScreen.onCaptureClick(
                      Get.context!, controller.screenController,
                      isBack: false);
                }),
                5.horizontalSpace,
                ImageView(
                  src: AppImagePath.mine_share_copy,
                  height: 42.w,
                  fit: BoxFit.fill,
                ).onTap(() {
                  AppUtils.copyToClipboard(controller.url.value);
                }),
              ],
            ),
            25.verticalSpace,
          ],
        ),
      ),
    ).marginHorizontal(15.w);
  }

  _buildButtonItemView(String count, String text) {
    return AppBgView(
      radius: 10.w,
      imagePath: AppImagePath.mine_share_button_bg,
      padding: EdgeInsets.symmetric(vertical: 10.w),
      onTap: () {
        if (text == "可提现金额") {
          Get.toNamed(Routes.withdraw);
        } else {
          Get.toNamed(Routes.minePromotional);
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextView(
            text: count,
            fontSize: 23.w,
            color: COLOR.color_352c6d,
          ),
          TextView(
            text: text,
            fontSize: 13.w,
            color: COLOR.color_352c6d,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'login_register/login_register_dialog_view.dart';
import 'setting_page_controller.dart';

class SettingPage extends GetView<SettingPageController> {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('设置')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                10.verticalSpace,
                Obx(() => ImageView(
                      src: controller.userService.user.logo ?? "",
                      width: 65.w,
                      height: 65.w,
                      borderRadius: BorderRadius.circular(32.5.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    )),
                20.verticalSpace,
                _buildUserInfoView(),
                15.verticalSpace,
                _buildSwitchView(),
              ],
            ),
          ),
        ),
        AppBgView(
          height: 40.w,
          radius: 20.w,
          backgroundColor: COLOR.themeSelectedColor,
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 30.w),
          text: controller.userService.user.account != null &&
                  controller.userService.user.account!.isNotEmpty
              ? '切换账号'
              : '绑定账号',
          textSize: 15.w,
          textColor: COLOR.white,
          onTap: () {
            showInputAlertDialog(Get.context!,
                child: LoginRegisterDialogView(
                  isHaveAccount: controller.userService.user.account != null &&
                      controller.userService.user.account!.isNotEmpty,
                ));
            // if (controller.userService.user.account != null &&
            //     controller.userService.user.account!.isNotEmpty) {
            //   Get.toNamed(Routes.mineLoginRegister, arguments: true);
            // } else {
            //   Get.toNamed(Routes.mineLoginRegister, arguments: false);
            // }
          },
        ),
      ],
    );
  }

  _buildUserInfoView() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      child: Obx(() => Column(
            children: [
              _buildUserInfoItemView(
                  "昵称", controller.userService.user.nickName ?? ""),
              20.verticalSpace,
              _buildUserInfoItemView(
                  "ID", "${controller.userService.user.userId ?? 0}"),
              20.verticalSpace,
              _buildUserInfoItemView(
                      "账号",
                      controller.userService.user.account != null &&
                              controller.userService.user.account!.isNotEmpty
                          ? controller.userService.user.account!
                          : "未绑定")
                  .onOpaqueTap(() {
                showInputAlertDialog(Get.context!,
                    child: LoginRegisterDialogView(
                      isHaveAccount:
                      controller.userService.user.account != null &&
                          controller.userService.user.account!.isNotEmpty,
                    ));
                // if (controller.userService.user.account != null &&
                //     controller.userService.user.account!.isNotEmpty) {
                //   Get.toNamed(Routes.mineLoginRegister, arguments: true);
                // } else {
                //   Get.toNamed(Routes.mineLoginRegister, arguments: false);
                // }
              }),
              20.verticalSpace,
              _buildSettingItemView(
                "账号安全",
                controller.userService.user.mobile != null &&
                        controller.userService.user.mobile!.isNotEmpty
                    ? controller.userService.user.mobile!
                    : "绑定手机号即送3天VIP",
                COLOR.themeSelectedColor,
                onTap: () {
                  if (controller.userService.user.mobile != null &&
                      controller.userService.user.mobile!.isNotEmpty) {
                    Get.toNamed(Routes.mineBindPhone, arguments: '更换手机号');
                  } else {
                    Get.toNamed(Routes.mineBindPhone, arguments: '绑定手机号');
                  }
                },
              ),
              if (!kIsWeb) 20.verticalSpace,
              if (!kIsWeb)
                Obx(() => _buildSettingItemView(
                      "清除浏览缓存",
                      controller.imageCacheSize.value,
                      COLOR.black,
                      onTap: () {
                        controller.clearImageCacheSize();
                      },
                    )),
            ],
          )),
    );
  }

  Widget _buildUserInfoItemView(String title, String value) {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: title,
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        TextView(
          text: value,
          fontSize: 13.w,
          color: COLOR.color_8e8e93,
        ),
        const Spacer(),
      ],
    );
  }

  _buildSettingItemView(String title, String value, Color textColor,
      {Function()? onTap}) {
    return Row(
      children: [
        TextView(
          text: title,
          fontSize: 14.w,
          color: COLOR.black,
        ),
        const Spacer(),
        Row(
          children: [
            TextView(
              text: value,
              fontSize: 13.w,
              color: textColor,
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 14.w,
              color: COLOR.color_8e8e93,
            ),
          ],
        ).onOpaqueTap(onTap)
      ],
    );
  }

  _buildSwitchView() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      child: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: controller.storageService
                .listenable([StorageKey.shortSettingAutoNext]),
            builder: (ctx, box, child) {
              final autoNext = controller.storageService.shortSettingAutoNext;
              return _buildSwitchItemView("自动播放", autoNext, onTap: () {
                controller.storageService.setShortSettings(autoNext: !autoNext);
              });
            },
          ),
          20.verticalSpace,
          ValueListenableBuilder(
            valueListenable: controller.storageService
                .listenable([StorageKey.shortSettingInquiry]),
            builder: (ctx, box, child) {
              final isInquiry = controller.storageService.shortSettingInquiry;
              return _buildSwitchItemView("付费询问", isInquiry, onTap: () {
                controller.storageService
                    .setShortSettings(isInquiry: !isInquiry);
              });
            },
          )
        ],
      ),
    );
  }

  _buildSwitchItemView(String title, bool isOpen, {Function()? onTap}) {
    return Row(
      children: [
        TextView(
          text: title,
          fontSize: 14.w,
          color: COLOR.black,
        ),
        const Spacer(),
        ImageView(
          src: isOpen
              ? AppImagePath.mine_switch_open
              : AppImagePath.mine_switch_close,
          width: 45.w,
          height: 25.w,
        ).onOpaqueTap(onTap),
      ],
    );
  }
}

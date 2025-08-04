import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'invite_code_page_controller.dart';

class InviteCodePage extends GetView<InviteCodePageController> {
  const InviteCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return AppBgView(
      imagePath: AppImagePath.mine_invite_code_bg,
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
            iconTheme: const IconThemeData(color: COLOR.white),
          ),
          100.verticalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ImageView(
                  src: AppImagePath.mine_invite_code_title,
                  height: 50.w,
                ),
                40.verticalSpace,
                SizedBox(
                  height: 45.w,
                  child: TextField(
                    controller: controller.inviteCodeController,
                    decoration: InputDecoration(
                      hintText: '请输入邀请码',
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
                    inputFormatters: [
                      LengthLimitingTextInputFormatter(6),
                      FilteringTextInputFormatter.allow(
                          RegExp(r'^[0-9a-zA-Z]*$')),
                    ],
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
                  ),
                ),
                40.verticalSpace,
                AppBgView(
                  height: 40.w,
                  radius: 20.w,
                  backgroundColor: COLOR.themeSelectedColor,
                  text: '确认',
                  textSize: 15.w,
                  textColor: COLOR.white,
                  onTap: () {
                    controller.submitInviteCode();
                  },
                ),
              ],
            ).marginHorizontal(15.w),
          ),
        ],
      ),
    );
  }
}

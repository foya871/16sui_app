import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/provinces_city/provinces_city_dialog.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../routes/routes.dart';
import 'edit_page_controller.dart';

class EditPage extends GetView<EditPageController> {
  const EditPage({super.key});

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
        title: const Text("编辑资料"),
        actions: [
          TextView(
            text: "保存",
            color: COLOR.themeSelectedColor,
            fontSize: 14.w,
          ).onOpaqueTap(() {
            controller.save();
          }),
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
          child: Column(
            children: [
              10.verticalSpace,
              Obx(() => ImageView(
                    src: controller.userAvatar.value,
                    width: 65.w,
                    height: 65.w,
                    borderRadius: BorderRadius.circular(32.5.w),
                    defaultPlace: AppImagePath.app_default_avatar,
                  ).onOpaqueTap(() {
                    controller.uploadAvatar();
                  })),
              5.verticalSpace,
              TextView(
                text: '修改头像',
                fontSize: 15.w,
                color: COLOR.black,
              ),
              15.verticalSpace,
              _buildUserInfoView(),
            ],
          ),
        )),
        AppBgView(
          height: 50.w,
          radius: 5.w,
          backgroundColor: COLOR.black.withValues(alpha: 0.7),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            children: [
              TextView(
                text: "完成资料编辑即可领取一次性奖励",
                fontSize: 13.w,
                color: COLOR.white,
              ),
              const Spacer(),
              AppBgView(
                width: 74.w,
                height: 23.w,
                radius: 13.w,
                border: Border.all(color: COLOR.themeSelectedColor, width: 1.w),
                text: '去领取',
                textColor: COLOR.themeSelectedColor,
                textSize: 13.w,
                onTap: () {
                  Get.toNamed(Routes.mineLottery);
                },
              ),
            ],
          ),
        ),
        30.verticalSpace,
      ],
    ).marginHorizontal(15.w);
  }

  _buildUserInfoView() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.w),
      child: Column(
        children: [
          _buildUserNameView(),
          20.verticalSpace,
          _buildUserSexView(),
          20.verticalSpace,
          _buildUserAgeView(),
          20.verticalSpace,
          _buildUserTagView(),
          20.verticalSpace,
          _buildUserCityView(),
        ],
      ),
    );
  }

  ///昵称
  _buildUserNameView() {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: "昵称",
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        Expanded(
            child: TextField(
          controller: controller.userNameController,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.black,
          ),
          decoration: InputDecoration(
            hintText: "请输入用户名",
            hintStyle: TextStyle(
              fontSize: 13.w,
              color: COLOR.color_8e8e93,
            ),
            border: InputBorder.none,
          ),
        )),
        ImageView(
          src: AppImagePath.mine_edit,
          width: 14.w,
          height: 14.w,
        ),
      ],
    );
  }

  ///性别
  _buildUserSexView() {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: "性别",
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        Expanded(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildCheckBox("男", 2),
            _buildCheckBox("女", 1),
            _buildCheckBox("保密", 0),
          ],
        )),
      ],
    );
  }

  _buildCheckBox(String text, int index) {
    return Obx(() => Row(
          children: [
            Icon(
              controller.userSex.value == index
                  ? Icons.radio_button_checked_outlined
                  : Icons.radio_button_off_outlined,
              color: controller.userSex.value == index
                  ? COLOR.themeSelectedColor
                  : COLOR.black,
              size: 15.w,
            ),
            10.horizontalSpace,
            TextView(text: text, fontSize: 13.w, color: COLOR.black),
          ],
        ).onOpaqueTap(() {
          controller.userSex.value = index;
        }));
  }

  ///年龄
  _buildUserAgeView() {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: "年龄",
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        Expanded(
          child: TextField(
            controller: controller.ageController,
            style: TextStyle(
              fontSize: 13.w,
              color: COLOR.black,
            ),
            decoration: InputDecoration(
              hintText: "请输入年龄",
              hintStyle: TextStyle(
                fontSize: 13.w,
                color: COLOR.color_8e8e93,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  ///标签
  _buildUserTagView() {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: "标签",
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        Obx(() => TextView(
              text: controller.tag.value,
              fontSize: 13.w,
              color: controller.tag.value != "交友、线下等"
                  ? COLOR.black
                  : COLOR.color_8e8e93,
            )).onOpaqueTap(showTagDialogView),
        // Expanded(
        //   child: TextField(
        //     controller: controller.tagController,
        //     style: TextStyle(
        //       fontSize: 13.w,
        //       color: COLOR.black,
        //     ),
        //     decoration: InputDecoration(
        //       hintText: "请输入标签",
        //       hintStyle: TextStyle(
        //         fontSize: 13.w,
        //         color: COLOR.color_8e8e93,
        //       ),
        //       border: InputBorder.none,
        //     ),
        //   ),
        // ),
      ],
    );
  }

  ///城市
  _buildUserCityView() {
    return Row(
      children: [
        SizedBox(
          width: 45.w,
          child: TextView(
            text: "城市",
            fontSize: 14.w,
            color: COLOR.black,
          ),
        ),
        20.horizontalSpace,
        Expanded(
            child: Row(
          children: [
            Obx(() => TextView(
                  text: controller.cityName.value,
                  fontSize: 13.w,
                  color: COLOR.color_8e8e93,
                )),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 14.w,
              color: COLOR.color_8e8e93,
            ),
          ],
        ).onOpaqueTap(() {
          showBottomSheetCityPicker(
              provincesCityData: controller.provincesCity,
              confirm: (result) {
                controller.cityCode.value = result.item3;
                controller.cityName.value = result.item4;
                Get.back();
              });
        })),
      ],
    );
  }

  showTagDialogView() {
    TextEditingController tagController1 = TextEditingController();
    TextEditingController tagController2 = TextEditingController();
    TextEditingController tagController3 = TextEditingController();
    showInputAlertDialog(Get.context!,
        title: "交友标签",
        content: _buildTagView(tagController1, tagController2, tagController3),
        onRightButton: () {
      final text1 = tagController1.text.trim();
      final text2 = tagController2.text.trim();
      final text3 = tagController3.text.trim();
      controller.tag.value = "$text1 $text2 $text3";
      if (controller.tag.value.isNotEmpty) {
        controller.tags.value = controller.tag.value.split(" ");
      }
    });
  }

  _buildTagView(
      TextEditingController tagController1,
      TextEditingController tagController2,
      TextEditingController tagController3) {
    return Column(
      children: [
        TextView(
          text: '设置交友标签，提升异性缘\n'
              '标签每个最多5个字，可设置1-3个',
          fontSize: 15.w,
          color: COLOR.black,
          textAlign: TextAlign.center,
        ),
        10.verticalSpace,
        _buildTagItemView("标签1", tagController1),
        10.verticalSpace,
        _buildTagItemView("标签2", tagController2),
        10.verticalSpace,
        _buildTagItemView("标签3", tagController3),
      ],
    );
  }

  _buildTagItemView(String title, TextEditingController controller) {
    return Row(
      children: [
        TextView(
          text: title,
          color: COLOR.black,
          fontSize: 13.w,
        ),
        7.horizontalSpace,
        Expanded(
            child: AppBgView(
          height: 35.w,
          radius: 5.w,
          backgroundColor: COLOR.color_f3f5f8,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: TextField(
            controller: controller,
            style: TextStyle(fontSize: 13.w, color: COLOR.black),
            decoration: InputDecoration(
              hintText: "请输入$title",
              hintStyle: TextStyle(fontSize: 13.w, color: COLOR.color_8e8e93),
              isCollapsed: true,
              border: InputBorder.none,
            ),
            inputFormatters: [
              LengthLimitingTextInputFormatter(5),
            ],
          ),
        )),
      ],
    );
  }
}

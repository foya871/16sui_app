import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../utils/color.dart';
import 'promotional_page_controller.dart';

class PromotionalPage extends GetView<PromotionalPageController> {
  const PromotionalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              imagePath: AppImagePath.mine_promotional_head_bg,
              fit: BoxFit.fill,
              height: 210.h,
              child: Column(
                children: [
                  _buildAppBarView(),
                  10.verticalSpace,
                  _buildInfoView(),
                ],
              ),
            ),
          ),
          AppBgView(
            height: 44.w,
            radius: 22.w,
            backgroundColor: COLOR.themeSelectedColor,
            text: "立即提现",
            textSize: 15.w,
            textColor: COLOR.white,
            margin: EdgeInsets.symmetric(horizontal: 15.w),
            onTap: () => Get.toNamed(Routes.withdraw),
          ),
          15.verticalSpace,
          _buildPromotionalDataView(),
          15.verticalSpace,
          _buildPromotionalUserView(),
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
      title: const Text("推广数据"),
      actions: [
        TextView(
          text: '推广明细',
          fontSize: 15.w,
          color: COLOR.black,
        ).onOpaqueTap(() => Get.toNamed(Routes.minePromotionalDetails)),
        15.horizontalSpace,
      ],
    );
  }

  _buildInfoView() {
    return AppBgView(
      height: 134.w,
      imagePath: AppImagePath.mine_promotional_info_bg,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() => _buildInfoItemView(
              "可提现：", "${controller.promoteIncomeStat.value.bala ?? 0}")),
          40.horizontalSpace,
          Obx(() => _buildInfoItemView("总收益：",
              "${controller.promoteIncomeStat.value.promoteBalanceTotal ?? 0}")),
        ],
      ),
    );
  }

  _buildInfoItemView(String title, String value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextView(
          text: title,
          fontSize: 13.w,
          color: COLOR.color_111316,
        ),
        TextView(
          text: value,
          fontSize: 25.w,
          color: COLOR.color_111316,
        ),
      ],
    );
  }

  _buildPromotionalDataView() {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 15.w),
      child: Obx(() => Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDataItemView("当月收益(元)", "${controller.promoteIncomeStat.value.monthPromoteBalanceTotal ?? 0}"),
                  50.horizontalSpace,
                  _buildDataItemView("当月推广数", "${controller.promoteIncomeStat.value.monthPromotePersonNum ?? 0}"),
                ],
              ),
              15.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDataItemView("今日收益(元)", "${controller.promoteIncomeStat.value.todayPromoteBalanceTotal ?? 0}"),
                  50.horizontalSpace,
                  _buildDataItemView("今日推广数", "${controller.promoteIncomeStat.value.todayPromotePersonNum ?? 0}"),
                ],
              ),
            ],
          )),
    );
  }

  _buildPromotionalUserView() {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.color_f3f5f8,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildDataItemView("累计推广用户","${controller.promoteIncomeStat.value.promoteTotalPersonNum ?? 0}"),
          50.horizontalSpace,
          _buildDataItemView("累计付费用户", "${controller.promoteIncomeStat.value.promotePersonPayNum ?? 0}"),
        ],
      ),
    );
  }

  _buildDataItemView(String title, String value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextView(
          text: value,
          fontSize: 20.w,
          color: COLOR.black,
          fontWeight: FontWeight.w600,
        ),
        5.verticalSpace,
        TextView(
          text: title,
          fontSize: 13.w,
          color: COLOR.color_8e8e93,
        ),
      ],
    );
  }
}

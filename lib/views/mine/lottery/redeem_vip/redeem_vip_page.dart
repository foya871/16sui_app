import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/mine/redeem_vip_model.dart';
import 'package:years_old_16/utils/color.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import 'redeem_vip_page_controller.dart';

class RedeemVipPage extends GetView<RedeemVipPageController> {
  const RedeemVipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(  leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),title: const Text('兑换VIP')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoView(),
        Expanded(
          child: PagedListView.separated(
            pagingController: controller.pagingController,
            padding: EdgeInsets.symmetric(vertical: 20.w),
            builderDelegate: PagedChildBuilderDelegate<RedeemVipModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, value, index) => _buildItemView(value),
            ),
            separatorBuilder: (context, index) => 10.verticalSpace,
          ),
        ),
      ],
    ).marginAll(15.w);
  }

  _buildInfoView() {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.themeSelectedColor,
      padding: EdgeInsets.all(15.w),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextView(
            text: "我的萝莉币",
            color: COLOR.white,
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
          Obx(() => TextView(
                text:
                    "${controller.lotteryController.lotteryInfo.value.gold ?? 0}",
                color: COLOR.white,
                fontSize: 40.w,
                fontWeight: FontWeight.w600,
              )),
        ],
      ),
    );
  }

  _buildItemView(RedeemVipModel item) {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
      child: Row(
        children: [
          ImageView(
            src: AppImagePath.mine_lottery_icon_vip,
            width: 28.w,
            height: 28.w,
          ),
          10.horizontalSpace,
          TextView(
            text: item.desc ?? "",
            color: COLOR.color_111316,
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
          const Spacer(),
          TextView(
            text: "${item.integral}萝莉币",
            color: COLOR.themeSelectedColor,
            fontSize: 15.w,
            fontWeight: FontWeight.w500,
          ),
          10.horizontalSpace,
          AppBgView(
            width: 70.w,
            height: 28.w,
            radius: 14.w,
            backgroundColor: COLOR.themeSelectedColor,
            text: "兑换",
            textSize: 14.w,
            textColor: COLOR.white,
            onTap: () => controller.startRedeem(item.exchangeId ?? 0),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/notice_marquee_view.dart';
import 'package:years_old_16/components/pay/enum_pay.dart';
import 'package:years_old_16/components/pay/model/vip_model.dart';
import 'package:years_old_16/components/pay/pay_utils.dart';
import 'package:years_old_16/components/pay/pay_view.dart';
import 'package:years_old_16/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/pay/model/gold_model.dart';
import '../../../components/text_view.dart';
import 'vip_wallet_page_controller.dart';

class VipWalletPage extends GetView<VipWalletPageController> {
  const VipWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: TabBarView(
        controller: controller.tabController,
        children: [
          _buildVipBodyView().keepAlive,
          _buildGoldBodyView().keepAlive,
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
      centerTitle: true,
      title: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs,
        isScrollable: true,
        tabAlignment: TabAlignment.center,
        labelColor: COLOR.themeSelectedColor,
        unselectedLabelColor: COLOR.black,
        labelStyle: TextStyle(fontSize: 18.w, fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(fontSize: 18.w),
        indicator: EasyFixedIndicator(
            color: COLOR.themeSelectedColor, width: 20.w, height: 3.w),
        dividerHeight: 0,
      ),
      actions: [
        Obx(() => TextView(
              text: controller.tabIndex.value == 0 ? '开通记录' : '充值记录',
              color: COLOR.black,
              fontSize: 15.w,
            ).onOpaqueTap(
                () => Get.toNamed(Routes.mineRechargeRecord, arguments: {
                      "title": controller.tabIndex.value == 0 ? '开通记录' : '充值记录',
                      "tranType": controller.tabIndex.value == 0 ? 2 : 3,
                    }))),
        15.horizontalSpace,
      ],
    );
  }

  Widget _buildVipBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.verticalSpace,
                _buildVipView(),
                15.verticalSpace,
                Obx(() => TextView(
                      text: '开通VIP·专享${controller.currentRightsDesc.length}大权益',
                      fontSize: 15.w,
                      color: COLOR.black,
                    )),
                5.verticalSpace,
                _buildVipDescView(),
                10.verticalSpace,
                TextView(
                  text: '支付方式',
                  fontSize: 15.w,
                  color: COLOR.black,
                ),
                5.verticalSpace,
                Obx(() => PayView(
                      amount: (controller.currentVipCard.value.disPrice ?? 0)
                          .toDouble(),
                      payId: controller.currentVipCard.value.cardId ?? 0,
                      purType: PurTypeEnum.vip,
                      payType: controller.currentVipCard.value.types ?? [],
                      onPaySelected: (payModel) {
                        controller.mCurrentVipPayType = payModel;
                      },
                    )),
              ],
            ),
          ),
        ),
        10.verticalSpace,
        NoticeMarqueeView(isOtherAnn: false).marginHorizontal(15.w),
        10.verticalSpace,
        _buildVipBuyView(),
      ],
    );
  }

  ///VIP 列表
  _buildVipView() {
    return SizedBox(
      height: 140.h,
      child: Obx(() => ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.zero,
            itemCount: controller.vipList.length,
            itemBuilder: (context, index) =>
                _buildVipItemView(controller.vipList[index], index),
            separatorBuilder: (context, index) => 10.horizontalSpace,
          )),
    );
  }

  _buildVipItemView(VipModel item, int index) {
    var isShowType = 0.obs;
    if ((item.rebate ?? 0) > 0) {
      if (controller.userService.user.recharge == false) {
        isShowType.value = 1;
      }
    } else if (controller.countdowns[index] != null &&
        controller.countdowns[index]!.isNotEmpty) {
      isShowType.value = 2;
    } else {
      isShowType.value = 0;
    }

    return SizedBox(
      width: 178.w,
      height: 140.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Obx(() => AppBgView(
                height: 133.h,
                imagePath: controller.currentVipCard.value == item
                    ? AppImagePath.mine_vip_card_bg_checked
                    : AppImagePath.mine_vip_card_bg_unchecked,
                fit: BoxFit.fill,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.verticalSpace,
                    TextView(
                      text: item.cardName ?? "",
                      color: controller.currentVipCard.value == item
                          ? COLOR.white
                          : COLOR.color_8e8e93,
                      fontSize: 20.w,
                      wordSpacing: 1.58,
                    ),
                    8.verticalSpace,
                    TextView(
                      text: item.cardRemarks ?? "",
                      color: controller.currentVipCard.value == item
                          ? COLOR.white
                          : COLOR.color_8e8e93,
                      fontSize: 13.w,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        TextView(
                          text: "￥${item.disPrice ?? 0}",
                          color: controller.currentVipCard.value == item
                              ? COLOR.white
                              : COLOR.color_8e8e93,
                          fontSize: 20.w,
                        ),
                        TextView(
                          text: "￥${item.price ?? 0}",
                          color: controller.currentVipCard.value == item
                              ? COLOR.white
                              : COLOR.color_8e8e93,
                          fontSize: 15.w,
                          decorationColor:
                              controller.currentVipCard.value == item
                                  ? COLOR.white
                                  : COLOR.color_8e8e93,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ],
                    ),
                    10.verticalSpace,
                  ],
                ),
              )),
          if (item.remarks != null && item.remarks!.isNotEmpty)
            Positioned(
              top: 0,
              left: 0,
              child: AppBgView(
                height: 22.w,
                imagePath: AppImagePath.mine_vip_card_desc,
                padding: EdgeInsets.symmetric(horizontal: 5.w),
                text: item.remarks ?? "",
                textSize: 11.w,
                textColor: COLOR.black,
              ),
            ),
          Positioned(
            top: 0,
            right: 0,
            child: Obx(() {
              if (isShowType.value == 1) {
                return AppBgView(
                  height: 22.w,
                  imagePath: AppImagePath.mine_vip_card_time,
                  fit: BoxFit.fill,
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  text: "首充返现${(item.rebate ?? 0) * 100}%",
                  textSize: 11.w,
                  textColor: COLOR.white,
                );
              }
              if (isShowType.value == 2) {
                return AppBgView(
                  height: 22.w,
                  imagePath: AppImagePath.mine_vip_card_time,
                  fit: BoxFit.fill,
                  padding: EdgeInsets.symmetric(horizontal: 5.w),
                  text: "限时优惠：${controller.countdowns[index]}",
                  textSize: 11.w,
                  textColor: COLOR.white,
                );
              }
              return SizedBox.shrink();
            }),
          ),
        ],
      ),
    ).onOpaqueTap(() {
      controller.currentVipCard.value = item;
      controller.currentRightsDesc.value = item.desc ?? [];
    });
  }

  ///VIP权益
  _buildVipDescView() {
    return AppBgView(
      radius: 10.w,
      backgroundColor: COLOR.color_f3f5f8,
      padding: EdgeInsets.all(10.w),
      child: Obx(() => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: controller.currentRightsDesc.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10.w,
              crossAxisSpacing: 10.w,
              childAspectRatio: 72.w / 90.w,
            ),
            itemBuilder: (context, index) {
              RightsDesc item = controller.currentRightsDesc[index];
              return _buildVipDescItemView(item);
            },
          )),
    );
  }

  _buildVipDescItemView(RightsDesc item) {
    return Column(
      children: [
        ImageView(src: item.logo ?? "", width: 18.w, height: 18.w),
        5.verticalSpace,
        TextView(
          text: item.title ?? "",
          color: COLOR.color_111316,
          fontSize: 13.w,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        TextView(
          text: item.desc ?? "",
          color: COLOR.color_8e8e93,
          fontSize: 12.sp,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ).marginBottom(10.w);
  }

  ///购买按钮
  _buildVipBuyView() {
    return Row(
      children: [
        Expanded(
            flex: 1,
            child: AppBgView(
              height: 60.w,
              backgroundColor: COLOR.color_f3f5f8,
              child: ImageView(
                src: AppImagePath.mine_icon_function_down_6,
                width: 22.w,
                height: 22.w,
              ),
            )),
        Obx(() => Expanded(
              flex: 2,
              child: AppBgView(
                height: 60.w,
                backgroundColor: COLOR.color_63d2ff,
                onTap: () {
                  if (controller.currentVipCard.value.cardId != null &&
                      controller.currentVipCard.value.cardId != 0) {
                    PayUtils.checkPay(
                      amount: (controller.currentVipCard.value.disPrice ?? 0)
                          .toDouble(),
                      payNumber: 1,
                      purType: PurTypeEnum.vip,
                      source: 0,
                      payId: controller.currentVipCard.value.cardId ?? 0,
                      balance: controller.userService.assets.bala ?? 0,
                      currentPayType: controller.mCurrentVipPayType,
                      onSuccess: () {
                        showToast("充值成功");
                        controller.userService.updateAll();
                      },
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextView(
                          text:
                              "¥${controller.currentVipCard.value.disPrice ?? 0}",
                          fontSize: 15.w,
                          color: COLOR.white,
                        ),
                        TextView(
                          text:
                              "¥${controller.currentVipCard.value.price ?? 0}",
                          fontSize: 11.w,
                          color: COLOR.white,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: COLOR.white,
                        ),
                      ],
                    ),
                    TextView(
                      text: "立即开通",
                      fontSize: 18.w,
                      color: COLOR.white,
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }

  Widget _buildGoldBodyView() {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                10.verticalSpace,
                _buildGoldUserInfoView(),
                15.verticalSpace,
                _buildGoldView(),
                15.verticalSpace,
                TextView(
                  text: '支付方式',
                  fontSize: 15.w,
                  color: COLOR.black,
                ),
                5.verticalSpace,
                Obx(() => PayView(
                      amount: (controller.currentGoldCard.value.price ?? 0)
                          .toDouble(),
                      payId: controller.currentGoldCard.value.goldId ?? 0,
                      purType: PurTypeEnum.vip,
                      payType: controller.currentGoldCard.value.types ?? [],
                      onPaySelected: (payModel) {
                        controller.mCurrentGoldPayType = payModel;
                      },
                    )),
              ],
            ),
          ),
        ),
        10.verticalSpace,
        NoticeMarqueeView(isOtherAnn: false).marginHorizontal(15.w),
        10.verticalSpace,
        _buildGoldBuyView(),
      ],
    );
  }

  _buildGoldUserInfoView() {
    return AppBgView(
      radius: 5.w,
      backgroundColor: COLOR.themeSelectedColor,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TextView(
                text: "金币余额",
                fontSize: 15.w,
                color: COLOR.white,
              ),
              const Spacer(),
              Row(
                children: [
                  TextView(
                    text: "金币明细",
                    fontSize: 15.w,
                    color: COLOR.white,
                  ),
                  5.horizontalSpace,
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 14.w,
                    color: COLOR.white,
                  ),
                ],
              ).onOpaqueTap(() {
                Get.toNamed(Routes.mineRechargeRecord, arguments: {
                  "title": "金币明细",
                  "tranType": 1,
                });
              }),
            ],
          ),
          Obx(() => TextView(
                text: '${controller.userService.assets.gold ?? 0}',
                fontSize: 40.w,
                color: COLOR.white,
              ))
        ],
      ),
    );
  }

  _buildGoldView() {
    return Obx(() => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.goldList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 10.w,
            childAspectRatio: 1.1,
          ),
          itemBuilder: (context, index) {
            return _buildGoldItemView(controller.goldList[index]);
          },
        ));
  }

  _buildGoldItemView(GoldModel item) {
    var isShowType = 0.obs;
    if ((item.rebate ?? 0) > 0) {
      if (controller.userService.user.recharge == false) {
        isShowType.value = 1;
      }
    } else if ((item.freeGoldNum ?? 0) > 0) {
      isShowType.value = 2;
    } else {
      isShowType.value = 0;
    }

    return Obx(() => Stack(
          children: [
            Positioned(
                top: 10.w,
                left: 0,
                right: 0,
                bottom: 0,
                child: AppBgView(
                  backgroundColor: controller.currentGoldCard.value == item
                      ? COLOR.transparent
                      : COLOR.color_f3f5f8,
                  border: controller.currentGoldCard.value == item
                      ? Border.all(color: COLOR.themeSelectedColor, width: 1.w)
                      : null,
                  radius: 8.w,
                  onTap: () {
                    controller.currentGoldCard.value = item;
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextView(
                        text: "${item.goldNum ?? 0}金币",
                        fontSize: 18.w,
                        color: controller.currentGoldCard.value == item
                            ? COLOR.themeSelectedColor
                            : COLOR.color_8e8e93,
                        fontWeight: FontWeight.bold,
                      ),
                      5.verticalSpace,
                      TextView(
                        text: "¥${item.price ?? 0}",
                        fontSize: 18.w,
                        color: controller.currentGoldCard.value == item
                            ? COLOR.themeSelectedColor
                            : COLOR.color_8e8e93,
                      ),
                    ],
                  ),
                )),
            Obx(() {
              if (isShowType.value == 1) {
                return Positioned(
                  top: 0,
                  right: 0,
                  child: AppBgView(
                    height: 22.w,
                    imagePath: AppImagePath.mine_vip_card_time,
                    fit: BoxFit.fill,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    text: "首充返现${(item.rebate ?? 0) * 100}%",
                    textSize: 11.w,
                    textColor: COLOR.white,
                  ),
                );
              }
              if (isShowType.value == 2) {
                return Positioned(
                    top: 0,
                    left: 0,
                    child: AppBgView(
                      decoration: BoxDecoration(
                        color: const Color(0xFFffe763),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.w),
                          bottomRight: Radius.circular(8.w),
                        ),
                      ),
                      padding:
                          EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.w),
                      text: '赠送${item.freeGoldNum ?? 0}金币',
                      textSize: 12.w,
                      textColor: COLOR.black,
                    ));
              }
              return SizedBox.shrink();
            }),
          ],
        ));
  }

  _buildGoldBuyView() {
    return Row(
      children: [
        Expanded(
            flex: 1,
            child: AppBgView(
              height: 60.w,
              backgroundColor: COLOR.color_f3f5f8,
              child: ImageView(
                src: AppImagePath.mine_icon_function_down_6,
                width: 22.w,
                height: 22.w,
              ),
            )),
        Obx(() => Expanded(
              flex: 2,
              child: AppBgView(
                height: 60.w,
                backgroundColor: COLOR.color_63d2ff,
                onTap: () {
                  if (controller.currentGoldCard.value.goldId != null &&
                      controller.currentGoldCard.value.goldId != 0) {
                    PayUtils.checkPay(
                      amount: (controller.currentGoldCard.value.price ?? 0)
                          .toDouble(),
                      payNumber: 1,
                      purType: PurTypeEnum.gold,
                      source: 0,
                      payId: controller.currentGoldCard.value.goldId ?? 0,
                      balance: controller.userService.assets.bala ?? 0,
                      currentPayType: controller.mCurrentGoldPayType,
                      onSuccess: () {
                        showToast("充值成功");
                        controller.userService.updateAll();
                      },
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextView(
                          text:
                              "¥${controller.currentGoldCard.value.price ?? 0}",
                          fontSize: 15.w,
                          color: COLOR.white,
                        ),
                      ],
                    ),
                    TextView(
                      text: "立即充值",
                      fontSize: 18.w,
                      color: COLOR.white,
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}

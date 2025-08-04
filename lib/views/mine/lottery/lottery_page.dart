import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:marqueer/marqueer.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/mine/check_in_daily_benefits_model.dart';
import 'package:years_old_16/model/mine/winning_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import 'custom_wheel.dart';
import 'lottery_page_controller.dart';

class LotteryPage extends GetView<LotteryPageController> {
  const LotteryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_160329,
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeadView(),
          // 福利任务列表
          _buildTaskList(),
        ],
      ),
    );
  }

  ///头部信息
  Widget _buildHeadView() {
    return AppBar(
      automaticallyImplyLeading: false,
      flexibleSpace: AppBgView(
        imagePath: AppImagePath.mine_lottery_head_bg,
        fit: BoxFit.fill,
        height: 500.h,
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
              iconTheme: const IconThemeData(color: COLOR.white),
              title: const TextView(text: "福利抽奖", color: COLOR.white),
              actions: [
                TextButton(
                  onPressed: () {
                    Get.toNamed(Routes.mineLotteryRecord);
                  },
                  child: TextView(
                      text: "奖励记录", color: COLOR.white, fontSize: 15.w),
                ),
              ],
            ),
            10.verticalSpace,
            Obx(() => RichTextView(
                  text:
                      '萝莉币几乎可用于所有金币消费的抵扣\n我的萝莉币：${controller.lotteryInfo.value.gold ?? 0}',
                  specifyTexts: ['${controller.lotteryInfo.value.gold ?? 0}'],
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  highlightStyle: TextStyle(
                    color: COLOR.color_F39800,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                )),
            15.verticalSpace,
            _buildWheelViews(),
            15.verticalSpace,
            _buildMarquesView(),
          ],
        ),
      ),
    );
  }

  ///抽奖转盘
  _buildWheelViews() {
    return Obx(() => CustomWheel(
          size: 345.w,
          items: controller.wheels.map((item) => item.prizeName ?? "").toList(),
          backgroundImage: AppImagePath.mine_lottery_wheel_bg,
          contentBuilder: (startSpin) {
            return SizedBox(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ImageView(
                    src: AppImagePath.mine_lottery_pointer,
                    width: 114.w,
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextView(
                        text: (controller.lotteryInfo.value.lotteryNum ?? 0) > 0
                            ? "免费"
                            : "点击",
                        color: COLOR.white,
                        fontSize: 22.w,
                      ),
                      Obx(() => TextView(
                            text: (controller.lotteryInfo.value.lotteryNum ??
                                        0) >
                                    0
                                ? "${controller.lotteryInfo.value.lotteryNum ?? 0}次"
                                : "抽奖",
                            color: COLOR.color_fee900,
                            fontSize: 22.w,
                          )),
                    ],
                  ),
                ],
              ).onOpaqueTap(() {
                if (controller.isSpinning) {
                  return;
                }
                if ((controller.lotteryInfo.value.lotteryNum ?? 0) <= 0 &&
                    (controller.lotteryInfo.value.gold ?? 0) <
                        (controller.lotteryInfo.value.lotteryPrice ?? 0)) {
                  showToast('快去做任务赚取萝莉币吧');
                  return;
                }
                startSpin();
              }),
            );
          },
          onResult: () async {
            if (controller.isSpinning) {
              return -1;
            }
            final resultIndex = await controller.startSpin();
            return resultIndex;
          },
          onFinish: (resultIndex) {
            if (resultIndex < 0) {
              return;
            }
            final String prizeName =
                controller.wheels[resultIndex].prizeName ?? "";
            SmartDialog.show(
              onMask: () => dismiss(),
              builder: (context) {
                return AppBgView(
                  height: 312.h,
                  imagePath: AppImagePath.mine_lottery_dialog_award_bg,
                  fit: BoxFit.fill,
                  margin: EdgeInsets.symmetric(horizontal: 40.w),
                  onTap: () => dismiss(),
                  child: TextView(
                    text: prizeName,
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w600,
                  ).marginTop(112.h),
                );
              },
            );
          },
        ));
  }

  ///中奖记录
  _buildMarquesView() {
    return SizedBox(
      height: 30.w,
      child: Obx(() {
        if (controller.winnings.isEmpty) {
          return const SizedBox.shrink();
        }
        return Marqueer.builder(
          itemCount: controller.winnings.length,
          interaction: false,
          direction: MarqueerDirection.ttb,
          scrollablePointerIgnoring: true,
          itemBuilder: (context, index) {
            return _buildMarqueerItemView(controller.winnings[index]);
          },
          separatorBuilder: (_, __) => 5.verticalSpace,
        );
      }),
    );
  }

  _buildMarqueerItemView(WinningModel item) {
    String nickName = item.nickName ?? "";
    //昵称保留第一个和最后一个，其余用***代替
    if (nickName.length > 2) {
      nickName =
          "${nickName.substring(0, 1)}***${nickName.substring(nickName.length - 1)}";
    }
    return Center(
      child: RichTextView(
        text: '恭喜用户 $nickName 获得${item.prizeName ?? ""}',
        specifyTexts: ['获得${item.prizeName ?? ""}'],
        style: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        highlightStyle: TextStyle(
          color: COLOR.color_FCD34C,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
        maxLines: 1,
      ),
    );
  }

  Widget _buildTaskList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            TextView(text: '福利任务', color: COLOR.white, fontSize: 15.w),
            5.horizontalSpace,
            TextView(text: '每日零点重置', color: COLOR.color_8e8e93, fontSize: 12.w),
            const Spacer(),
            AppBgView(
              width: 75.w,
              height: 26.w,
              radius: 13.w,
              backgroundColor: COLOR.white,
              text: "兑换VIP",
              textColor: COLOR.color_111316,
              textSize: 14.w,
              onTap: () => Get.toNamed(Routes.mineLotteryRedeemVip),
            ),
          ],
        ),
        10.verticalSpace,
        Obx(() => ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: controller.welfareMissions.length,
              itemBuilder: (context, index) {
                return _buildTaskItemView(controller.welfareMissions[index]);
              },
              separatorBuilder: (context, index) => 10.verticalSpace,
            )),
        15.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextView(text: '新手任务', color: COLOR.white, fontSize: 15.w),
            5.horizontalSpace,
            TextView(text: '仅首次', color: COLOR.color_8e8e93, fontSize: 12.w),
          ],
        ),
        15.verticalSpace,
        Obx(() => ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: controller.newbieMission.length,
              itemBuilder: (context, index) {
                return _buildTaskItemView(controller.newbieMission[index]);
              },
              separatorBuilder: (context, index) => 10.verticalSpace,
            )),
        10.verticalSpace,
      ],
    ).marginHorizontal(15.w);
  }

  _buildTaskItemView(CheckInDailyBenefitsModel item) {
    return AppBgView(
      height: 50.w,
      backgroundColor: COLOR.color_3a0a68,
      radius: 10.w,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          ImageView(
            src: item.loge ?? "",
            width: 28.w,
            height: 28.w,
            borderRadius: BorderRadius.circular(14.w),
          ),
          10.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: item.dailyBenefitName ?? "",
                  color: COLOR.white,
                  fontSize: 14.w,
                  maxLines: 1,
                ),
                TextView(
                  text: controller.getGiftToString(item.checkinGiftList ?? []),
                  color: COLOR.white.withOpacity(0.8),
                  fontSize: 12.w,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          10.horizontalSpace,
          AppBgView(
            width: 75.w,
            height: 26.w,
            radius: 13.w,
            backgroundColor: item.whetherStatus == 2
                ? COLOR.white
                : COLOR.white.withValues(alpha: 0.6),
            text: item.dailyBenefitName == '每日启动app'
                ? '已完成'
                : item.whetherStatus == 2
                    ? "去完成"
                    : "已完成",
            textColor: COLOR.black,
            textSize: 14.w,
            onTap: () {
              if (item.whetherStatus == 2) {
                controller.onClickTaskItem(item.dailyBenefitName ?? '');
              }
            },
          ),
        ],
      ),
    );
  }
}

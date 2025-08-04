import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/popup/bottomsheet/base_confirm_buy_bottom_sheet.dart';
import 'package:years_old_16/components/swipe_cards/swipe_card.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/meet/meet_user_list_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/meet/meet_controller.dart';

import '../../components/ad/ad_info_model.dart';

class MeetPage extends GetView<MeetController> {
  const MeetPage({super.key});

  _buildConfirmUnlock(MeetUserListModel model) {
    BaseConfirmBuyBottomSheet(
        price: model.unlockGold?.toDouble() ?? 0,
        onTapPay: (int payType) {
          final result = controller.confirmUnlockUser(model, payType);
          if (!result) {
            EasyToast.show("金币不足,暂无法支付");
          } else {
            Get.back();
          }
        },
        onTapRecharge: () {
          Get.toWallet();
        }).show();
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        10.w.horizontalSpace,
        ImageView(
          src: AppImagePath.community_meet_previous,
          width: 54.w,
          height: 35.w,
        ).onOpaqueTap(() {
          controller.cardsController.undo();
        }),
        10.w.horizontalSpace,
        Obx(
          () => (controller.currentUser.value != null)
              ? ImageView(
                  src: AppImagePath.community_meet_dislike,
                  width: 94.w,
                  height: 35.w,
                ).onOpaqueTap(
                  () {
                    if (controller.currentUser.value?.meetUserId == null) {
                      return;
                    }
                    controller.networkForUnlikeUser(
                        "${controller.currentUser.value!.meetUserId}");
                  },
                )
              : const SizedBox.shrink(),
        ),
        const Spacer(),
        Obx(
          () => (controller.currentUser.value != null)
              ? ImageView(
                  src: controller.currentUser.value!.unlocked == true
                      ? AppImagePath.community_meet_like_selected
                      : AppImagePath.community_meet_like_normal,
                  width: 94.w,
                  height: 35.w,
                ).onOpaqueTap(
                  () {
                    if (controller.currentUser.value?.unlocked == true) {
                      Get.toMeetDetail(
                          meetUserId:
                              controller.currentUser.value!.meetUserId!);
                    } else {
                      _buildConfirmUnlock(controller.currentUser.value!);
                    }
                  },
                )
              : const SizedBox.shrink(),
        ),
        10.w.horizontalSpace,
        ImageView(
          src: AppImagePath.community_meet_next,
          width: 54.w,
          height: 35.w,
        ).onOpaqueTap(() {
          controller.cardsController.exitRight();
        }),
        10.w.horizontalSpace,
      ],
    );
  }

  _buildTopView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            ImageView(
              src: AppImagePath.community_meet_city_location,
              width: 12.w,
              height: 12.w,
            ),
            5.w.horizontalSpace,
            Obx(
              () => TextView(
                text: controller.city.value ?? "城市选择",
                color: COLOR.color_111316,
                fontSize: 14.w,
              ),
            )
          ],
        ).onOpaqueTap(
          () async {
            final result = await Get.toNamed(Routes.selectCity);
            if (result is Map && result['name'] != null) {
              controller.city.value = result['name']!;
              controller.fetchUserList();
            }
          },
        ),
        Row(
          children: [
            TextView(
              text: "翻牌子后自动跳转到资料页",
              color: COLOR.color_8e8e93,
              fontSize: 13.w,
            ),
            5.w.horizontalSpace,
            Obx(
              () => ImageView(
                src: controller.autoJump2Detail.value
                    ? AppImagePath.community_meet_auto_jump_selected
                    : AppImagePath.community_meet_auto_jump_noemal,
                width: 12.w,
                height: 12.w,
              ),
            )
          ],
        ).onOpaqueTap(
          () {
            controller.autoJump2Detail.value =
                !controller.autoJump2Detail.value;
          },
        ),
      ],
    );
  }

  _buildBottomADView(AdInfoModel ad) {
    return SizedBox(
      height: 55.w,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 49.w,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(4.w)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                5.w.horizontalSpace,
                ImageView(
                  src: ad.adImage ?? '',
                  borderRadius: BorderRadius.circular(5.w),
                  width: 37.w,
                  height: 37.w,
                ),
                5.w.horizontalSpace,
                Expanded(
                  child: Text(
                    ad.adName ?? '',
                    style: kTextStyle(Colors.white, fontsize: 13.w),
                    maxLines: 1,
                  ),
                ),
                3.horizontalSpace,
              ],
            ),
          ),
          Positioned(
            right: 0,
            top: 0,
            child: Image.asset(
              AppImagePath.app_default_close,
              width: 18.w,
              height: 18.w,
            ).onTap(() {
              controller.showAd.value = false;
            }),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.black,
            ),
            onPressed: () => Get.back(),
          ),
          title: TextView(
            text: "翻牌子",
            fontSize: 18.w,
          ),
          actions: [
            EasyButton(
              "解锁记录",
              textStyle: TextStyle(color: Colors.black, fontSize: 15.w),
              onTap: () {
                Get.toNamed(Routes.unlockRecord);
              },
            )
          ],
        ),
        body: SafeArea(
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              SwipeCards(
                controller: controller.cardsController,
                emptyBuilder: (context) {
                  return const NoData();
                },
              ).paddingOnly(top: 35.w, bottom: 59.w),
              Column(
                children: [
                  _buildTopView(),
                  const Spacer(),
                  Obx(() => controller.userList.isNotEmpty
                      ? _buildActionButtons()
                      : const SizedBox.shrink()),
                  14.w.verticalSpace,
                  Obx(
                    () => controller.ad.value != null && controller.showAd.value
                        ? _buildBottomADView(controller.ad.value!)
                        : SizedBox(
                            height: 55.w,
                          ),
                  ),
                  5.w.verticalSpace,
                ],
              ).paddingSymmetric(horizontal: 14.w),
            ],
          ),
        ));
  }
}

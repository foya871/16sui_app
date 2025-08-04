/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-22 21:27:02
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-30 19:02:38
 * @FilePath: /16sui_app/lib/views/meet/meet_detail/meet_detail_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:io';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad_banner/ad_banner.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/popup/dialog/base_confirm_dialog.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/meet/meet_user_detail_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/app_utils.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/meet/meet_detail/meet_detail_controller.dart';

import '../../../components/ad/ad_enum.dart';

class MeetDetailPage extends GetView<MeetDetailController> {
  const MeetDetailPage({super.key});

  _buildConfirmUnlock(MeetUserDetailModel model) {
    DialogUtils.showVipDialog(VipDialogType.dialogTypeVipSheet,
        goldNum: model.unlockGold?.toString(),
        showMovieTicket: false, onPayTypeSelected: (payType) {
      final result = controller.confirmUnlockUser(model, payType);
      if (!result) {
        EasyToast.show("金币不足,暂无法支付");
      } else {
        Get.back();
      }
    });
  }

  Widget _buildTopImageInfoView() {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        _buildImageViews(),
        _buildIndicator(),
      ],
    );
  }

  Widget _buildImageViews() {
    return SizedBox(
      height: 547.w,
      child: PageView(
        controller: controller.pageController,
        onPageChanged: (index) {
          controller.imageIndex.value = index;
        },
        children: controller.user.value!.bgImgs!.map((img) {
          return ImageView(
            src: img.url ?? "",
          );
        }).toList(),
      ),
    );
  }

  Widget _buildIndicator() {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      _buildUserInfoItem("${controller.user.value?.lockNum ?? 0}人喜欢"),
      5.w.horizontalSpace,
      _buildUserInfoItem("${controller.user.value?.commentNum ?? 0}人投诉"),
      const Spacer(),
      _buildUserInfoItem(
        "${controller.imageIndex.value + 1}/${controller.user.value?.bgImgs?.length ?? 0}",
      ),
    ]).paddingOnly(left: 14.w, right: 14.w, bottom: 10.w);
  }

  _buildUserInfoItem(String text) {
    return AppBgView(
      text: text,
      textColor: Colors.white,
      height: 20.w,
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      backgroundColor: COLOR.color_111316.withValues(alpha: 0.8),
      borderRadius: BorderRadius.circular(2.w),
    );
  }

  Widget _buildUserInfo() {
    return Row(
      children: [
        Expanded(
          child: TextView(
            text: controller.user.value!.nickName ?? "",
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: COLOR.color_151515,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        5.w.horizontalSpace,
        AppBgView(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          backgroundColor: COLOR.color_fc61d9.withValues(alpha: 0.1),
          height: 15.w,
          borderRadius: BorderRadius.circular(15.w / 2),
          child: Row(
            spacing: 5.w,
            children: [
              ImageView(
                src: AppImagePath.home_female,
                width: 8.w,
                height: 8.w,
              ),
              TextView(
                text: "${controller.user.value!.age ?? 0}",
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: COLOR.color_fc61d9,
              )
            ],
          ),
        ),
        const Spacer(),
        TextView(
          text: serviceInfoText,
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: COLOR.color_FF4a78,
        )
      ],
    ).paddingHorizontal(10.w);
  }

  String get serviceInfoText {
    final price = controller.user.value!.price == null
        ? ""
        : "${controller.user.value!.price}/P";
    final nightPrice = controller.user.value!.nightPrice == null
        ? ""
        : "${controller.user.value!.nightPrice}/晚";
    final monthPrice = controller.user.value!.monthPrice == null
        ? ""
        : "${controller.user.value!.monthPrice}/月";
    return "￥${[
      price,
      nightPrice,
      monthPrice
    ].whereNot((e) => e.isEmpty).join("，")}";
  }

  Widget _buildServiceInfoView() {
    return AppBgView(
      padding: EdgeInsets.fromLTRB(10.w, 20.w, 10.w, 16.w),
      backgroundColor: COLOR.color_f3f5f8,
      borderRadius: BorderRadius.circular(8.w),
      child: Column(
        spacing: 2.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TextView(
            text: "TA的资料",
            color: COLOR.color_151515,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
          5.w.verticalSpaceFromWidth,
          _buildServiceInfoItemView(
              "所在地区：", controller.user.value!.areaName ?? ""),
          _buildServiceInfoItemView("消费情况：", serviceInfoText),
          _buildServiceInfoItemView("消费形式：", "到店、空降、上门"),
          _buildServiceInfoItemView(
              "服务项目：", "${controller.user.value!.serviceTags?.join(",")}"),
          _buildServiceInfoItemView(
              "服务时间：", controller.user.value!.serviceTime ?? ""),
          15.verticalSpaceFromWidth,
        ],
      ),
    );
  }

  Widget _buildServiceInfoItemView(String key, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: key,
          color: COLOR.color_151515,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
        ),
        Expanded(
          child: TextView(
            text: value,
            color: COLOR.color_151515,
            fontSize: 12.w,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSendCommentView() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 35.w,
            decoration: BoxDecoration(
                color: COLOR.color_f3f5f8,
                borderRadius: BorderRadius.circular(35.w / 2)),
            child: Row(
              children: [
                15.w.horizontalSpace,
                if (controller.user.value?.isUnlock != true)
                  ImageView(
                    src: AppImagePath.community_meet_detail_lock_grey,
                    width: 12.w,
                    height: 12.w,
                  ),
                5.w.horizontalSpace,
                Text(
                  controller.user.value?.isUnlock == true
                      ? "请输入您的反馈～"
                      : '解锁可填写反馈',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 14.w,
                  ),
                ),
              ],
            ),
          ).onOpaqueTap(() {
            if (controller.user.value!.isUnlock == true) {
              controller.sendComment.parentId = 0;
              controller.sendComment.topId = 0;
              controller.showComm.value = true;
              controller.focusNode.requestFocus();
            } else {
              controller.showComm.value = false;
              _buildUnlockForSendCommentDialog();
            }
          }),
        ),
        15.w.horizontalSpace,
        Column(
          children: [
            Obx(
              () => ImageView(
                src: controller.user.value?.favorites == true
                    ? AppImagePath.community_collect
                    : AppImagePath.community_collect_no,
                width: 16.w,
                height: 16.w,
              ),
            ),
            TextView(
              text: "${controller.user.value?.lockNum ?? 0}",
              color: COLOR.color_8e8e93,
              fontSize: 13.w,
            )
          ],
        ).onOpaqueTap(() {
          controller.networkForLikeOrUnlike(
              controller.user.value?.favorites == false);
        }),
        5.horizontalSpace,
      ],
    );
  }

  Widget _buildSendCommentInputView() {
    return Container(
      width: 332.w,
      height: 44.w,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: COLOR.color_f3f5f8, borderRadius: BorderRadius.circular(6.w)),
      child: ValueListenableBuilder(
          valueListenable: controller.defaultText,
          builder: (context, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    focusNode: controller.focusNode,
                    maxLines: 1,
                    style: TextStyle(
                      color: COLOR.color_111316,
                      fontSize: 14.w,
                    ),
                    controller: controller.commTextController,
                    onChanged: (value) {
                      controller.sendComment.content = value;
                    },
                    onSubmitted: (value) {
                      if (value.isEmpty) {
                        controller.showComm.value = false;
                        return;
                      }
                      controller.showComm.value = false;
                    },
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.only(bottom: 10.w, left: 15.w),
                        hintText: value,
                        hintStyle: TextStyle(
                          color: COLOR.color_111316,
                          fontSize: 14.w,
                        ),
                        enabledBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                        focusedBorder: const UnderlineInputBorder(
                            borderSide:
                                BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
                  ),
                ),
                Image.asset(
                  AppImagePath.community_meet_send_comment,
                  width: 26.w,
                  height: 26.w,
                  color: COLOR.color_111316,
                ).onOpaqueTap(() {
                  controller.focusNode.unfocus();
                  if (controller.user.value!.isUnlock == true) {
                    controller.showComm.value = false;
                  } else {
                    _buildUnlockForSendCommentDialog();
                  }
                }),
                12.horizontalSpace,
              ],
            );
          }),
    );
  }

  Widget _buildBottomCommentView() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return SizedBox(
          width: double.infinity,
          child: value
              ? _buildSendCommentInputView().paddingBottom(2.w)
              : _buildSendCommentView(),
        );
      },
    );
  }

  _buildUnlockForSendCommentDialog() {
    BaseConfirmDialog(
      titleText: "温馨提示",
      descWidget: const TextView(
        text: "您还没解锁该楼凤，不能反馈",
        color: COLOR.color_666666,
        fontSize: 14,
      ).paddingBottom(16.w),
      cancelText: "取消",
      cancelBorderRadius: BorderRadius.circular(8.w),
      confirmText: "立即解锁",
      confirmBorderRadius: BorderRadius.circular(8.w),
      onConfirm: () {
        if (controller.user.value == null) {
          return;
        }
        _buildConfirmUnlock(controller.user.value!);
      },
    ).show();
  }

  Widget _buildOfficialTipView(String title, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ImageView(
              src: AppImagePath.community_meet_detail_official_tip,
              width: 12.w,
              height: 12.w,
            ),
            5.w.horizontalSpace,
            TextView(
              text: title,
              color: COLOR.color_FFAD60,
            ),
          ],
        ),
        Expanded(
          child: TextView(
            text: text,
            color: Colors.black,
            fontSize: 11.w,
          ),
        )
      ],
    );
  }

  Widget _buildContactView() {
    final isLocked = controller.user.value?.isUnlock == true;
    final lockText = "联系方式/地址已隐藏，${controller.user.value?.unlockGold ?? 0}金币解锁";
    final unlockText = controller.user.value?.contactDtl ?? "";
    final iconPath = isLocked
        ? AppImagePath.community_meet_detail_copy
        : AppImagePath.community_meet_detail_lock;

    if (isLocked) {
      return _buildContackInfo(iconPath, unlockText)
          .paddingHorizontal(10.w)
          .onOpaqueTap(() {
        controller.debounceClick.run(() {
          AppUtils.copyToClipboard(unlockText);
        });
      });
    }
    return Stack(
      children: [
        _buildContackInfo(iconPath, isLocked ? unlockText : lockText)
            .paddingTop(7.w),
        Positioned(
          top: 0,
          right: 0,
          child: AppBgView(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            backgroundColor: COLOR.color_FF4a78,
            height: 14.w,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(5.w),
              topRight: Radius.circular(5.w),
              bottomRight: Radius.circular(5.w),
            ),
            child: TextView(
              text: "${Consts.vipMaxDiscountTips} >",
              color: Colors.white,
              fontSize: 10.w,
            ),
            onTap: () {
              Get.toNamed(Routes.vip);
            },
          ),
        )
      ],
    ).paddingHorizontal(10.w).onOpaqueTap(() {
      if (controller.user.value?.meetUserId != null) {
        controller.networkForUnlockUser(controller.user.value!.meetUserId!, 1);
      }
    });
  }

  Widget _buildContackInfo(String iconPath, String contact) {
    return AppBgView(
      alignment: Alignment.center,
      height: 37.w,
      borderRadius: BorderRadius.circular(37.w / 2),
      backgroundColor: COLOR.color_63d2ff,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5.w,
        children: [
          TextView(
            text: contact,
            color: Colors.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
          ImageView(
            src: iconPath,
            width: 12.w,
            height: 12.w,
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Obx(() => controller.user.value == null
              ? const SizedBox.shrink()
              : CustomScrollView(slivers: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopImageInfoView(),
                      10.w.verticalSpaceFromWidth,
                      _buildUserInfo(),
                      10.w.verticalSpaceFromWidth,
                      Row(
                        spacing: 5.w,
                        children: [
                          ImageView(
                            src: AppImagePath.community_meet_detail_location,
                            width: 13.w,
                            height: 13.w,
                          ),
                          TextView(
                            text: controller.user.value?.cityName ?? "",
                            color: COLOR.color_8e8e93,
                            fontSize: 13.w,
                          )
                        ],
                      ).paddingLeft(10.w),
                      10.verticalSpaceFromWidth,
                      _buildOfficialTipView(
                              "官方提示：", "若遇对方要求支付定金，请提高警惕！要求提前付款都是骗子，请勿上当！")
                          .paddingHorizontal(10.w),
                      const AdBanner(adress: AdApiType.TOP_BANNER)
                          .marginOnly(
                        left: 10.w,
                        top: 10.w,
                        right: 10.w,
                        bottom: 10.w,
                      ),
                      _buildContactView(),
                      5.w.verticalSpaceFromWidth,
                      _buildOfficialTipView("注意：", "请勿添加QQ群")
                          .paddingHorizontal(10.w),
                      10.verticalSpaceFromWidth,
                      _buildServiceInfoView().paddingHorizontal(10.w),
                      14.verticalSpaceFromWidth,
                      _buildBottomCommentView().paddingHorizontal(10.w),
                      Get.mediaQuery.padding.bottom.verticalSpaceFromWidth,
                      if (GetPlatform.isAndroid) 20.verticalSpaceFromWidth,
                    ],
                  ).sliverBox,
                ])),
          Positioned(
            top: Get.mediaQuery.padding.top,
            left: 14.w,
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              color: Colors.black,
              onPressed: () => Get.back(),
            ),
          ),
          Positioned(
              top: Get.mediaQuery.padding.top,
              right: 15.w,
              child: TextView(
                text: "举报",
                color: Colors.black,
                fontSize: 15.w,
              ).onTap(() {
                // Get.toNamed(Routes.meetComplaintReport);
              })),
        ],
      ),
    );
  }
}

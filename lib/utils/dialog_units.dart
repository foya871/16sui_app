import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/popup/bottomsheet/base_confirm_buy_bottom_sheet.dart';
import 'package:years_old_16/components/popup/dialog/base_confirm_dialog.dart';
import 'package:years_old_16/components/popup/dialog/base_vip_dialog.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../services/user_service.dart';
import 'enum.dart';

enum VipDialogType {
  freeVideoNoTimes, //免费视频 无次数
  openVIP, // 开通享特权
  getDownloadNum, // 获取更多下载次数
  goldNotEnough, // 金币不足
  goldNotGameEnough, // 金币不足
  openVIP2Full, // 开通会员观看完整版
  openVIP2Download, // 开通会员享下载权限
  dialogTypeVipSheet, // 支付金币、萝莉币、观影券观看完整版
  aiMakeGoldNotEnough, //AI制作金币不足
}

class DialogUtils {
  static bool _uniqueShowing = false;
  static void showVipDialog(
    VipDialogType type, {
    String? goldNum,
    bool showMovieTicket = false,
    Function(int payType)? onPayTypeSelected,
    bool unique = false,
  }) async {
    if (unique) {
      if (_uniqueShowing) return;
      _uniqueShowing = true;
    }
    if (type == VipDialogType.openVIP2Download) {
      await BaseConfirmDialog(
        titleText: "下载到相册",
        descWidget: TextView(
          text: "您还不是会员哦～\n开通会员即可享下载权限，\n更有10w+萝莉资源免费看！",
          color: Colors.black,
          fontSize: 15.w,
          textAlign: TextAlign.center,
        ),
        confirmText: "立即开通",
        onConfirm: () => confirmAction(type),
      ).show();
    } else if (type == VipDialogType.dialogTypeVipSheet) {
      await BaseConfirmBuyBottomSheet(
        price: double.tryParse(goldNum ?? "0") ?? 0,
        showMovieTicket: showMovieTicket,
        onTapRecharge: () => confirmAction(type),
        onTapPay: (payType) {
          onPayTypeSelected?.call(payType);
        },
      ).show();
    } else {
      await BaseVipDialog(
        title: getVipDialogTitle(type, goldNum: goldNum),
        desc: getVipDialogDesc(type),
        confirmText: getVipDialogConfirmText(type),
        backImagePath: getVipDialogBackImagePath(type),
        onConfirm: () => confirmAction(type),
      ).show();
    }
    if (unique) {
      _uniqueShowing = false;
    }
  }

  static String getVipDialogTitle(VipDialogType type, {String? goldNum}) {
    var gold = double.tryParse(goldNum ?? '0.0') ?? 0.0;
    final discount = Get.find<UserService>().user.vipGoldVideoDis ?? 0.0;
    var finalPrice = '$gold';
    if (discount != 0.0) {
      double discountedPrice = gold * discount;
      double roundedPrice =
          double.parse(discountedPrice.toStringAsShort(2, RoundingMode.ceil));
      finalPrice = roundedPrice.toStringAsShort(2, RoundingMode.ceil);
    }

    switch (type) {
      case VipDialogType.openVIP:
        return "很遗憾，您还不是VIP";
      case VipDialogType.getDownloadNum:
        return "您剩余下载次数为0";
      case VipDialogType.goldNotEnough:
        return "支付$finalPrice金币观看完整版";
      case VipDialogType.aiMakeGoldNotEnough:
        return "支付$finalPrice金币生成作品";
      case VipDialogType.goldNotGameEnough:
        return "支付$finalPrice金币解锁游戏";
      case VipDialogType.openVIP2Full:
        return "开通会员观看完整版";
      case VipDialogType.freeVideoNoTimes:
        return "今日免费次数使用完毕";
      default:
        return "";
    }
  }

  static String getVipDialogDesc(VipDialogType type) {
    switch (type) {
      case VipDialogType.openVIP:
        return "开通VIP享超多特权";
      case VipDialogType.getDownloadNum:
        return "请前往升级VIP获取更多下载次数";
      case VipDialogType.goldNotEnough:
        return "很遗憾，您当前金币余额不足";
      case VipDialogType.aiMakeGoldNotEnough:
        return "很遗憾，您当前金币余额不足";
      case VipDialogType.goldNotGameEnough:
        return "很遗憾，您当前金币余额不足";
      case VipDialogType.openVIP2Full:
        return "开通会员，享100w+VIP资源免费看更有超多特权";
      case VipDialogType.freeVideoNoTimes:
        return "开通会员，享100w+VIP资源免费看更有超多特权";

      default:
        return "";
    }
  }

  static String getVipDialogConfirmText(VipDialogType type) {
    switch (type) {
      case VipDialogType.openVIP:
        return "前往开通";
      case VipDialogType.getDownloadNum:
        return "前往升级";
      case VipDialogType.goldNotEnough:
        return "充值金币";
      case VipDialogType.aiMakeGoldNotEnough:
        return "充值金币";
      case VipDialogType.goldNotGameEnough:
        return "充值金币";
      case VipDialogType.openVIP2Full:
        return "前往开通";
      case VipDialogType.freeVideoNoTimes:
        return "前往开通";
      default:
        return "";
    }
  }

  static String getVipDialogBackImagePath(VipDialogType type) {
    switch (type) {
      case VipDialogType.openVIP:
        return AppImagePath.app_default_vip_dialog_header_be_vip;
      case VipDialogType.getDownloadNum:
        return AppImagePath.app_default_vip_dialog_header_be_vip;
      case VipDialogType.goldNotEnough:
        return AppImagePath.app_default_vip_dialog_header_gold_lack;
      case VipDialogType.aiMakeGoldNotEnough:
        return AppImagePath.app_default_vip_dialog_header_gold_lack;
      case VipDialogType.goldNotGameEnough:
        return AppImagePath.app_default_vip_dialog_header_gold_lack;
      case VipDialogType.openVIP2Full:
        return AppImagePath.app_default_vip_dialog_header_shikan_end;
      case VipDialogType.freeVideoNoTimes:
        return AppImagePath.app_default_vip_dialog_header_shikan_end;
      default:
        return "";
    }
  }

  static void confirmAction(VipDialogType type) {
    final toWallet = type == VipDialogType.goldNotEnough ||
        type == VipDialogType.dialogTypeVipSheet ||
        type == VipDialogType.goldNotGameEnough ||
        type == VipDialogType.aiMakeGoldNotEnough;
    if (toWallet) {
      Get.back();
      Get.toWallet();
    } else {
      Get.toVip();
    }
  }
}

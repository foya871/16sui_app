import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/notice_service.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/mine/setting/login_register/login_register_dialog_view.dart';

import '../../services/user_service.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  final noticeService = Get.find<NoticeService>();
  var isFirstShow = false.obs;
  List<Tuple2> list1 = [];
  List<Tuple2> list2 = [];

  String appUrl = "";
  TextEditingController redeemCodeController = TextEditingController();

  @override
  void onInit() {
    initViewDatas();
    super.onInit();
    getAppUrl();
  }

  void initViewDatas() {
    list1.add(const Tuple2(AppImagePath.mine_icon_function_top_1, "消息中心"));
    list1.add(const Tuple2(AppImagePath.mine_icon_function_top_2, "金币充值"));
    list1.add(const Tuple2(AppImagePath.mine_icon_function_top_3, "AI脱衣"));
    list1.add(const Tuple2(AppImagePath.mine_icon_function_top_4, "分享赚钱"));
    list1.add(const Tuple2(AppImagePath.mine_icon_function_top_5, "福利抽奖"));

    ///
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_1, "我的购买"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_2, "我的喜欢"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_3, "我的互动"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_4, "获赞"));

    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_5, "浏览记录"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_8, "我的话题"));
    if (!kIsWeb) {
      list2.add(const Tuple2(AppImagePath.mine_icon_function_down_9, "我的下载"));
    }
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_6, "在线客服"));

    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_13, "VIP兑换码"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_12, "邀请码"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_7, "应用中心"));
    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_10, "帮助反馈"));

    list2.add(const Tuple2(AppImagePath.mine_icon_function_down_11, "关于我们"));
  }

  onClick(String title) {
    switch (title) {
      case '设置':
        Get.toNamed(Routes.mineSetting);
        break;
      case '编辑资料':
        if (userService.isBindAccount) {
          Get.toNamed(Routes.mineEdit);
        } else {
          showInputAlertDialog(Get.context!,
              child: const LoginRegisterDialogView(isHaveAccount: false));
          // Get.toNamed(Routes.mineLoginRegister, arguments: false);
        }
        break;
      case '发布':
        Get.toNamed(Routes.minePublish);
        break;
      case '收藏':
        Get.toNamed(Routes.mineCollect, arguments: '收藏');
        break;
      case '关注':
        Get.toNamed(Routes.mineFollowFan, arguments: '关注');
        break;
      case '粉丝':
        Get.toNamed(Routes.mineFollowFan, arguments: '粉丝');
        break;
      case 'VIP':
        Get.toVip();
        break;
      case '金币充值':
        Get.toWallet();
        break;
      case '消息中心':
        Get.toNamed(Routes.mineMessageCenter);
        break;
      case 'AI脱衣':
        jump2Ai();
        break;
      case '分享赚钱':
        Get.toShare();
        break;
      case '福利抽奖':
        Get.toNamed(Routes.mineLottery);
        break;
      case '我的购买':
        Get.toNamed(Routes.minePurchase);
        break;
      case '我的喜欢':
        Get.toNamed(Routes.mineLike);
        break;
      case '我的互动':
        Get.toNamed(Routes.mineInteraction);
        break;
      case '获赞':
        Get.toNamed(Routes.minePraiseMe);
        break;
      case '浏览记录':
        Get.toNamed(Routes.mineHistory);
        break;
      case '在线客服':
        kOnLineService();
        break;
      case '应用中心':
        if (appUrl.isEmpty) {
          showToast("暂无精品应用");
        } else {
          jumpExternalAddress(appUrl, null);
        }
        break;
      case '我的话题':
        Get.toNamed(Routes.mineTopic);
        break;
      case '我的下载':
        Get.toNamed(Routes.mineDownload);
        break;
      case '帮助反馈':
        Get.toNamed(Routes.mineFeedback);
        break;
      case '关于我们':
        Get.toNamed(Routes.mineAbout);
        break;
      case '邀请码':
        _showRedeemCodeDialog('邀请码', '请输入邀请码');
        break;
      case 'VIP兑换码':
        _showRedeemCodeDialog('VIP兑换码', '请输入VIP兑换码');
      default:
        break;
    }
  }

  getAppUrl() {
    Api.getRecommendH5Url().then((response) {
      if (response.isNotEmpty) {
        appUrl = response;
      }
    });
  }

  _showRedeemCodeDialog(String title, String hint) {
    showAlertDialog(
      Get.context!,
      title: title,
      content: AppBgView(
        height: 35.w,
        radius: 5.w,
        backgroundColor: COLOR.color_f3f5f8,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: TextField(
          controller: redeemCodeController,
          style: TextStyle(
            color: COLOR.themeSelectedColor,
            fontSize: 13.w,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: COLOR.color_9B9B9B, fontSize: 13.w),
            border: InputBorder.none,
            isCollapsed: true,
          ),
        ),
      ),
      onRightButton: () {
        final reCode = redeemCodeController.text.trim();
        if (reCode.isEmpty) {
          showToast(hint);
          return;
        }
        LoadingView.singleton
            .wrap(
                context: Get.context!,
                asyncFunction: () async {
                  if (title == '邀请码') {
                    return await Api.submitInviteCode(inviteCode: reCode);
                  } else {
                    return await Api.redeemVip(reCode: reCode);
                  }
                })
            .then((response) {
          redeemCodeController.clear();
          if (response) {
            _showRedeemSuccessfulDialog();
          }
        });
      },
    );
  }

  _showRedeemSuccessfulDialog() {
    SmartDialog.show(
      clickMaskDismiss: true,
      builder: (context) {
        return AppBgView(
          width: 300.w,
          height: 350.h,
          imagePath: AppImagePath.app_default_dialog_gain_bg,
          fit: BoxFit.fitWidth,
          alignment: Alignment.bottomCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextView(
                text: "兑换成功",
                fontSize: 18.w,
                color: COLOR.black,
                fontWeight: FontWeight.bold,
              ),
              25.verticalSpace,
              AppBgView(
                width: 150.w,
                height: 38.w,
                radius: 19.w,
                backgroundColor: const Color(0xff01deaf),
                text: "确定",
                textColor: COLOR.white,
                textSize: 15.w,
                onTap: () {
                  SmartDialog.dismiss();
                },
              ),
              40.verticalSpace,
            ],
          ),
        );
      },
    );
  }
}

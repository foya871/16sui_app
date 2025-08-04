import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../generate/app_image_path.dart';

class BaseConfirmBuyBottomSheet extends AbstractBottomSheet {
  ///
  String? titleText;
  TextStyle? titleStyle;
  Widget? titleWidget;

  ///
  VoidCallback? onTapClose;
  bool autoBackOnTapClose;

  ///
  String? desc1Text;
  TextStyle? desc1Style;
  Widget? desc1Widget;

  ///
  String? desc2Text;
  TextStyle? desc2Style;
  Widget? desc2Widget;

  ///
  double price;

  VoidCallback? onTapRecharge;
  Function(int payType)? onTapPay;
  bool autoBackOnTapConfirm;

  ///
  bool showMovieTicket;
  bool showLuoLiCoin;

  final payType = 1.obs;

  BaseConfirmBuyBottomSheet({
    this.titleText,
    this.titleStyle,
    this.titleWidget,
    this.onTapClose,
    this.autoBackOnTapClose = true,
    this.desc1Text,
    this.desc1Style,
    this.desc1Widget,
    this.desc2Text,
    this.desc2Style,
    this.desc2Widget,
    required this.price,
    this.autoBackOnTapConfirm = false,
    this.onTapPay,
    this.onTapRecharge,
    this.showMovieTicket = false,
    this.showLuoLiCoin = true,
  }) : super(
          isDismissible: true,
          backgroundColor: Colors.transparent,
          borderRadius: Styles.borderRaidus.top(10.w),
        );

  Widget _buildCloseButton() {
    return ImageView(
      src: AppImagePath.community_close02,
      width: 30.w,
      height: 30.w,
    ).paddingRight(10.w).onOpaqueTap(() {
      if (onTapClose != null) {
        onTapClose!();
      } else {
        Get.back();
      }
    });
  }

  Widget? _buildTitle() {
    Widget? widget = titleWidget;
    widget ??= Text(
      "本次需支付$price金币",
      style: titleStyle ??
          TextStyle(
            color: Styles.color.bgColor,
            fontSize: Styles.fontSize.lm,
            fontWeight: FontWeight.w600,
          ),
    );
    return widget;
  }

  Widget _buildDesc1() {
    if (desc1Widget != null) {
      return desc1Widget!;
    }
    return Text(
      desc1Text ?? "支付方式",
      style: desc1Style ??
          TextStyle(
            color: Styles.color.bgColor,
            fontSize: 15.w,
          ),
    );
  }

  Widget _buildDesc2() {
    if (desc2Widget != null) {
      return desc2Widget!;
    }
    if (!showLuoLiCoin) return const SizedBox.shrink();

    return Text(
      desc2Text ?? "1金币=10萝莉币",
      style: desc2Style ??
          TextStyle(
            color: COLOR.color_8e8e93,
            fontSize: 13.w,
          ),
    );
  }

  Widget _buildCoinBalance({
    required String iconPath,
    required String titleText,
    required String balanceText,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return AppBgView(
      height: 47.w,
      backgroundColor: COLOR.color_f3f5f8,
      border: Border.all(
        color: isSelected ? COLOR.color_63d2ff : Colors.transparent,
        width: 1.w,
      ),
      borderRadius: BorderRadius.circular(10.w),
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ImageView(
                src: iconPath,
                width: 27.w,
                height: 27.w,
              ),
              5.w.horizontalSpace,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: titleText,
                    color: Colors.black,
                    fontSize: 13.w,
                  ),
                  TextView(
                    text: balanceText,
                    color: Colors.black,
                    fontSize: 11.w,
                  ),
                ],
              )
            ],
          ).paddingHorizontal(8.w),
          if (isSelected)
            Positioned(
              top: 0,
              right: 0,
              child: ImageView(
                src: AppImagePath.app_default_pay_selected,
                width: 18.w,
                height: 18.w,
              ),
            )
        ],
      ),
    );
  }

  Widget _buildCoinBalanceWrapper(int type) {
    final userService = Get.find<UserService>();
    final isGold = type == 1;
    final isMovieTicket = type == 3;
    final goldNum = userService.assets.gold ?? 0;
    final loliNum = userService.assets.integral ?? 0;
    final ticketNum = userService.user.goldWatchNum ?? 0;

    return Obx(() {
      if (isMovieTicket) {
        return _buildCoinBalance(
          iconPath: AppImagePath.app_default_movie_tickets,
          titleText: "观影券",
          balanceText: "$ticketNum张",
          isSelected: type == payType.value,
          onTap: () {
            payType.value = type;
          },
        );
      }

      return _buildCoinBalance(
        iconPath: isGold
            ? AppImagePath.app_default_pay_gold_coin
            : AppImagePath.app_default_pay_loli_coin,
        titleText: isGold ? "金币" : "萝莉币",
        balanceText:
            "余额:${isGold ? goldNum.toStringAsShort() : loliNum.toStringAsShort()}",
        isSelected: type == payType.value,
        onTap: () {
          payType.value = type;
        },
      );
    });
  }

  /// 获取指定支付类型的折扣率
  double _getDiscount() {
    final userService = Get.find<UserService>();
    final isVip = userService.isVIP;

    if (!isVip) return 1.0;

    // 目前使用金币折扣率，将来可以扩展为不同币种的折扣率
    double discount = userService.user.vipGoldVideoDis ?? 1;
    return discount == 0 ? 1 : discount;
  }

  /// 获取支付类型的显示名称
  String _getPayTypeName(int payType) {
    switch (payType) {
      case 1:
        return "金币";
      case 2:
        return "萝莉币";
      case 3:
        return "观影券";
      default:
        return "金币";
    }
  }

  Widget _buildVIPOffers() {
    final userService = Get.find<UserService>();
    final isVip = userService.isVIP;
    final vipType = VipTypeEnum.fromType(userService.user.vipType!);
    double discount = _getDiscount();

    return AppBgView(
      height: 41.w,
      width: 355.w,
      backgroundColor: COLOR.color_E9F8FF,
      borderRadius: BorderRadius.circular(5.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        children: [
          TextView(
            text: isVip ? vipType.name : "很遗憾非会员暂无折扣哦",
            color: Colors.black,
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
          ),
          if (isVip)
            ImageView(
              src: AppImagePath.app_default_welfare,
              width: 24.w,
              height: 14.w,
            ).paddingLeft(5.w),
          const Spacer(),
          TextView(
            text: (isVip && discount != 1)
                ? "享金币购买${discount * 10}折优惠"
                : Consts.vipMaxDiscountTips,
            color: COLOR.color_63d2ff,
            fontSize: 13.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ).onTap(() => Get.toVip()),
    );
  }

  Widget _buildRecharge() {
    return EasyButton(
      "充值金币",
      width: 170.w,
      height: 37.w,
      borderRadius: BorderRadius.circular(37.w / 2),
      borderColor: COLOR.color_63d2ff,
      borderWidth: 1.w,
      backgroundColor: Colors.white,
      textStyle: TextStyle(
          color: COLOR.color_63d2ff,
          fontSize: 15.w,
          fontWeight: FontWeight.w500),
      onTap: () {
        onTapRecharge?.call();
        if (autoBackOnTapConfirm) {
          Get.back();
        }
      },
    );
  }

  Widget _buildPay() {
    return Obx(() {
      final userService = Get.find<UserService>();
      final isVip = userService.isVIP;
      double discount = _getDiscount();
      final payTypeName = _getPayTypeName(payType.value);

      // 根据支付类型计算实际价格
      double actualPrice = price;
      if (payType.value == 2) {
        // 萝莉币与金币比例是10:1
        actualPrice = price * 10;
      }

      // 支持金币和萝莉币的折扣显示
      String finalPrice = "";
      String savePrice = "";

      if (isVip && discount != 1) {
        // 计算折扣后的价格，向上取整到两位小数
        double discountedPrice = actualPrice * discount;
        double roundedPrice =
            double.parse(discountedPrice.toStringAsShort(2, RoundingMode.ceil));
        finalPrice =
            "${roundedPrice.toStringAsShort(2, RoundingMode.ceil)}$payTypeName";

        // 节省金额 = 原价 - 支付金额
        double savedAmount = actualPrice - roundedPrice;
        savePrice = "${savedAmount.toStringAsShort(2)}$payTypeName";
      }

      return Stack(
        clipBehavior: Clip.none,
        children: [
          EasyButton(
            "立即支付${finalPrice == "" ? "" : finalPrice}",
            width: 170.w,
            height: 37.w,
            borderRadius: BorderRadius.circular(37.w / 2),
            backgroundColor: COLOR.color_63d2ff,
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            onTap: () {
              if (autoBackOnTapConfirm) {
                Get.back();
              }
              onTapPay?.call(payType.value);
            },
          ),
          if (isVip && discount != 1)
            Positioned(
              top: -7.w,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 2.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: COLOR.color_63d2ff, width: 1.w),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(5.w),
                    bottomRight: Radius.circular(5.w),
                    topRight: Radius.circular(5.w),
                  ),
                ),
                child: TextView(
                  text: "节省$savePrice",
                  color: COLOR.color_63d2ff,
                  fontSize: 10.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildColumn() {
    Widget? title = _buildTitle();
    final desc1 = _buildDesc1();
    final desc2 = _buildDesc2();

    final children = <Widget>[];

    if (titleWidget != null) {
      children.add(titleWidget!);
    } else if (title != null) {
      children.add(title);
    }

    children.add(15.w.verticalSpace);
    final descWidget = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [desc1, desc2],
    );
    children.add(descWidget);

    children.add(10.w.verticalSpace);
    final coinWidget = Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 5.w,
      children: [
        Expanded(child: _buildCoinBalanceWrapper(1)),
        if (showLuoLiCoin) Expanded(child: _buildCoinBalanceWrapper(2)),
        if (showMovieTicket) Expanded(child: _buildCoinBalanceWrapper(3)),
      ],
    );

    children.add(coinWidget);
    children.add(15.w.verticalSpace);

    children.add(_buildVIPOffers());
    children.add(22.w.verticalSpace);

    final buttons = Row(
      spacing: 5.w,
      children: [_buildRecharge(), _buildPay()],
    );

    children.add(buttons);
    return Column(children: children);
  }

  @override
  Widget build() {
    final contentHeight = 303.w;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _buildCloseButton(),
        10.verticalSpaceFromWidth,
        Container(
          height: contentHeight,
          decoration:
              BoxDecoration(borderRadius: borderRadius, color: Colors.white),
          padding: EdgeInsets.only(
              top: 15.w,
              left: 10.w,
              right: 10.w,
              bottom: ScreenUtil().bottomBarHeight),
          alignment: Alignment.center,
          child: _buildColumn(),
        ),
      ],
    );
  }
}

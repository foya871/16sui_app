import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/easy_button.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

class ShortConfirmBuyVideoBottomSheet extends AbstractBottomSheet {
  final double price;
  final VoidCallback? onTapGoldBuy; // 传入表示金币足够, 按钮高亮，否则按钮灰
  // final VoidCallback? onTapCouponBuy; // 传入表示观影券足够, 按钮高亮，否则按钮灰
  ShortConfirmBuyVideoBottomSheet(
    this.price, {
    required this.onTapGoldBuy,
    // required this.onTapCouponBuy,
  });
  Widget _buildTitleRow() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 24.w),
          Text(
            '确认支付',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox.shrink(),
          // Image.asset(
          //   AppImagePath.short_close_dialog_white,
          //   width: 24.w,
          //   height: 24.w,
          // ).onTap(Get.back)
        ],
      );

  Widget _buildDesc1() => Text(
        '支持原创，支持作者',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 15.w,
          fontWeight: FontWeight.w500,
        ),
      );

  Widget _buildDesc2() => Text(
        '您的付费是作者创作更好内容的动力',
        style: TextStyle(
          color: COLOR.color_666666,
          fontSize: 14.w,
        ),
      );

  Widget _buildOneBtn(String text, VoidCallback? onTap) => EasyButton(
        text,
        width: 156.w,
        height: 40.w,
        textStyle: TextStyle(
          color: COLOR.white,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        backgroundColor:
            onTap == null ? COLOR.color_999999 : COLOR.themeSelectedColor,
        borderRadius: Styles.borderRadius.all(6.w),
        onTap: onTap,
      );

  Widget _buildBtns() => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildOneBtn('金币观看', onTapGoldBuy),
          // _buildOneBtn('观影券观看', onTapCouponBuy),
        ],
      );

  Widget _buildCost() => Text(
        '${price.toStringAsShort()}金币',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 24.w,
          fontWeight: FontWeight.w500,
        ),
      );

  @override
  Widget build() => Container(
        padding: EdgeInsets.only(left: 14.w, right: 14.w, top: 15.w),
        decoration: BoxDecoration(
          color: COLOR.white,
          borderRadius: Styles.borderRadius.top(12.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTitleRow(),
            35.verticalSpaceFromWidth,
            _buildDesc1(),
            9.verticalSpaceFromWidth,
            _buildDesc2(),
            34.verticalSpaceFromWidth,
            _buildCost(),
            46.verticalSpaceFromWidth,
            _buildBtns(),
            SizedBox(height: ScreenUtil().bottomBarHeight + 30.w),
          ],
        ),
      );
}

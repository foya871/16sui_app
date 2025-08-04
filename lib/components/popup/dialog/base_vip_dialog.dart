import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/popup/dialog/abstract_dialog.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

class BaseVipDialog extends AbstractDialog {
  final String title;
  final String desc;
  final String confirmText;
  final String? backImagePath;
  final VoidCallback onConfirm;

  BaseVipDialog({
    super.barrierDismissible,
    super.barrierColor,
    super.blur = true,
    required this.title,
    required this.desc,
    required this.confirmText,
    this.backImagePath,
    required this.onConfirm,
  }) : super(
          backgroundColor: Colors.transparent,
          borderRadius: BorderRadius.zero,
        );

  @override
  Widget build() {
    return SizedBox(
      width: 300.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildCloseButton(),
          _buildMainContent(),
        ],
      ),
    ).paddingBottom(35.w / 2);
  }

  Widget _buildMainContent() {
    const contentScale = 1480.0 / 1780.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ImageView(
          src: backImagePath ??
              AppImagePath.app_default_vip_dialog_header_be_vip,
          width: 300.w,
          height: 41.w,
        ),
        AppBgView(
          width: 300.w * contentScale,
          backgroundColor: COLOR.color_63d2ff,
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: AppBgView(
            backgroundColor: Colors.white,
            borderRadius: BorderRadius.circular(10.w),
            child: Column(
              children: [
                30.verticalSpaceFromWidth,
                _buildTitle(),
                10.verticalSpaceFromWidth,
                _buildDescription(),
                _buildBenefitCard(),
                10.verticalSpaceFromWidth,
              ],
            ),
          ),
        ),
        ImageView(
          src: AppImagePath.app_default_vip_dialog_segment,
          width: 300.w,
          height: 32.w,
        ),
        AppBgView(
          width: 300.w * contentScale,
          backgroundColor: COLOR.color_63d2ff,
          padding: EdgeInsets.only(bottom: 10.w),
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10.w),
            bottomRight: Radius.circular(10.w),
          ),
          child: _buildConfirmButton(),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return SizedBox(
      height: 22.5.w,
      child: TextView(
        text: title,
        fontSize: 16.w,
        color: Colors.black,
      ),
    );
  }

  Widget _buildDescription() {
    return SizedBox(
      height: 37.w,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: TextView(
          text: desc,
          fontSize: 13.w,
          color: Colors.black,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildBenefitCard() {
    return AppBgView(
      width: 214.w,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.w),
      backgroundColor: COLOR.color_63d2ff.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(10.w),
      child: EasyRichText(
        "限时福利：完成首次充值，可享受一定比例的充值返利还有机会获赠神秘大礼包",
        defaultStyle: TextStyle(
          fontSize: 13.w,
          color: COLOR.color_00b5ff,
        ),
        patternList: [
          EasyRichTextPattern(
            targetString: "首充返利：",
            style: TextStyle(
              fontSize: 13.w,
              color: COLOR.color_00b5ff,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
    return EasyButton(
      width: 150.w,
      height: 37.w,
      borderRadius: BorderRadius.circular(37.w / 2),
      backgroundColor: Colors.white,
      confirmText,
      textStyle: TextStyle(
        fontSize: 14.w,
        color: COLOR.color_63d2ff,
        fontWeight: FontWeight.w500,
      ),
      onTap: onConfirm,
    );
  }

  Widget _buildCloseButton() {
    return Align(
      alignment: Alignment.topRight,
      child: ImageView(
        src: AppImagePath.community_close02,
        width: 30.w,
        height: 30.w,
      ).paddingBottom(5.w).onOpaqueTap(() {
        Get.back();
      }),
    );
  }
}

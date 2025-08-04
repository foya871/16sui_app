import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/utils/color.dart';

///自定义toast
showToast(String message) {
  SmartDialog.showToast(
    message,
    alignment: Alignment.center,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: COLOR.translucent_50,
          borderRadius: BorderRadius.circular(5.w),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Text(
          message,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
          ),
        ),
      );
    },
  );
}

dismiss({String? tag}) {
  SmartDialog.dismiss(tag: tag);
}

showAlertDialog(
  BuildContext context, {
  double? width,
  double? height,
  Widget? titleWidget,
  String? title,
  TextStyle? titleTextStyle,
  Color? titleTextColor,
  String? message,
  TextStyle? messageTextStyle,
  Color? messageTextColor,
  TextAlign? messageTextAlign,
  Widget? content,
  String leftText = "取消",
  String rightText = "确定",
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  Color? leftTextColor,
  Color? rightTextColor,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  Color? leftBgColor,
  Color? rightBgColor,
  String? leftImage,
  String? rightImage,
  bool clickMaskDismiss = false,
  bool isSingleButton = false,
  VoidCallback? onMask,
  Color? backgroundColor,
  String? backgroundImage,
}) {
  SmartDialog.show(
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return Container(
        width: width ?? 310.w,
        height: height,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(12.w),
          image: backgroundImage != null
              ? DecorationImage(
                  image: AssetImage(backgroundImage),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            20.verticalSpace,
            titleWidget ??
                Text(
                  title ?? "温馨提示",
                  style: titleTextStyle ??
                      TextStyle(
                        color: titleTextColor ?? COLOR.black,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w500,
                      ),
                ),
            20.verticalSpace,
            content ??
                Text(
                  message ?? "",
                  style: messageTextStyle ??
                      TextStyle(
                        color: messageTextColor ?? COLOR.color_666666,
                        fontSize: 13.w,
                      ),
                  textAlign: messageTextAlign ?? TextAlign.start,
                ),
            27.verticalSpace,
            Row(
              children: [
                Visibility(
                    visible: !isSingleButton,
                    child: Expanded(
                        flex: 1,
                        child: AppBgView(
                          width: double.infinity,
                          height: 40.w,
                          backgroundColor:
                              leftBgColor ?? const Color(0xfff3f5f8),
                          imagePath: leftImage,
                          radius: 20.w,
                          text: leftText,
                          textSize: 13.w,
                          textColor: leftTextColor ?? const Color(0xff333333),
                          onTap: () {
                            dismiss();
                            onLeftButton?.call();
                          },
                        ))),
                Visibility(
                  visible: !isSingleButton,
                  child: 16.horizontalSpace,
                ),
                Expanded(
                    flex: 1,
                    child: AppBgView(
                      width: double.infinity,
                      height: 40.w,
                      backgroundColor: rightBgColor ?? COLOR.themeSelectedColor,
                      imagePath: rightImage,
                      radius: 20.w,
                      text: rightText,
                      textSize: 13.w,
                      textColor: rightTextColor ?? COLOR.white,
                      onTap: () {
                        onRightButton?.call();
                        dismiss();
                      },
                    )),
              ],
            ),
            20.verticalSpace,
          ],
        ),
      );
    },
  );
}

showInputAlertDialog(
  BuildContext context, {
  double? width,
  double? height,
  EdgeInsets? padding,
  EdgeInsets? margin,
  Widget? child,
  Widget? titleWidget,
  String? title,
  TextStyle? titleTextStyle,
  Color? titleTextColor,
  String? message,
  TextStyle? messageTextStyle,
  Color? messageTextColor,
  TextAlign? messageTextAlign,
  Widget? content,
  String leftText = "取消",
  String rightText = "确定",
  TextStyle? leftTextStyle,
  TextStyle? rightTextStyle,
  Color? leftTextColor,
  Color? rightTextColor,
  VoidCallback? onLeftButton,
  VoidCallback? onRightButton,
  Color? leftBgColor,
  Color? rightBgColor,
  String? leftImage,
  String? rightImage,
  bool clickMaskDismiss = false,
  bool isSingleButton = false,
  VoidCallback? onMask,
  Color? backgroundColor,
  String? backgroundImage,
}) {
  SmartDialog.show(
    clickMaskDismiss: clickMaskDismiss,
    onMask: onMask,
    builder: (context) {
      return Material(
        type: MaterialType.transparency,
        child: Scaffold(
          backgroundColor: COLOR.transparent,
          resizeToAvoidBottomInset: true,
          body: Center(
            child: child ??
                Container(
                  width: width,
                  height: height,
                  decoration: BoxDecoration(
                    color: backgroundColor ?? Colors.white,
                    borderRadius: BorderRadius.circular(12.w),
                    image: backgroundImage != null
                        ? DecorationImage(
                            image: AssetImage(backgroundImage),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  margin: margin ?? EdgeInsets.symmetric(horizontal: 22.w),
                  padding: padding ?? EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      20.verticalSpace,
                      titleWidget ??
                          Text(
                            title ?? "温馨提示",
                            style: titleTextStyle ??
                                TextStyle(
                                  color: titleTextColor ?? COLOR.black,
                                  fontSize: 15.w,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                      20.verticalSpace,
                      content ??
                          Text(
                            message ?? "",
                            style: messageTextStyle ??
                                TextStyle(
                                  color: messageTextColor ?? COLOR.color_666666,
                                  fontSize: 13.w,
                                ),
                            textAlign: messageTextAlign ?? TextAlign.start,
                          ),
                      27.verticalSpace,
                      Row(
                        children: [
                          Visibility(
                              visible: !isSingleButton,
                              child: Expanded(
                                  flex: 1,
                                  child: AppBgView(
                                    width: double.infinity,
                                    height: 40.w,
                                    backgroundColor:
                                        leftBgColor ?? const Color(0xfff3f5f8),
                                    imagePath: leftImage,
                                    radius: 20.w,
                                    text: leftText,
                                    textSize: 13.w,
                                    textColor: leftTextColor ??
                                        const Color(0xff333333),
                                    onTap: () {
                                      dismiss();
                                      onLeftButton?.call();
                                    },
                                  ))),
                          Visibility(
                            visible: !isSingleButton,
                            child: 16.horizontalSpace,
                          ),
                          Expanded(
                              flex: 1,
                              child: AppBgView(
                                width: double.infinity,
                                height: 40.w,
                                backgroundColor:
                                    rightBgColor ?? COLOR.themeSelectedColor,
                                imagePath: rightImage,
                                radius: 20.w,
                                text: rightText,
                                textSize: 13.w,
                                textColor: rightTextColor ?? COLOR.white,
                                onTap: () {
                                  onRightButton?.call();
                                  dismiss();
                                },
                              )),
                        ],
                      ),
                      20.verticalSpace,
                    ],
                  ),
                ),
          ),
        ),
      );
    },
  );
}

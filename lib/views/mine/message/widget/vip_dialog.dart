import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/extension.dart';
import '../../../../utils/color.dart';

class VipDialog extends StatelessWidget {

  final Function(int) clickHandler;

  const VipDialog({super.key, required this.clickHandler});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Image.asset(AppImagePath.mine_im_icon_white_close,
                  width: 30.w, height: 30.w)
              .onOpaqueTap(() {
            Get.back();
          }),
          10.verticalSpace,
          Container(
            padding: EdgeInsets.all(20.w),
            width: 289.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(10.w),
            ),
            child: Column(
              children: [
                Text("私聊消息条数已用完",
                    style: TextStyle(
                        color: COLOR.black,
                        fontSize: 18.w,
                        fontWeight: FontWeight.w700)),
                15.verticalSpace,
                Text("如何获得私聊消息条数？\n1：参与福利任务得免费聊天次数\n2：开通会员每日享免费大量聊天条数",
                    style: TextStyle(
                        color: COLOR.black,
                        fontSize: 15.w,
                    )),
                15.verticalSpace,
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 37.w,
                        decoration: BoxDecoration(
                          border: Border.all(color: COLOR.color_63d2ff),
                          borderRadius: BorderRadius.circular(18.5.w),
                        ),
                        alignment: Alignment.center,
                        child: Text("参与任务", style: TextStyle(color: COLOR.color_63d2ff, fontSize: 15.w)),
                      ).onOpaqueTap(() {
                        Get.back();
                        clickHandler(0);
                      }),
                    ),
                    5.horizontalSpace,
                    Expanded(
                      child: Container(
                        height: 37.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_63d2ff,
                          borderRadius: BorderRadius.circular(18.5.w),
                        ),
                        alignment: Alignment.center,
                        child: Text("开通VIP", style: TextStyle(color: COLOR.white, fontSize: 15.w)),
                      ).onOpaqueTap(() {
                        Get.back();
                        clickHandler(1);
                      }),
                    ),
                  ],
                )
              ],
            ),
          ),
          60.verticalSpace,
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/easy_button.dart';
import '../../../components/text_view.dart';
import '../../../utils/color.dart';

// ignore: must_be_immutable
class FeedBackView extends StatelessWidget {
  ValueCallback<String>? onTap;
  FeedBackView({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final contents = ["播放内容卡顿", "无法播放"];
    return Container(
      width: Get.width,
      height: 200.w,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.w),
        topRight: Radius.circular(10.w),
      )),
      child: Column(
        children: [
          10.verticalSpace,
          TextView(
            text: "反馈",
            fontSize: 15.w,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
          10.verticalSpace,
          Divider(
              height: 1.5.w, thickness: 1.5.w, color: const Color(0xffeeeeee)),
          15.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: contents
                .map(
                  (e) => EasyButton(
                    e,
                    borderColor: COLOR.color_08b4fd,
                    borderWidth: 1.w,
                    borderRadius: BorderRadius.circular(5.w),
                    width: (Get.width - 45.w) / 2.0,
                    height: 35.w,
                    textStyle: kTextStyle(COLOR.color_08b4fd, fontsize: 15.w),
                    onTap: () => onTap?.call(e),
                  ),
                )
                .toList(),
          ).baseMarginHorizontal,
        ],
      ),
    );
  }
}

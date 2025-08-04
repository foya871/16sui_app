import 'dart:convert';

import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/utils/color.dart';

import '../../../../components/divider/default_divider.dart';
import '../../../../components/easy_button.dart';
import '../../../../components/popup/dialog/abstract_dialog.dart';
import '../../../../utils/ad_jump.dart';
import '../../../../utils/extension.dart';
import '../../../generate/app_image_path.dart' show AppImagePath;
import '../../../model/checkin_gift_list_bean.dart' show CheckinGiftListBean;
import '../../../model/daily_fit_user_circles.dart' show DailyFitUserCircles;
import '../../../routes/routes.dart' show Routes;

class HomeCircleLotteryDialog extends StatelessWidget {
  String? content;
  CheckinGiftListBean? checkinGiftListBean;
  HomeCircleLotteryDialog({super.key, this.content}) {
    Get.log("============>dialog ${content}");
    checkinGiftListBean =
        CheckinGiftListBean.fromJson(jsonDecode(content ?? ""));
  }

  @override
  Widget build(BuildContext context) {
    String result = "";
    checkinGiftListBean?.checkinGiftList?.forEach((e) {
      result = "${result} ${e.giftNum}${e.giftName}";
    });

    return Center(
        child: SizedBox(
            height: 310.w,
            width: 300.w,
            child: Stack(
              children: [
                Container(
                  height: 270.w,
                  width: 300.w,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage(
                    AppImagePath.home_home_circle_lottery,
                  ))),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120.w,
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 12.w),
                        height: 50.w,
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        decoration: BoxDecoration(
                          color: Color(0xFFf3f5f8),
                          borderRadius: BorderRadius.all(Radius.circular(4.w)),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.airplane_ticket,
                              size: 28.w,
                            ),
                            Expanded(
                                child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  checkinGiftListBean?.dailyBenefitName ?? "",
                                  style: TextStyle(
                                      fontSize: 12.sp, color: Colors.black),
                                ),
                                Text(
                                  "奖励：$result",
                                  style: TextStyle(
                                      fontSize: 14.sp, color: Colors.black),
                                )
                              ],
                            )),
                            Container(
                              width: 60.w,
                              height: 23.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(25.w)),
                                  border: Border.all(color: Color(0xFF968ff2))),
                              child: Text(
                                "已到账",
                                style: TextStyle(
                                    fontSize: 13.sp, color: Color(0xFF968ff2)),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Positioned(
                  left: 30.w,
                  right: 30.w,
                  bottom: 0,
                  child: Image.asset(
                    AppImagePath.home_home_circle_btn,
                  ).onOpaqueTap(() {
                    Get.back();
                    Get.toNamed(Routes.mineLottery);
                  }),
                )
              ],
            )));
  }
}

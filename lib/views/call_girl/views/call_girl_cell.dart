import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/meet/meet_user_list_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

class CallGirlCell extends StatelessWidget {
  final MeetUserListModel user;

  const CallGirlCell({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 172.w,
      height: 284.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppBgView(
            width: double.infinity,
            height: 240.w,
            borderRadius: BorderRadius.circular(5.w),
            padding: EdgeInsets.all(5.w),
            child: Stack(
              fit: StackFit.expand,
              children: [
                ImageView(
                  src: user.coverImg ?? user.bgImgs.firstOrNull?.url ?? '',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppBgView(
                          text: user.cityName ?? "",
                          height: 20.w,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          backgroundColor: COLOR.color_111316.withValues(
                            alpha: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(5.w),
                          textSize: 12.w,
                          fontWeight: FontWeight.w500,
                          textColor: Colors.white,
                        ),
                        AppBgView(
                          height: 20.w,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          backgroundColor: Colors.white.withValues(
                            alpha: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(5.w),
                          child: TextView(
                            text: "${user.lockNum ?? 0}解锁",
                            fontSize: 12.w,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        )
                      ],
                    ),
                    TextView(
                      text: user.nickName ?? "",
                      fontSize: 13.w,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    )
                  ],
                ),
              ],
            ),
          ),
          5.w.verticalSpaceFromWidth,
          TextView(
            text:
                "价格：${user.price ?? 0}/P${user.nightPrice != null ? '，${user.nightPrice}/夜' : ''}",
            fontSize: 13.w,
            color: Colors.black,
            maxLines: 1,
          ),
          Row(
            children: [
              Expanded(
                child: TextView(
                  text: "服务：${user.serviceTags?.join('、') ?? ''}",
                  fontSize: 13.w,
                  color: Colors.black,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    ).onOpaqueTap(() {
      Get.toMeetDetail(meetUserId: user.meetUserId ?? 0);
    });
  }
}

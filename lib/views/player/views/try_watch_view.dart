/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-06-30 13:35:32
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/player/views/try_watch_view.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import '../controllers/video_play_controller.dart';

class TryWatchView extends StatelessWidget {
  final VideoPlayController vc;
  const TryWatchView({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    final video = vc.video.value;
    if (video.canWatch == true) return const SizedBox.shrink();
    final type = video.reasonType;
    final ispay = type == VideoReasonTypeValueEnum.NeedPay;
    final txt = ispay ? '${video.price ?? 0}金币观看完整版' : '开通VIP观看完整版';
    return Positioned(
      left: 14.w,
      bottom: 45.w,
      child: Container(
          height: 30.w,
          padding: EdgeInsets.only(right: 12.w),
          decoration: BoxDecoration(
            color: const Color(0xffffc59c).withValues(alpha: 0.7),
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(15.w),
              topLeft: Radius.circular(15.w),
            ),
          ),
          child: Row(
            children: [
              Image.asset(AppImagePath.player_shikan),
              5.horizontalSpace,
              TextView(
                text: txt,
                color: Colors.white,
                fontSize: 14.w,
                fontWeight: FontWeight.bold,
              ),
            ],
          )).onTap(() {
        if (ispay) {
          vc.showPayPermission();
          return;
        }
        Get.toVip();
      }),
    );
  }
}

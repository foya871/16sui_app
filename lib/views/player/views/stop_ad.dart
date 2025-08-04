/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-03-11 10:55:16
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/views/player/views/stop_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../utils/ad_jump.dart';
import '../controllers/video_play_controller.dart';

class StopAd extends StatelessWidget {
  final VideoPlayController vc;
  const StopAd({super.key, required this.vc});

  // Widget _buildAd() {
  //   final ad = vc.stopAd;
  //   return SizedBox(
  //     width: 300.w,
  //     height: (189.0 / 340) * 300.w,
  //     child: ImageView(
  //       src: ad.adImage ?? '',
  //       fit: BoxFit.fill,
  //     ),
  //   ).onTap(() => kAdInfoJump(ad));
  // }

  // Widget _buldClose() {
  //   return Icon(
  //     Icons.cancel_outlined,
  //     color: Colors.white,
  //     size: 20.w,
  //   ).onTap(() {
  //     vc.showStopAd.value = false;
  //     vc.player?.play().then((_) {
  //       vc.update();
  //     });
  //   }).marginLeft(12.w);
  // }

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
    // if (!vc.showStopAd.value) return const SizedBox.shrink();
    // return Positioned.fill(
    //   child: Container(
    //     color: Colors.black.withOpacity(0.6),
    //     alignment: Alignment.center,
    //     child: Row(
    //       mainAxisAlignment: MainAxisAlignment.center,
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [_buildAd(), _buldClose()],
    //     ),
    //   ),
    // );
  }
}

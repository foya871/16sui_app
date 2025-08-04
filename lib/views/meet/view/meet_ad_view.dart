/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-22 16:31:13
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-22 16:37:29
 * @FilePath: /dou_yin_jie_mi_app/lib/views/meet/view/meet_ad_view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/components/image_view.dart';

import '../../../components/ad/ad_info_model.dart';

class MeetAdView extends StatefulWidget {
  const MeetAdView({super.key, required this.info});

  final AdInfoModel info;

  @override
  State<MeetAdView> createState() => _MeetAdViewState();
}

class _MeetAdViewState extends State<MeetAdView> {
  @override
  Widget build(BuildContext context) {
    return ImageView(
      src: widget.info.adImage ?? "",
      borderRadius: BorderRadius.circular(19.w),
    );
  }
}

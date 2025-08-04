/*
 * @Author: wdz
 * @Date: 2025-06-17 20:50:19
 * @LastEditTime: 2025-06-20 18:59:39
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/components/announcement/notice_box.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../generate/app_image_path.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';

class NoticeBox extends StatelessWidget {
  final AnnouncementModel model;
  final VoidCallback? dismiss;
  const NoticeBox({
    super.key,
    required this.model,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 346.w,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImagePath.ann_notice_bg), fit: BoxFit.fill)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          86.verticalSpaceFromWidth,
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 31.w),
              child: SingleChildScrollView(
                child: Text.rich(
                    TextSpan(
                        children: contextLink(
                            model.content ?? '',
                            TextStyle(
                                color: COLOR.color_08b4fd,
                                fontSize: 13.w,
                                fontWeight: FontWeight.bold))),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 13.w,
                    )),
              ),
            ),
          ),
          10.verticalSpaceFromWidth,
          Image.asset(AppImagePath.ann_confirm_btn, width: 172.w, height: 37.w)
              .onTap(dismiss),
          12.verticalSpaceFromWidth,
        ],
      ),
    );
  }
}

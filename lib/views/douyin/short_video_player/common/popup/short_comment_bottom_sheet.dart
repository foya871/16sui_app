import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';
import '../comment/short_comment_list.dart';

class ShortCommentBottomSheet extends AbstractBottomSheet {
  final int videoId;
  ShortCommentBottomSheet(this.videoId) : super(isScrolledControlled: true);

  Widget _buildHeader() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          18.horizontalSpace,
          Text(
            '全部评论',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          // Image.asset(
          //   AppImagePath.short_close_dialog_white,
          //   width: 18.w,
          //   height: 18.w,
          // ).onOpaqueTap(Get.back)
        ],
      );

  @override
  Widget build() {
    return Builder(builder: (context) {
      return MediaQuery.removeViewInsets(
        context: context,
        removeBottom: true,
        child: Container(
          decoration: BoxDecoration(
            color: COLOR.white,
            borderRadius: Styles.borderRadius.top(10.w),
          ),
          constraints: BoxConstraints(maxHeight: 0.7.sh),
          padding: EdgeInsets.only(top: 17.w),
          child: Column(
            children: [
              _buildHeader().baseMarginHorizontal,
              20.verticalSpaceFromWidth,
              Expanded(child: ShortCommentList(videoId)),
            ],
          ),
        ),
      );
    });
  }

  // @override
  // Widget build2() => Container(
  //       decoration: BoxDecoration(
  //         color: COLOR.white,
  //         borderRadius: Styles.borderRadius.top(10.w),
  //       ),
  //       constraints: BoxConstraints(maxHeight: 0.7.sh),
  //       padding: EdgeInsets.only(top: 17.w),
  //       child: Column(
  //         children: [
  //           _buildHeader().baseMarginHorizontal,
  //           20.verticalSpaceFromWidth,
  //           Expanded(child: ShortCommentList(videoId)),
  //         ],
  //       ),
  //     );
}

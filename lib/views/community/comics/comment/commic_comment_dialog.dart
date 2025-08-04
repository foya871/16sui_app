import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/views/community/comics/comment/commic_comment_page.dart';

class CommentDialog extends AbstractBottomSheet {
  CommentDialog(
    this.dynamicId,
    this.parentId,
    this.nickName,
  ) : super(isScrolledControlled: true);
  final int dynamicId;
  final int parentId;
  final String nickName;

  @override
  Widget build() {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.themColor,
        borderRadius: Styles.borderRadius.top(10.w),
      ),
      constraints: BoxConstraints(maxHeight: 0.6.sh),
      child: CommentPage(
        dynamicId: dynamicId,
        parentId: parentId,
        nickName: nickName,
      ),
    );
  }
}

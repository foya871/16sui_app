import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../assets/styles.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import 'short_comment_input_dialog.dart';

class ShortCommentFakeInput extends StatelessWidget {
  final int videoId;
  final ValueCallback<CommentModel>? onSendSuccess;
  const ShortCommentFakeInput(this.videoId, {super.key, this.onSendSuccess});

  Widget _buildFakeInput() => Container(
        decoration: BoxDecoration(
          color: COLOR.color_EEEEEE,
          borderRadius: Styles.borderRadius.all(19.w),
        ),
        margin: EdgeInsets.only(bottom: 10.w),
        height: 38.w,
        padding: EdgeInsets.symmetric(horizontal: 13.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '写下你的评论....',
              style: TextStyle(color: COLOR.color_666666, fontSize: 14.w),
            ),
            Image.asset(
              AppImagePath.community_comment_send,
              width: 26.w,
              height: 26.w,
            ),
          ],
        ).onOpaqueTap(() async {
          final fake = await ShortCommentInputDialog.replyVideo(videoId).show();
          if (fake == null) return;
          onSendSuccess?.call(fake);
        }),
      ).baseMarginHorizontal;

  @override
  Widget build(BuildContext context) => Container(
        color: COLOR.white,
        padding: EdgeInsets.only(top: 8.w),
        child: SafeArea(top: false, child: _buildFakeInput()),
      );
}

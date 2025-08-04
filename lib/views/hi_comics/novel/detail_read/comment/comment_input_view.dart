import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/image_upload/image_comm.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/comment/comment_enum.dart';

import '../../../../../generate/app_image_path.dart';
import '../../../../../http/service/api_service.dart';

class CommentInputView extends StatefulWidget {
  final int id; // 评论的 ID
  final CommentType commentType; // 评论类型
  final int parentId; // 父评论 ID, 默认为 0
  final int topId; // 顶部评论 ID, 默认为 0
  final String hint;
  final Function() onSuccess; // 成功回调

  const CommentInputView({
    super.key,
    required this.id,
    required this.commentType,
    required this.parentId,
    required this.topId,
    required this.hint,
    required this.onSuccess,
  });

  @override
  State<CommentInputView> createState() => _CommentInputViewState();
}

class _CommentInputViewState extends State<CommentInputView> {
  TextEditingController textEditingController = TextEditingController();
  String content = '';
  String imagePath = '';
  FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      height: 55.w,
      backgroundColor: COLOR.white,
      padding: EdgeInsets.all(10.w),
      child: AppBgView(
        height: 35.w,
        radius: 17.5.w,
        backgroundColor: COLOR.color_f3f5f8,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ImageComm(
                limit: 1,
                success: (path) {
                  if (path.isNotEmpty) {
                    imagePath = path.first;
                  }
                }),
            10.horizontalSpace,
            Expanded(
              child: TextField(
                controller: textEditingController,
                focusNode: focusNode,
                maxLines: 1,
                style: TextStyle(fontSize: 14.sp, color: COLOR.color_333333),
                textAlign: TextAlign.start,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                  hintText: widget.hint,
                  border: InputBorder.none,
                  isCollapsed: true,
                ),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(40),
                ],
              ),
            ),
            10.horizontalSpace,
            Image.asset(
              AppImagePath.comics_icon_send,
              width: 16.w,
              height: 16.w,
            ).onOpaqueTap(() {
              content = textEditingController.text.trim();
              if (content.isEmpty && imagePath.isEmpty) {
                focusNode.requestFocus();
                showToast('评论内容与图片不能同时为空');
                return;
              }
              sendComment();
            })
          ],
        ),
      ),
    );
  }

  sendComment() async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          var url = '';
          if (widget.commentType == CommentType.comsic) {
          } else if (widget.commentType == CommentType.novel) {
            url = 'fiction/saveComment';
          }
          Map<String, dynamic> body = {
            if (widget.commentType == CommentType.comsic) 'comicsId': widget.id,
            if (widget.commentType == CommentType.novel) 'fictionId': widget.id,
            'parentId': widget.parentId,
            'topId': widget.topId,
            if (content.isNotEmpty) "content": content,
            if (imagePath.isNotEmpty) "img": imagePath,
          };
          logger.d(body);
          try {
            await httpInstance.post(
              url: url,
              body: body,
            );
            textEditingController.clear();
            focusNode.unfocus();
            showToast('评论成功');
            widget.onSuccess();
          } catch (e) {
            logger.e('发送评论错误: $e');
          }
        });
  }
}

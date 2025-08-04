import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/easy_button.dart';

import '../../../../../assets/styles.dart';
import '../../../../../components/popup/bottomsheet/abstract_bottom_sheet.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/extension.dart';

// 退出dialog，返回发送成功的消息(fake)
class ShortCommentInputDialog extends AbstractBottomSheet<CommentModel> {
  final String hintText;
  final int videoId;
  final CommentModel? parent; // 父级评论
  final CommentModel? child; // 回复的id(父级评论下)

  // 直接回复视频
  ShortCommentInputDialog.replyVideo(this.videoId)
      : hintText = '写下你的评论...',
        parent = null,
        child = null;

  // 回复父评论
  ShortCommentInputDialog.replyParent(
      {required this.videoId, required this.parent})
      : hintText = '回复：${parent!.nickName} ',
        child = null;
  // 回复父评论下的子评论
  ShortCommentInputDialog.replyChild({
    required this.videoId,
    required this.parent,
    required this.child,
  }) : hintText = '回复：${child!.nickName}';

  @override
  Widget build() => _Widget(
        hintText: hintText,
        videoId: videoId,
        parent: parent,
        child: child,
      );
}

class _Widget extends StatefulWidget {
  final String hintText;
  final int videoId;
  final CommentModel? parent;
  final CommentModel? child;
  const _Widget({
    required this.hintText,
    required this.videoId,
    this.parent,
    this.child,
  });
  @override
  State<_Widget> createState() => _WidgetState();
}

class _WidgetState extends SafeState<_Widget> {
  final _editController = TextEditingController();
  static const maxLength = 200;

  @override
  void initState() {
    super.initState();
    _editController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _editController.dispose();
    super.dispose();
  }

  Widget _buildSend() => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${_editController.text.length}/$maxLength',
            style: TextStyle(
              color: COLOR.color_666666,
              fontSize: 10.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          8.verticalSpaceFromWidth,
          EasyButton(
            '发布',
            textStyle: TextStyle(
              color: _editController.text.trim().isEmpty
                  ? COLOR.color_666666
                  : COLOR.color_f50b4c,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
            width: 45.w,
            onTap: () async {
              final text = _editController.text.trim();
              if (text.isEmpty) return;
              // final ok = await Api.saveVideoComment(
              //   videoId: widget.videoId,
              //   content: text,
              //   parentId: widget.parent?.commentId, // topId 是顶层评论的id
              //   childId: widget.child?.commentId, // 回复谁的
              // );
              // if (!ok) return;
              // final fake = CommentModel.makeFake(
              //   widget.videoId,
              //   content: text,
              //   parent: widget.parent,
              //   child: widget.child,
              // );
              // Get.back(result: fake);
              Get.back();
            },
          ),
        ],
      );

  Widget _buildTxtReply() {
    return Container(
      color: COLOR.white,
      padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              height: 70.w,
              width: double.infinity,
              decoration: BoxDecoration(
                color: COLOR.color_EEEEEE,
                borderRadius: Styles.borderRadius.all(8.w),
              ),
              padding: EdgeInsets.only(top: 10.w, bottom: 10.w),
              child: TextField(
                autofocus: true,
                controller: _editController,
                textAlignVertical: TextAlignVertical.center,
                textInputAction: TextInputAction.done,
                onEditingComplete: () {
                  // node.unfocus();
                  // sendAction();
                },
                cursorHeight: 20.w,
                maxLines: 3,
                cursorColor: COLOR.color_999999,
                maxLength: maxLength,
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
                buildCounter: (context,
                        {required currentLength,
                        required isFocused,
                        required maxLength}) =>
                    null,
                decoration: InputDecoration(
                  // hintText: selectedItem == null
                  //     ? "快来说说你的感想吧"
                  //     : '回复@${selectedItem!.nickName}',
                  hintText: widget.hintText,
                  hintStyle: kTextStyle(COLOR.color_666666, fontsize: 14.w),
                  focusedBorder: InputBorder.none,
                  filled: true,
                  fillColor: COLOR.color_EEEEEE,
                  border: InputBorder.none,
                  constraints: BoxConstraints(minHeight: 34.w),
                  labelStyle: kTextStyle(Colors.black, fontsize: 15.w),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10.w),
                ),
              ),
            ).baseMarginHorizontal,
          ),
          _buildSend().baseMarginR,
        ],
      ),
    ).paddingTop(12.w);
  }

  @override
  Widget build(BuildContext context) => _buildTxtReply();
}

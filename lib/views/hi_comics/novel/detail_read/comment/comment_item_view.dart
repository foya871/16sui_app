import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/comment/comment_list_secondary_view.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/comment/comment_user_info_view.dart';

import '../../../../../components/image_view.dart';
import '../../../../../model/comment/comment_model.dart';
import 'comment_enum.dart';

class CommentItemView extends StatefulWidget {
  final int id;
  final CommentModel model;
  final CommentType commentType;
  final Function() replyCallback;
  final Function(int, int, String) replySecondaryCallback;

  const CommentItemView({
    super.key,
    required this.id,
    required this.model,
    required this.commentType,
    required this.replyCallback,
    required this.replySecondaryCallback,
  });

  @override
  State<CommentItemView> createState() => _CommentItemViewState();
}

class _CommentItemViewState extends State<CommentItemView> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CommentUserInfoView(
          model: widget.model,
          commentType: widget.commentType,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextContentView(),
            _buildImageContentView(),
            if (!widget.model.adComment) ...[
              5.verticalSpace,
              _buildReplyView(),
            ],
            CommentListSecondaryView(
              id: widget.id,
              model: widget.model,
              commentType: widget.commentType,
              replySecondaryCallback: (widget.replySecondaryCallback),
            ),
          ],
        ).marginLeft(45.w),
      ],
    );
  }

  ///文本评论
  _buildTextContentView() {
    return widget.model.content.isNotEmpty
        ? Column(
            children: [
              5.verticalSpace,
              TextView(
                text: widget.model.content,
                color:
                    widget.model.adComment ? COLOR.color_66aee3 : COLOR.black,
                fontSize: 13.w,
              ).onOpaqueTap(() {
                if (widget.model.adComment) {
                  jumpExternalURL(widget.model.jumpUrl,
                      adId: widget.model.adId.toString());
                } else {
                  widget.replyCallback();
                }
              }),
            ],
          )
        : const SizedBox.shrink();
  }

  ///图片评论
  _buildImageContentView() {
    return widget.model.img.isNotEmpty
        ? Column(
            children: [
              5.verticalSpace,
              ImageView(
                src: widget.model.img ?? '',
                height: 85.w,
                borderRadius: BorderRadius.circular(5.w),
              ).marginOnly(bottom: 5.w).onOpaqueTap(() {
                var pictures = <String>[];
                pictures.add(widget.model.img);
                Get.toImageViewer(pictures);
              }),
            ],
          )
        : const SizedBox.shrink();
  }

  ///回复按钮 二级评论列表
  _buildReplyView() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ImageView(
          src: AppImagePath.comics_icon_reply,
          width: 13.w,
          height: 13.w,
        ),
        5.horizontalSpace,
        TextView(text: '回复', fontSize: 13.w, color: COLOR.color_8e8e93),
      ],
    ).onOpaqueTap(() {
      widget.replyCallback();
    });
  }
}

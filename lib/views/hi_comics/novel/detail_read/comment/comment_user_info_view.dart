import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../../../http/service/api_service.dart';
import '../../../../../model/comment/comment_model.dart';
import '../../../../../utils/color.dart';
import 'comment_enum.dart';

class CommentUserInfoView extends StatefulWidget {
  final CommentModel model;
  final CommentType commentType;

  const CommentUserInfoView({
    super.key,
    required this.model,
    required this.commentType,
  });

  @override
  State<CommentUserInfoView> createState() => _CommentUserInfoViewState();
}

class _CommentUserInfoViewState extends State<CommentUserInfoView> {
  var isLike = false.obs; // 是否点赞
  var likeCount = 0.obs; // 点赞数量
  @override
  void initState() {
    isLike = widget.model.isLike;
    likeCount = widget.model.fakeLikes;
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CommentUserInfoView oldWidget) {
    if (oldWidget.model.isLike != widget.model.isLike) {
      isLike = widget.model.isLike;
      likeCount = widget.model.fakeLikes;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAvatarView(),
        5.horizontalSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  TextView(
                    text: widget.model.nickName,
                    fontSize: 15.w,
                    color: COLOR.color_111316,
                  ),
                  5.horizontalSpace,
                  if (!widget.model.adComment)
                    AppBgView(
                      height: 15.w,
                      radius: 7.5.w,
                      backgroundColor: widget.model.gender == 1
                          ? COLOR.color_fc61d9.withValues(alpha: 0.1)
                          : widget.model.gender == 2
                              ? COLOR.color_63d2ff.withValues(alpha: 0.1)
                              : COLOR.transparent,
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Row(
                        spacing: 5.w,
                        children: [
                          ImageView(
                            src: widget.model.gender == 1
                                ? AppImagePath.home_female
                                : AppImagePath.home_male,
                            width: 8.w,
                            height: 8.w,
                          ),
                          TextView(
                            text: "${widget.model.age}",
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: widget.model.gender == 1
                                ? COLOR.color_fc61d9
                                : widget.model.gender == 2
                                    ? COLOR.color_63d2ff
                                    : COLOR.transparent,
                          )
                        ],
                      ),
                    ),
                ],
              ),
              if (widget.model.createdAt != null &&
                  widget.model.createdAt.isNotEmpty)
                TextView(
                  text: Utils.dateAgo(widget.model.createdAt),
                  fontSize: 12.w,
                  color: COLOR.color_8e8e93,
                ),
            ],
          ),
        ),
        if (!widget.model.adComment) ...[
          10.horizontalSpace,
          Obx(() => Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ImageView(
                    src: isLike.value
                        ? AppImagePath.community_praise
                        : AppImagePath.community_praise_no,
                    width: 12.w,
                    height: 12.w,
                  ).onOpaqueTap(() {
                    commentLikeAndCancel();
                  }),
                  5.horizontalSpace,
                  TextView(
                    text: Utils.numFmt(likeCount.value),
                    fontSize: 13.w,
                    color: COLOR.color_8e8e93,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ))
        ],
      ],
    );
  }

  _buildAvatarView() {
    return ImageView(
      src: widget.model.logo,
      width: 40.w,
      height: 40.w,
      borderRadius: BorderRadius.circular(20.w),
      fit: BoxFit.cover,
      defaultPlace: AppImagePath.app_default_avatar,
    ).onOpaqueTap(() {
      Get.toBloggerDetail(userId: widget.model.userId);
    });
  }

  ///评论点赞或者取消点赞
  commentLikeAndCancel() async {
    final _isLike = !isLike.value;
    var url = '';

    if (widget.commentType == CommentType.comsic) {
      if (_isLike) {
        url = 'comics/comment/comment/saveLike';
      } else {
        url = 'comics/comment/comment/unLike';
      }
    } else if (widget.commentType == CommentType.novel) {
      if (_isLike) {
        url = 'fiction/comment/save/like';
      } else {
        url = 'fiction/comment/un/like';
      }
    }

    Map<String, dynamic> body = {
      if (widget.commentType == CommentType.comsic)
        'commentId': widget.model.commentId,
      if (widget.commentType == CommentType.novel) 'id': widget.model.commentId,
    };
    try {
      await httpInstance.post(
        url: url,
        body: body,
      );
      isLike.value = _isLike;
      if (_isLike) {
        likeCount.value++;
      } else {
        likeCount.value--;
      }
    } catch (e) {
      logger.e(e);
    }
  }
}

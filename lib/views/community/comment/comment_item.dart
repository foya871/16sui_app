import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/comment/comment_send_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comment/comment_dialog.dart';

class CommentItem extends StatefulWidget {
  const CommentItem({
    super.key,
    required this.comment,
    required this.dynamicId,
    required this.reply,
  });

  final CommentDynamicModel comment;
  final int dynamicId;
  final Function reply;

  @override
  State createState() => _CommentItem();
}

class _CommentItem extends State<CommentItem> {
  var creator = CreatorModel.fromJson({});
  var params = CommentSendModel.fromJson({});
  var pictures = <String>[];

  Future commentPraise(int commentId, bool isLike) async {
    final result = await Api.commentPraise(
      commentId: commentId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.comment.likes = (widget.comment.likes! - 1);
        } else {
          widget.comment.likes = (widget.comment.likes! + 1);
        }
        widget.comment.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.comment.creator != null) {
      creator = widget.comment.creator!;
    }

    if (widget.comment.img != null) {
      pictures = widget.comment.img!;
    }

    var age = creator.ageInt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              creator.logo ?? '',
              size: 40.w,
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: creator.userId ?? 0);
            }),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        creator.nickName ?? '',
                        style: TextStyle(
                          color: (widget.comment.officialComment == true ||
                                  widget.comment.adComment == true)
                              ? COLOR.color_63d2ff
                              : COLOR.color_111316,
                          fontSize: 15.w,
                        ),
                      ),
                      Container(
                        width: 35.w,
                        height: 15.w,
                        decoration: BoxDecoration(
                          color: COLOR.color_10fc61d9,
                          borderRadius: BorderRadius.circular(12.w),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: <Widget>[
                              Image.asset(
                                creator.gender == 1
                                    ? AppImagePath.community_female
                                    : AppImagePath.community_male,
                                width: 8.w,
                                height: 8.w,
                              ),
                              Text(
                                '$age',
                                style: TextStyle(
                                  color: creator.gender == 1
                                      ? COLOR.color_fc61d9
                                      : COLOR.color_63d2ff,
                                  fontSize: 10.w,
                                  fontWeight: FontWeight.w600,
                                ),
                              ).marginOnly(left: 5.w),
                            ],
                          ),
                        ),
                      ).marginOnly(left: 5.w),
                      if (widget.comment.contentMark == 1)
                        Image.asset(
                          AppImagePath.community_great_comment,
                          width: 27.w,
                          height: 16.w,
                        ).marginOnly(left: 5.w),
                      if (widget.comment.contentMark == 2)
                        Image.asset(
                          AppImagePath.community_author,
                          width: 27.w,
                          height: 16.w,
                        ).marginOnly(left: 5.w),
                    ],
                  ),
                  if(widget.comment.createdAt!=null&&widget.comment.createdAt!.isNotEmpty)
                  Text(
                    Utils.dateAgo(widget.comment.createdAt ?? ''),
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 12.w,
                    ),
                  ),
                ],
              ).marginOnly(left: 5.w),
            ),
            if (widget.comment.adComment != true)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Image.asset(
                    widget.comment.isLike == true
                        ? AppImagePath.community_praise
                        : AppImagePath.community_praise_no,
                    width: 13.w,
                    height: 13.w,
                  ),
                  Text(
                    '${widget.comment.likes ?? 0}',
                    style: TextStyle(
                      color: COLOR.color_8e8e93,
                      fontSize: 13.w,
                    ),
                  ).marginOnly(left: 5.w),
                ],
              ).onOpaqueTap(() {
                commentPraise(widget.comment.commentId ?? 0,
                    widget.comment.isLike ?? false);
              }),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.comment.content ?? '',
              style: TextStyle(
                color: (widget.comment.officialComment == true ||
                        widget.comment.adComment == true)
                    ? COLOR.color_2853ff
                    : COLOR.black,
                fontSize: 13.w,
                height: 1.5,
              ),
            ),
            Wrap(
                    spacing: 5.w,
                    runSpacing: 5.w,
                    children: pictures.asMap().entries.map((e) {
                      return ImageView(
                        src: e.value,
                        width: 96.w,
                        height: 96.w,
                        clipWidth: 320,
                        borderRadius: Styles.borderRadius.s,
                      ).onOpaqueTap(() {
                        Get.toImageViewer(pictures);
                      });
                    }).toList())
                .marginOnly(top: 3.w),
            if (widget.comment.adComment != true)
              widget.comment.replyNum! > 0
                  ? Row(
                      children: <Widget>[
                        Text(
                          '查看 ${widget.comment.replyNum ?? 0} 条回复',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 10.w,
                          height: 10.w,
                        ),
                      ],
                    ).marginOnly(top: 5.w).onOpaqueTap(() {
                      CommentDialog(
                        widget.dynamicId ?? 0,
                        widget.comment.commentId ?? 0,
                        true,
                      ).show();
                    })
                  : Row(
                      children: <Widget>[
                        Text(
                          '回复',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 10.w,
                          height: 10.w,
                        ),
                      ],
                    ).onOpaqueTap(() {
                      params = CommentSendModel.fromJson({
                        'parentId': widget.comment.commentId,
                        'topId': widget.comment.commentId,
                      });
                      widget.reply(params, creator.nickName ?? '');
                    }),
          ],
        ).marginOnly(left: 45.w),
      ],
    ).onOpaqueTap(() {
      if (widget.comment.officialComment == true) {
        jumpExternalURL(widget.comment.jumpUrl ?? "");
      } else if (widget.comment.adComment == true) {
        jumpExternalURL(widget.comment.jumpUrl ?? "",
            adId: widget.comment.adId);
      }
    });
  }
}

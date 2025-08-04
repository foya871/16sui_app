import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/comment/comment_dialog.dart';

class CommunityCommentCell extends StatefulWidget {
  const CommunityCommentCell({
    super.key,
    required this.model,
    required this.dynamicId,
  });

  final CommentDynamicModel model;
  final int dynamicId;

  @override
  State createState() => _CommunityCommentCellState();
}

class _CommunityCommentCellState extends State<CommunityCommentCell> {
  var creator = CreatorModel.fromJson({});
  var pictures = <String>[];

  Future commentPraise(int commentId, bool isLike) async {
    final result = await Api.commentPraise(
      commentId: commentId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.likes = (widget.model.likes! - 1);
        } else {
          widget.model.likes = (widget.model.likes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }

    if (widget.model.img != null) {
      pictures = widget.model.img!;
    }

    var age = creator.ageInt;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_f3f5f8,
        borderRadius: BorderRadius.circular(5.w),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    CircleImage.network(
                      creator.logo ?? '',
                      size: 23.w,
                    ),
                    Row(
                      children: <Widget>[
                        Text(
                          creator.nickName ?? '',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 13.w,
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
                        if (widget.model.type == 1)
                          Image.asset(
                            AppImagePath.community_great_comment,
                            width: 27.w,
                            height: 16.w,
                          ).marginOnly(left: 5.w),
                        if (widget.model.type == 2)
                          Image.asset(
                            AppImagePath.community_author,
                            width: 27.w,
                            height: 16.w,
                          ).marginOnly(left: 5.w),
                      ],
                    ).marginOnly(left: 5.w),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Image.asset(
                      widget.model.isLike == true
                          ? AppImagePath.community_praise
                          : AppImagePath.community_praise_no,
                      width: 13.w,
                      height: 13.w,
                      fit: BoxFit.fill,
                    ),
                    Text(
                      '${widget.model.likes ?? 0}',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 13.w,
                      ),
                    ).marginOnly(left: 5.w),
                  ],
                ).onOpaqueTap(() {
                  commentPraise(widget.model.commentId ?? 0,
                      widget.model.isLike ?? false);
                }),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  widget.model.content ?? '',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 12.w,
                    height: 1.5,
                  ),
                ).marginOnly(top: 8.w),
                Row(
                  children: <Widget>[
                    Text(
                      '查看 ${widget.model.replyNum ?? 0} 条回复',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 11.w,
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
                    widget.model.commentId ?? 0,
                    false,
                  ).show();
                }),
                Wrap(
                        spacing: 5.w,
                        runSpacing: 5.w,
                        children: pictures.asMap().entries.map((e) {
                          return ImageView(
                            src: e.value,
                            width: 97.w,
                            height: 97.w,
                            clipWidth: 320,
                            borderRadius: Styles.borderRadius.s,
                          ).onOpaqueTap(() {
                            Get.toImageViewer(pictures);
                          });
                        }).toList())
                    .marginOnly(top: 5.w),
              ],
            ).marginOnly(left: 23.w),
          ],
        ),
      ),
    );
  }
}

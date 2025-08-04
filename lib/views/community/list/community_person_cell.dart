import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/list/community_bottom_cell.dart';
import 'package:years_old_16/views/community/comment/community_comment_cell.dart';
import 'package:years_old_16/views/community/list/community_picture_cell.dart';

import 'community_reward_cell.dart';
import 'community_title_cell.dart';

class CommunityPersonCell extends StatefulWidget {
  const CommunityPersonCell({
    super.key,
    required this.model,
    required this.communityList,
    required this.postList,
  });

  final CommunityModel model;
  final List<CommunityModel> communityList;
  final List<CommunityModel> postList;

  @override
  State<CommunityPersonCell> createState() => _CommunityPersonCellState();
}

class _CommunityPersonCellState extends State<CommunityPersonCell> {
  var commentVo = CommentDynamicModel.fromJson({});

  Future action() async {
    Get.toCommunityDetail(
      dynamicId: widget.model.dynamicId ?? 0,
      communityList: widget.communityList,
      postList: widget.postList,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.model.commentVo != null) {
      commentVo = widget.model.commentVo!;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_line_vertical02,
              width: 5.w,
              height: 20.w,
              fit: BoxFit.fill,
            ),
            Text(
              Utils.dateAgo(widget.model.checkAt ?? ''),
              style: TextStyle(
                color: COLOR.black,
                fontSize: 15.w,
                fontWeight: FontWeight.w600,
              ),
            ).marginOnly(left: 10.w),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            CommunityTitleCell(model: widget.model).marginOnly(top: 5.w),
            CommunityPictureCell(
                model: widget.model,
                isBlogger: true,
                success: () {
                  action();
                }
            ),
            CommunityRewardCell(model: widget.model).marginOnly(top: 5.w),
            if (commentVo.commentId != 0)
              CommunityCommentCell(model: commentVo, dynamicId: widget.model.dynamicId ?? 0).marginOnly(top: 5.w),
            CommunityBottomCell(model: widget.model).marginOnly(top: 5.w),
          ],
        ).marginOnly(left: 15.w, right: 15.w),
      ],
    ).marginOnly(bottom: 20.w).onOpaqueTap(() {
      action();
    });
  }
}

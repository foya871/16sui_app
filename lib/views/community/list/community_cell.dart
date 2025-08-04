import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';
import 'package:years_old_16/views/community/list/community_bottom_cell.dart';
import 'package:years_old_16/views/community/comment/community_comment_cell.dart';
import 'package:years_old_16/views/community/list/community_picture_cell.dart';
import 'package:years_old_16/views/community/list/community_top_cell.dart';

import 'community_reward_cell.dart';
import 'community_title_cell.dart';

class CommunityCell extends StatelessWidget {
  CommunityCell({
    super.key,
    required this.model,
    this.status,
  });

  final CommunityModel model;
  final int? status;
  final controller = Get.isRegistered<CommunityPageController>()
      ? Get.find<CommunityPageController>()
      : Get.put(CommunityPageController());
  var commentVo = CommentDynamicModel.fromJson({});
  var creator = CreatorModel.fromJson({});

  Future action() async {
    ///活动 配置了地址
    final isActivity = model.jumpUrl?.isNotEmpty == true;
    if (isActivity) {
      jumpExternalURL(model.jumpUrl ?? '');
      return;
    }
    Get.toCommunityDetail(
      dynamicId: model.dynamicId ?? 0,
      communityList: controller.communityList,
      postList: controller.postList,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (model.commentVo != null) {
      commentVo = model.commentVo!;
    }
    if (model.creator != null) {
      creator = model.creator!;
    }
    var notPass = model.notPass ?? '';
    if (notPass.isEmpty) {
      notPass = '审核拒绝';
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(model: model).marginOnly(left: 10.w, right: 10.w),
        CommunityTitleCell(model: model)
            .marginOnly(left: 10.w, top: 5.w, right: 10.w),
        CommunityPictureCell(
            model: model,
            success: () {
              action();
            }).marginOnly(left: 10.w, right: 10.w),
        CommunityRewardCell(model: model)
            .marginOnly(left: 10.w, top: 5.w, right: 10.w),
        if (commentVo.commentId != 0)
          CommunityCommentCell(
            model: commentVo,
            dynamicId: model.dynamicId ?? 0,
          ).marginOnly(left: 10.w, top: 5.w, right: 10.w),
        CommunityBottomCell(model: model)
            .marginOnly(left: 10.w, top: 5.w, right: 10.w),
        if (status == 3)
          Container(
            width: double.infinity,
            color: COLOR.color_f3f5f8,
            padding: EdgeInsets.all(10.w),
            child: Text(
              '拒绝原因：$notPass',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ),
          ).marginOnly(left: 10.w, right: 10.w),
        Divider(
          color: COLOR.color_f3f5f8,
          thickness: 5.w,
          height: 0.w,
        ).marginOnly(top: 12.w),
      ],
    ).marginOnly(bottom: 10.w).onOpaqueTap(() {
      action();
    });
  }
}

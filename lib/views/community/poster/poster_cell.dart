import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/comment/comment_dynamic_model.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/model/community/poster_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/list/community_picture_cell.dart';
import 'package:years_old_16/views/community/list/community_title_cell.dart';
import 'package:years_old_16/views/community/poster/poster_top_cell.dart';

class PosterCell extends StatelessWidget {
  PosterCell({
    super.key,
    required this.model,
    required this.communityList,
    required this.postList,
  });

  final PosterModel model;
  final List<CommunityModel> communityList;
  final List<CommunityModel> postList;
  var commentVo = CommentDynamicModel.fromJson({});
  var community = CommunityModel.fromJson({});
  var creator = CreatorModel.fromJson({});

  Future action() async {
    ///活动 配置了地址
    final isActivity = community.jumpUrl?.isNotEmpty == true;
    if (isActivity) {
      jumpExternalURL(community.jumpUrl ?? '');
      return;
    }
    Get.toCommunityDetail(
      dynamicId: community.dynamicId ?? 0,
      communityList: communityList,
      postList: postList,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (model.lastDynamic != null) {
      community = model.lastDynamic!;
      if (community.commentVo != null) {
        commentVo = community.commentVo!;
      }
      if (community.creator != null) {
        creator = community.creator!;
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        PosterTopCell(model: model).marginOnly(left: 10.w, right: 10.w),
        CommunityTitleCell(model: community)
            .marginOnly(left: 10.w, top: 5.w, right: 10.w),
        CommunityPictureCell(
            model: community,
            success: () {
              action();
            }).marginOnly(left: 10.w, right: 10.w),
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

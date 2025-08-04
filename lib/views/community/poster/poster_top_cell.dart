import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/model/community/poster_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

class PosterTopCell extends StatefulWidget {
  const PosterTopCell({
    super.key,
    required this.model,
  });

  final PosterModel model;

  @override
  State createState() => _PosterTopCellState();
}

class _PosterTopCellState extends State<PosterTopCell> {
  var community = CommunityModel.fromJson({});
  var creator = CreatorModel.fromJson({});
  final userService = Get.find<UserService>();

  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.model.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if(widget.model.lastDynamic != null){
      community = widget.model.lastDynamic!;
      if (community.creator != null) {
        creator = community.creator!;
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Stack(
              children: <Widget>[
                CircleImage.network(
                  widget.model.logo ?? '',
                  size: 40.w,
                ),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: Image.asset(AppImagePath.community_authenticate, width: 15.w, height: 15.w,),),
              ],
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: widget.model.userId ?? 0);
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_111316,
                        fontSize: 15.w,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${Utils.numFmt(widget.model.bu ?? 0)}粉丝',
                  style: TextStyle(
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                ),
              ],
            ).marginOnly(left: 8.w),
          ],
        ),
        Row(
          children: <Widget>[
            if (userService.user.userId != widget.model.userId)
              Image.asset(
                AppImagePath.community_chat,
                width: 50.w,
                height: 23.w,
              ).onOpaqueTap(() {
                Get.toMessageDetail(conversationId: widget.model.userId ?? 0);
              }),
            if (widget.model.isAttention != true)
              Image.asset(
                widget.model.isAttention == true
                    ? AppImagePath.community_attention
                    : AppImagePath.community_attention_no,
                width: 50.w,
                height: 23.w,
              ).marginOnly(left: 10.w).onOpaqueTap(() {
                communityAttention(
                    widget.model.userId ?? 0, widget.model.isAttention ?? false);
              }),
          ],
        ),
      ],
    );
  }
}

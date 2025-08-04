import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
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
    if (widget.model.creator != null) {
      creator = widget.model.creator!;
    }
    var age = creator.ageInt;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Stack(
              children: <Widget>[
                CircleImage.network(
                  creator.logo ?? '',
                  size: 40.w,
                ),
                if(widget.model.isAttention == true)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset(
                    AppImagePath.community_attention_icon,
                    width: 12.w,
                    height: 12.w,
                  ),
                ),
              ],
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: creator.userId ?? 0);
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      creator.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_111316,
                        fontSize: 15.w,
                      ),
                    ),
                    Container(
                      width: 35.w,
                      height: 15.w,
                      decoration: BoxDecoration(
                        color:
                        creator.gender == 1
                        ? COLOR.color_1Afc61d9
                        : COLOR.color_10fc61d9,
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
                                color:
                                creator.gender == 1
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
                  ],
                ),
                Row(
                  children: <Widget>[
                    if (creator.cityName != null &&
                        creator.cityName!.isNotEmpty)
                      Image.asset(
                        AppImagePath.community_city,
                        width: 10.w,
                        height: 13.w,
                      ),
                    Text(
                      creator.cityName ?? '',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 13.w,
                      ),
                    ).marginOnly(left: 5.w),
                  ],
                ),
              ],
            ).marginOnly(left: 8.w),
          ],
        ),
        Row(
          children: <Widget>[
            if (userService.user.userId != creator.userId)
              Image.asset(
                AppImagePath.community_chat,
                width: 50.w,
                height: 23.w,
              ).onOpaqueTap(() {
                Get.toMessageDetail(conversationId: creator.userId ?? 0);
              }),
            if (userService.user.userId != creator.userId && widget.model.isAttention != true)
              Image.asset(
                widget.model.isAttention == true
                    ? AppImagePath.community_attention
                    : AppImagePath.community_attention_no,
                width: 50.w,
                height: 23.w,
              ).marginOnly(left: 10.w).onOpaqueTap(() {
                communityAttention(
                    creator.userId ?? 0, widget.model.isAttention ?? false);
              }),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/model/community/community_model.dart';
import 'package:years_old_16/model/community/creator_model.dart';
import 'package:years_old_16/model/community/user_brief_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/reward/reward_record_page.dart';

class CommunityRewardCell extends StatelessWidget {
  CommunityRewardCell({
    super.key,
    required this.model,
  });

  final CommunityModel model;
  var data01 = UserBriefModel.fromJson({});
  var data02 = UserBriefModel.fromJson({});
  var data03 = UserBriefModel.fromJson({});
  var creator = CreatorModel.fromJson({});

  @override
  Widget build(BuildContext context) {
    if (model.creator != null) {
      creator = model.creator!;
    }

    var tipUsers = <UserBriefModel>[];
    if (model.tipUsers != null && model.tipUsers!.isNotEmpty) {
      tipUsers = model.tipUsers!;
      if (tipUsers.length == 1) {
        data01 = tipUsers[0];
      } else if(tipUsers.length == 2) {
        data01 = tipUsers[0];
        data02 = tipUsers[1];
      } else if(tipUsers.length >= 3) {
        data01 = tipUsers[0];
        data02 = tipUsers[1];
        data03 = tipUsers[2];
      }
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              Utils.dateAgo(model.checkAt ?? ''),
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ),
            Text(
              '浏览量 ${Utils.numFmt(model.watchNum ?? 0)}',
              style: TextStyle(
                color: COLOR.color_8e8e93,
                fontSize: 13.w,
              ),
            ).marginOnly(left: 20.w),
          ],
        ),
        if(tipUsers.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 45.w,
                child: Stack(
                  alignment: Alignment.centerRight,
                  children: <Widget>[
                    if(data01.userId != 0)
                    CircleImage.network(
                      data01.logo ?? '',
                      size: 15.w,
                    ),
                    if(data02.userId != 0)
                    Positioned(
                      right: 10,
                      child: CircleImage.network(
                        data02.logo ?? '',
                        size: 15.w,
                      ),
                    ),
                    if(data03.userId != 0)
                    Positioned(
                      right: 20,
                      child: CircleImage.network(
                        data03.logo ?? '',
                        size: 15.w,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '${model.tipUserNum??0}人打赏',
                style: TextStyle(
                  color: COLOR.color_8e8e93,
                  fontSize: 13.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ).onOpaqueTap((){
            Navigator.push(
              Get.context!,
              MaterialPageRoute(
                builder: (context) => RewardRecordPage(dataType: 1, dynamicId: model.dynamicId ?? 0),
              ),
            );
          }),
      ],
    );
  }
}

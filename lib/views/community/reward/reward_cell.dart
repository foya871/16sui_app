import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/reward_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/widget/image_resource.dart';

class RewardCell extends StatelessWidget{
  RewardCell({
    super.key,
    required this.model,
    required this.index,
  });

  final RewardModel model;
  final int index;
  final userService = Get.find<UserService>();

  @override
  Widget build(BuildContext context) {
    var vipType = model.vipType ?? 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            if(index != 0 && index != 1 && index != 2)
              SizedBox(width: 3.w,),
            Stack(
              children: <Widget>[
                Image.asset(
                  index == 0?
                  AppImagePath.community_ranking_no01
                      :index == 1?AppImagePath.community_ranking_no02:
                  index == 2?AppImagePath.community_ranking_no03:
                  AppImagePath.community_ranking_no,
                  width:
                  (index == 0 || index == 1 || index == 2)?
                  62.w:53.w,
                  height: 66.5.w,
                ),
                Positioned(
                    top: 2,
                    left: 0,
                    right: 1,
                    child: Center(
                      child: CircleImage.network(
                        model.logo ?? '',
                        size: 48.5.w,
                      ),
                    ),
                ),
                if(index != 0 && index != 1 && index != 2)
                  Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: COLOR.color_8e8e93,
                            fontSize: 12.w,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ),
              ],
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: model.userId ?? 0);
            }),
            if(index != 0 && index != 1 && index != 2)
              SizedBox(width: 5.w,),
            Text(
              model.nickName ?? '',
              style: TextStyle(
                color:
                index == 0?
                COLOR.color_FF4a78 :
                index == 1?
                COLOR.color_ff7349 :
                COLOR.color_ffab49,
                fontSize: 14.w,
                fontWeight: FontWeight.w600,
              ),
            ).marginOnly(left: 10.w),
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
                      model.gender == 1
                          ? AppImagePath.community_male
                          : AppImagePath.community_female,
                      width: 8.w,
                      height: 8.w,
                    ),
                    Text(
                      '${model.age}',
                      style: TextStyle(
                        color: COLOR.color_fc61d9,
                        fontSize: 10.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ).marginOnly(left: 5.w),
                  ],
                ),
              ),
            ).marginOnly(left: 5.w),
            if (vipType > 0 && ImageResource.getVipUPRes(vipType).isNotEmpty)
              Image.asset(
                ImageResource.getVipUPRes(vipType ?? 0),
                height: 20.w,
                fit: BoxFit.cover,
              ).marginOnly(left: 5.w),
          ],
        ),
        Column(
          children: <Widget>[
            Text(
              '${model.gold}金币',
              style: TextStyle(
                color:
                index == 0?
                COLOR.color_FF4a78 :
                index == 1?
                COLOR.color_ff7349 :
                index == 2?
                COLOR.color_ffab49 :
                COLOR.color_63d2ff,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            if (userService.user.userId != model.userId)
              Image.asset(
                AppImagePath.community_chat,
                width: 50.w,
                height: 23.w,
              ).marginOnly(top: 5.w).onOpaqueTap(() {
                Get.toMessageDetail(conversationId: model.userId ?? 0);
              }),
          ],
        ),
      ],
    ).marginOnly(left: 10.w, right: 10.w, bottom: 12.w);
  }
}
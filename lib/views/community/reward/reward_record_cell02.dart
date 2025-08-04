import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/reward_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/blogger/blogger_detail_page_controller.dart';

class RewardRecordCell02 extends StatelessWidget{
  const RewardRecordCell02({
    super.key,
    required this.model,
    required this.index,
  });

  final RewardModel model;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
            child: Row(
              children: <Widget>[
                if(index != 0 && index != 1 && index != 2)
                  SizedBox(width: 3.w,),
                (index == 0 || index == 1 || index == 2) ?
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
                      top: 0.5,
                      left: 0,
                      right: 1,
                      child: Center(
                        child: CircleImage.network(
                          model.logo ?? '',
                          size: 51.5.w,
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
                  Get.delete<BloggerDetailPageController>();
                  Get.toBloggerDetail(userId: model.userId ?? 0);
                }):CircleImage.network(
                  model.logo ?? '',
                  size: 51.5.w,
                ).onOpaqueTap(() {
                  Get.toBloggerDetail(userId: model.userId ?? 0);
                }),
                if(index != 0 && index != 1 && index != 2)
                  SizedBox(width: 5.w,),
                Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          model.nickName ?? '',
                          style: TextStyle(
                            color:
                            index == 0?
                            COLOR.color_FF4a78 :
                            index == 1?
                            COLOR.color_ff7349 :
                            index == 2?
                            COLOR.color_ffab49 :
                            COLOR.color_8e8e93,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '共赞赏了',
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 14.w,
                                ),
                              ),
                              TextSpan(
                                text: '“${model.gold!.toInt()}',
                                style: TextStyle(
                                  color: COLOR.black,
                                  fontSize: 14.w,
                                ),
                              ),
                              TextSpan(
                                text: '金币”给楼主“${model.toNickName}”',
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 14.w,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ).marginOnly(top: 5.w),
                      ],
                    ).marginOnly(left: 10.w),
                ),
              ],
            ),
        ),
        Image.asset(
          AppImagePath.community_chat,
          width: 50.w,
          height: 23.w,
        ).marginOnly(top: 5.w).onOpaqueTap(() {
          Get.toMessageDetail(conversationId: model.userId ?? 0);
        }),
      ],
    ).marginOnly(left: 10.w, right: 10.w, bottom: 12.w);
  }
}
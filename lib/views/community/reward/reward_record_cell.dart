import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/community/reward_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/blogger/blogger_detail_page_controller.dart';

class RewardRecordCell extends StatelessWidget{
  const RewardRecordCell({
    super.key,
    required this.model,
    required this.index,
  });

  final RewardModel model;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        CircleImage.network(
          model.logo ?? '',
          size: 51.5.w,
        ).onOpaqueTap(() {
          Get.delete<BloggerDetailPageController>();
          Get.toBloggerDetail(userId: model.userId ?? 0);
        }),
        Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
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
                      ],
                    ),
                    Text(
                      Utils.dateFmt(model.createdAt ?? '', ['mm', '-', 'dd', ' ', 'hh', ':', 'mm', ':', 'ss']),
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 12.w,
                      ),
                    ),
                  ],
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '打赏',
                        style: TextStyle(
                          color: COLOR.color_8e8e93,
                          fontSize: 14.w,
                        ),
                      ),
                      TextSpan(
                        text: '${model.gold!.toInt()}',
                        style: TextStyle(
                          color: COLOR.black,
                          fontSize: 14.w,
                        ),
                      ),
                      TextSpan(
                        text: '金币给“${model.toNickName}”并对他说“${model.note}”',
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
    ).marginOnly(left: 10.w, right: 10.w, bottom: 12.w);
  }
}
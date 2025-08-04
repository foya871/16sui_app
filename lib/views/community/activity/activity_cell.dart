import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/model/activity/activity_model.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/widget/activity_vertical_swiper.dart';
import 'package:years_old_16/views/community/widget/countdown_timer.dart';

class ActivityCell extends StatelessWidget {
  ActivityCell({
    super.key,
    required this.model,
  });

  final ActivityModel model;
  final token = Get.find<StorageService>().token;
  final user = Get.find<UserService>().user;
  var list = <String>[];

  @override
  Widget build(BuildContext context) {
    if (model.dynamicMsgs != null) {
      list = model.dynamicMsgs!;
    }
    return Column(
      children: <Widget>[
        Stack(
          children: <Widget>[
            ImageView(
              src: model.coverPicture ?? '',
              width: double.infinity,
              height: 165.w,
              borderRadius: Styles.borderRadius.top(10.w),
            ),
            if (list.isNotEmpty)
              Positioned(
                top: 10,
                left: 10,
                right: 200,
                child: Container(
                  height: 25.w,
                  decoration: BoxDecoration(
                    color: COLOR.translucent_50,
                    borderRadius: Styles.borderRadius.all(12.w),
                  ),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: ActivityVerticalSwiper(
                        list: list,
                      ),
                    ),
                  ),
                ),
              ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 30.w,
                alignment: Alignment.centerLeft,
                decoration: const BoxDecoration(
                  color: COLOR.translucent_50,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    CountdownTimer(
                      actEndAt: model.actEndAt ?? '',
                    ),
                    Text(
                      '已有${model.joinNum ?? 0}人获得奖励',
                      style: TextStyle(
                        color: COLOR.color_63d2ff,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ).marginOnly(left: 15.w, right: 15.w),
              ),
            ),
          ],
        ),
        Container(
          width: double.infinity,
          height: 61.w,
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: Styles.borderRadius.bottom(10.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      model.actTitle ?? '',
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      model.actSubTitle ?? '',
                      style: TextStyle(
                        color: COLOR.color_8e8e93,
                        fontSize: 14.w,
                      ),
                    ).marginOnly(top: 5.w),
                  ],
                ),
              ),
              Container(
                width: 105.w,
                height: 35.w,
                decoration: BoxDecoration(
                  color: COLOR.color_63d2ff,
                  borderRadius: Styles.borderRadius.all(18.w),
                ),
                child: Center(
                  child: Text(
                    '立即参与',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 15.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ).marginOnly(left: 15.w, right: 15.w),
        ),
      ],
    ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w).onOpaqueTap(() {
      if (model.activityStatus == 3) {
        EasyToast.show('活动已结束');
        return;
      }
      jumpExternalURL(model.actUrl ?? "", adId: model.actId.toString());
    });
  }
}

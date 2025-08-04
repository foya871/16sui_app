import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/activity/activity_page.dart';

class DistrictButtonView extends StatelessWidget {
  const DistrictButtonView({
    super.key,
    required this.type,
  });

  final int type;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      type == 1
          ? AppImagePath.community_district01
          : type == 2
              ? AppImagePath.community_district02
              : type == 3
                  ? AppImagePath.community_district03
                  : AppImagePath.community_district04,
      width: 84.w,
      height: 48.w,
    ).onOpaqueTap(() {
      switch (type) {
        case 1:
          // 暗网查档
          Get.toNamed(Routes.unboxPage);
          break;
        case 2:
          // 外围楼风
          Get.toNamed(Routes.callGirl);
          break;
        case 3:
          // 短视频
          Get.toDouYin();
          break;
        case 4:
          // 热门活动
          Navigator.push(
            Get.context!,
            MaterialPageRoute(
              builder: (context) => const ActivityPage(),
            ),
          );
          break;
      }
    });
  }
}

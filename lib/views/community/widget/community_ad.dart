import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/ad/ad_info_model.dart';

class CommunityAd extends StatelessWidget {
  const CommunityAd({
    super.key,
    required this.model,
    required this.onTap,
  });

  final AdInfoModel model;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Container(
          width: double.infinity,
          height: 49.w,
          padding: EdgeInsets.all(5.w),
          decoration: BoxDecoration(
            color: COLOR.translucent_46,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Row(
            children: <Widget>[
              ImageView(
                src: model.adImage ?? '',
                width: 37.w,
                height: 37.w,
                borderRadius: Styles.borderRadius.s,
              ),
              Expanded(
                child: Text(
                  model.adName ?? '',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 13.w,
                  ),
                ).marginOnly(left: 5.w),
              ),
            ],
          ),
        ).onOpaqueTap(() {
          kAdjump(model);
        }),
        Positioned(
          top: -8,
          right: 0,
          child: Image.asset(
            AppImagePath.community_close,
            width: 18.w,
            height: 18.w,
          ).onOpaqueTap((){
            onTap();
          }),
        ),
      ],
    );
  }
}

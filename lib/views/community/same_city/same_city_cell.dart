import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/model/search/same_city_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/text_view.dart';

class SameCityCell extends StatelessWidget {
  const SameCityCell({
    super.key,
    required this.model,
  });

  final SameCityModel model;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 168.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 168.w,
            height: 238.w,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ImageView(
                  width: 168.w,
                  height: 238.w,
                  src: model.logo ?? model.coverImg ?? model.bgImgs?[0].url ?? "",
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(6.w),
                ),
                Positioned(
                    bottom: 5.w,
                    left: 5.w,
                    right: 5.w,
                    child: Row(
                      children: [
                        TextView(
                          text: '¥${model.price}/次',
                          color: COLOR.color_ffcf63,
                          fontSize: 13.w,
                        ),
                        const Spacer(),
                        // ImageView(
                        //   src: AppImagePath.community_praise_white_no,
                        //   width: 13.w,
                        //   height: 13.w,
                        // ),
                        // 5.horizontalSpace,
                        // TextView(
                        //   text: Utils.numFmt(model.lockNum??0),
                        //   color: COLOR.white,
                        //   fontSize: 13.w,
                        // ),
                      ],
                    ))
              ],
            ),
          ),
          TextView(
            text: model.nickName ?? "",
            fontSize: 14.w,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.start,
          ).padding(EdgeInsets.all(6.w))
        ],
      ).onOpaqueTap(() {
        Get.toMeetDetail(meetUserId: model.meetUserId ?? 0);
      }),
    );
  }
}

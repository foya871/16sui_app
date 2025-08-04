import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/model/play/cdn_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/controllers/video_play_controller.dart';
import 'package:years_old_16/views/player/views/av_player_loading.dart';

import '../../../assets/styles.dart';
import '../../../components/easy_button.dart';
import '../../../components/text_view.dart';
import '../../../http/api/api.dart';

class ChooseLineView extends StatelessWidget {
  final VideoPlayController controller;
  final ValueCallback<CdnRsp>? onTap;
  const ChooseLineView({
    super.key,
    required this.controller,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: Api.fetchCdnLines(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Container(
              width: Get.width,
              height: 300.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w),
                ),
              ),
              child: const AvPlayerLoading(),
            );
          }
          if (snapshot.hasError || snapshot.data?.isEmpty == true) {
            return Container(
              width: Get.width,
              height: 300.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10.w),
                  topRight: Radius.circular(10.w),
                ),
              ),
              child: const NoData(),
            );
          }
          final items = snapshot.data!;
          return Container(
            width: Get.width,
            height: 300.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.w),
                topRight: Radius.circular(10.w),
              ),
            ),
            child: Column(
              children: [
                10.verticalSpace,
                TextView(
                    text: "选择播放线路",
                    fontSize: 15.w,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
                10.verticalSpace,
                Divider(
                    height: 1.5.w,
                    thickness: 1.5.w,
                    color: const Color(0xffeeeeee)),
                15.verticalSpace,
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    spacing: 12.w,
                    runSpacing: 12.w,
                    children: items
                        .map(
                          (e) => EasyButton(
                            e.line ?? '',
                            borderColor: COLOR.color_08b4fd,
                            borderWidth: 1.w,
                            borderRadius: BorderRadius.circular(5.w),
                            width: (Get.width - 52.w) / 3.0,
                            height: 35.w,
                            textStyle:
                                kTextStyle(COLOR.color_08b4fd, fontsize: 15.w),
                            onTap: () => onTap?.call(e),
                          ),
                        )
                        .toList(),
                  ).baseMarginHorizontal,
                ),
              ],
            ),
          );
        });
  }
}

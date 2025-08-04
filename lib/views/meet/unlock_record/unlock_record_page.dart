/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-06-23 17:14:09
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-06-26 10:54:13
 * @FilePath: /16sui_app/lib/views/meet/unlock_record/unlock_record_page.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/grid_view/heighted_grid_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/meet/unlock_record_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/meet/unlock_record/unlock_record_controller.dart';

class UnlockRecordPage extends GetView<UnlockRecordController> {
  const UnlockRecordPage({super.key});

  Widget _buildItem(UnlockRecordModel model) {
    bool existVideo =
        model.bgImgs?.firstWhereOrNull((e) => e.type == 1) != null;
    return SizedBox(
      width: 172.w,
      height: 265.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 172.w,
            height: 240.w,
            child: Stack(
              children: [
                ImageView(
                  src: model.coverImg ?? model.bgImgs?[0].url ?? "",
                  borderRadius: BorderRadius.circular(5.w),
                  width: 172.w,
                  height: 240.w,
                ),
                if (existVideo)
                  Align(
                    alignment: Alignment.center,
                    child: ImageView(
                      src: AppImagePath.live_play,
                      width: 40.w,
                      height: 40.w,
                    ),
                  ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: TextView(
                    text: model.nickName ?? '',
                    fontSize: 13.w,
                    color: Colors.white,
                  ).paddingOnly(left: 5.w, right: 5.w, bottom: 5.w),
                ),
              ],
            ),
          ),
          5.w.verticalSpaceFromWidth,
          TextView(
            text: "${Utils.dateFmt(model.unlockDate ?? '')}解锁",
            fontSize: 13.w,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: COLOR.black,
          ),
          onPressed: () => Get.back(),
        ),
        title: const TextView(text: "解锁记录"),
      ),
      body: EasyRefresh(
        controller: controller.refreshController,
        onRefresh: () => controller.fetchReocrds(true),
        onLoad: () => controller.fetchReocrds(false),
        child: Obx(
          () => HeightedGridView(
            scrollDirection: Axis.vertical,
            crossAxisCount: 2,
            rowMainAxisAlignment: MainAxisAlignment.start,
            itemCount: controller.records.length,
            columnSpacing: 10.w,
            itemBuilder: (ctx, i) =>
                _buildItem(controller.records[i]).onOpaqueTap(() {
              Get.toMeetDetail(
                  meetUserId: controller.records[i].meetUserId ?? 0);
            }),
            rowSepratorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
          ).paddingOnly(top: 10.w, left: 10.w, right: 10.w),
        ),
      ),
    );
  }
}

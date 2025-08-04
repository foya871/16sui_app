import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/no_more/no_more.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/m3u8_download/local_server.dart';
import 'package:years_old_16/utils/m3u8_download/m3u8_download_record.dart';
import 'package:years_old_16/utils/utils.dart';

import 'download_page_controller.dart';
import 'download_record_cell.dart';

class DownloadPage extends GetView<DownloadPageController> {
  const DownloadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('download_page_key'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 1.0) {
          Get.find<UserService>().updateAPIUserInfo();
        }
      },
      child: Scaffold(
        appBar: AppBar(  leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: COLOR.black,
          ),
          onPressed: () => Get.back(),
        ),title: const Text('我的下载')),
        body: _buildBodyView(),
      ),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: PagedListView<int, M3u8DownloadRecord>.separated(
            pagingController: controller.pagingVideoController,
            builderDelegate: PagedChildBuilderDelegate<M3u8DownloadRecord>(
              noMoreItemsIndicatorBuilder: (_) => const NoMore(),
              noItemsFoundIndicatorBuilder: (_) => const NoData(),
              itemBuilder: (context, item, index) =>
                  DownloadRecordCell(item: item),
            ),
            separatorBuilder: (context, index) => SizedBox(height: 12.w),
          ),
        ),
        AppBgView(
          height: 50.w,
          radius: 5.w,
          backgroundColor: COLOR.black.withValues(alpha: 0.7),
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Row(
            children: [
              Obx(() {
                final user = Get.find<UserService>().user;
                return TextView(
                  text:
                      "今日下载次数：视频${user.downloadNum ?? 0}次，图片${user.downloadNumImg ?? 0}次",
                  fontSize: 13.w,
                  color: COLOR.white,
                );
              }),
              const Spacer(),
              AppBgView(
                width: 74.w,
                height: 23.w,
                radius: 13.w,
                backgroundColor: COLOR.themeSelectedColor,
                text: '开通会员',
                textColor: COLOR.white,
                textSize: 13.w,
              ),
            ],
          ).onOpaqueTap(() => Get.toVip()),
        ),
        30.verticalSpace,
      ],
    ).marginHorizontal(15.w);
  }
}

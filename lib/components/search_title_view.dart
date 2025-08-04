import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../generate/app_image_path.dart';
import '../services/app_service.dart';
import '../services/notice_service.dart';
import '../views/home/widget/home_circle_progress.dart';
import '../views/home/widget/home_vertical_swiper.dart';
import 'image_view.dart';

class SearchTitleView extends StatefulWidget {
  const SearchTitleView({super.key});

  @override
  State<SearchTitleView> createState() => _SearchTitleViewState();
}

class _SearchTitleViewState extends State<SearchTitleView> {
  final noticeService = Get.find<NoticeService>();
  final appService = Get.find<AppService>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(

      height: 44.w,
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(child: _buildSearchView()),
          10.horizontalSpace,
          Obx(() => Badge(
                isLabelVisible: noticeService.isShowNotice.value,
                backgroundColor: COLOR.color_FF4a78,
                child: ImageView(
                  src: AppImagePath.home_ic_black_notify,
                  width: 22.w,
                  height: 22.w,
                ),
              ).onOpaqueTap(() => Get.toNamed(Routes.mineMessageCenter))),
          10.horizontalSpace,

          HomeCircleProgress(),
        ],
      ),
    );
  }

  _buildSearchView() {
    return AppBgView(
      height: 32.w,
      radius: 16.w,
      backgroundColor: COLOR.color_ECECEE,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      onTap: () => Get.toSearchPage(classifyId: 0),
      child: Row(
        children: [
          ImageView(
            src: AppImagePath.home_ic_grey_search,
            width: 15.r,
          ),
          Expanded(
              child: Obx(() => appService.searchTitles.isNotEmpty
                  ? HomeVerticalSwiper(data: appService.searchTitles,autoPlay: true,)
                  : TextView(
                      text: "输入搜索关键",
                      color: const Color(0xff666666),
                      fontSize: 14.w,
                    ))),
        ],
      ),
    );
  }
}

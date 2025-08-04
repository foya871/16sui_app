/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2025-07-16 16:14:52
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/main/views/main_page.dart
 */
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/ad/ad_enum.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/easy_button.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/app_service.dart';
import 'package:years_old_16/utils/ad_jump.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/community_page.dart';
import 'package:years_old_16/views/home/home_page.dart';
import 'package:years_old_16/views/main/controllers/main_controller.dart';
import 'package:years_old_16/views/mine/mine_page.dart';

import '../../../components/search_title_view.dart';
import '../../../utils/color.dart';
import '../../ai/ai_webview.dart';
import '../../forbidden/forbidden_page.dart';
import '../../hi_comics/hi_comics_page.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem((String, String, String, bool) item) {
    if (item.$4) {
      return BottomNavigationBarItem(
        label: item.$1,
        icon: Obx(() => Badge(
              isLabelVisible:
                  Get.find<MainController>().noticeService.isShowNotice.value,
              backgroundColor: COLOR.color_FF4a78,
              child: Image.asset(item.$2, height: 25.w),
            )),
        activeIcon: Obx(() => Badge(
              isLabelVisible:
                  Get.find<MainController>().noticeService.isShowNotice.value,
              backgroundColor: COLOR.color_FF4a78,
              child: Image.asset(item.$3, height: 25.w),
            )),
      );
    } else {
      return BottomNavigationBarItem(
        label: item.$1,
        icon: Image.asset(item.$2, height: 26.w),
        activeIcon: Image.asset(item.$3, height: 26.w),
      );
    }
  }

  Widget _buildTabbar() {
    return EasyBottomNavigationBar.common(
      currentIndex: controller.currentIndex.value,
      onTap: controller.changeMainTabIndex,
      items: controller.mainTabs.map((e) => _buildBarItem(e)).toList(),
    );
  }

  Widget _buildFixedAd() {
    final ad = Get.find<AppService>().fixedAd;
    if (ad == null) return const SizedBox.shrink();

    /// 此处是首页，ValueNotifier的生命周期和App一样长，暂不处理
    return Obx(() {
      final value = controller.showRightAd.value;
      if (!value) return const SizedBox.shrink();
      return SizedBox(
        width: 89.w,
        height: 89.w,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              bottom: 0,
              child: ImageView(
                src: ad.coverPicture ?? '',
                width: 80.w,
                height: 80.w,
              ).onTap(() => jumpExternalAddress(ad.actUrl ?? '', null)),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Image.asset(
                AppImagePath.app_default_close,
                width: 18.w,
                height: 18.w,
              ).onTap(() {
                controller.showRightAd.value = false;
              }),
            )
          ],
        ),
      ).paddingBottom(80.w);
    });
  }

  Widget _buildBottomAd() {
    final bottomAd = AdUtils().getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT);
    return Obx(() {
      final value = controller.showBottomAd.value;
      return Positioned(
        left: 12.w,
        right: 12.w,
        bottom: 3.w,
        height: 55.w,
        child: Visibility(
          visible: value && bottomAd != null,
          child: Stack(
            children: [
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 40.w,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: COLOR.black.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(5.w)),
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 6.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ImageView(
                        src: bottomAd?.adImage ?? '',
                        borderRadius: BorderRadius.circular(5.w),
                        width: 37.w,
                        height: 37.w,
                      ),
                      5.horizontalSpace,
                      Expanded(
                        child: Text(
                          bottomAd?.adName ?? '',
                          style: kTextStyle(COLOR.themeSelectedColor,
                              fontsize: 13.w, weight: FontWeight.w500),
                          maxLines: 1,
                        ),
                      ),
                      5.horizontalSpace,
                      EasyButton.child(
                          Text('领取',
                              style: kTextStyle(Colors.white, fontsize: 12.w)),
                          width: 50.w,
                          height: 24.w,
                          backgroundColor: COLOR.themeSelectedColor,
                          borderRadius: BorderRadius.circular(12.w)),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Image.asset(
                  AppImagePath.app_default_close,
                  width: 18.w,
                  height: 18.w,
                ).onTap(() => controller.showBottomAd.value = false),
              )
            ],
          ).onTap(() {
            if (bottomAd != null) {
              kAdjump(bottomAd);
            }
          }),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: kIsWeb,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        // 系统级别导航栈 退出程序
        closeOnConfirm() ? SystemNavigator.pop() : null;
      },
      child: Obx(
        () => Scaffold(
          appBar: controller.currentIndex.value != 4 &&
                  controller.currentIndex.value != 5
              ? AppBar(
                  titleSpacing: -15,
                  automaticallyImplyLeading: true,
                  leading: Center(
                    child: ImageView(
                      src: AppImagePath.home_icon_app,
                      width: 22.w,
                      height: 22.w,
                    ).onOpaqueTap(
                      () => Get.toNamed(Routes.applicationActivity),
                    ),
                  ),
                  title: const SearchTitleView(),
                )
              : null,
          floatingActionButton: _buildFixedAd(),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          body: Stack(
            children: [
              Positioned.fill(
                child: LazyLoadIndexedStack(
                  index: controller.currentIndex.value,
                  preloadIndexes: const [0],
                  children: const [
                    HomePage(),
                    CommunityPage(),
                    // if (Get.find<AppService>().isLiveEnable)
                    HiComicsPage(),
                    // if (Get.find<AppService>().hasForbidden)
                    ForbiddenPage(),
                    // AiPage(homeTab: true),
                    AiWebview(), // AI
                    // const ShiPinTab(),
                    MinePage(),
                  ],
                ),
              ),
              _buildBottomAd(),
            ],
          ),
          bottomNavigationBar: kIsWeb
              ? Container(
                  color: Colors.white,
                  padding: const EdgeInsets.only(bottom: 20),
                  child: _buildTabbar(),
                )
              : _buildTabbar(),
        ),
      ),
    );
  }

  // 返回键退出
  bool closeOnConfirm() {
    final controller = Get.find<MainController>();
    DateTime now = DateTime.now();
    // 物理键，两次间隔大于2秒, 退出请求无效
    if (controller.lastPressedAt == null ||
        now.difference(controller.lastPressedAt!) >
            const Duration(seconds: 2)) {
      controller.lastPressedAt = now;
      showToast('再次返回即可退出');
      return false;
    }
    // 退出请求有效
    controller.lastPressedAt = null;
    return true;
  }
}

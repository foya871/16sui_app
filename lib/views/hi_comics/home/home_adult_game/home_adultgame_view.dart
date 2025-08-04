import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/comics_classify.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/home/home_comic/tab_bar_delegate.dart';

import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/keep_alive_wrapper.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../model/adult/adult_game_model.dart';
import '../../../../utils/enum.dart';
import '../home_comic_child/home_comic_child_view.dart';
import '../home_comic_main_child/home_comic_main_child_view.dart';
import 'home_adult_child_view.dart';
import 'home_adultgame_controller.dart';

class HomeAdultgameView extends StatelessWidget {
  const HomeAdultgameView({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeAdultgameController controller =
        Get.put(HomeAdultgameController());
    return GetBuilder<HomeAdultgameController>(builder: (controller) {
      return controller.tabController != null
          ? NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) => [
                AdBanner.index(height: 170.w)
                    .marginOnly(left: 10.w, top: 10.w, right: 10.w)
                    .sliver,
                SliverPersistentHeader(
                    pinned: true,
                    delegate: TabBarDelegate(child: _buildTab(controller)))
              ],
              body: kIsWeb
                  ? _buildPageView(controller)
                  : _buildTabView(controller),
            )
          : const SizedBox.shrink();
    });
  }

  _buildTopItem({required String img, required VoidCallback onTap}) {
    return ImageView(
      src: img,
      height: 75.w,
      width: 63.w,
    ).onOpaqueTap(onTap);
  }

  _buildTab(HomeAdultgameController controller) {
    return Container(
      color: COLOR.color_F9F9F9,
      width: 1.sw,
      height: 40.w,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .mapIndexed((index, item) => Obx(() =>
                _buildClassifyItem(index == controller.tabIndex.value, item)))
            .toList(),
        onTap: (index) {
          controller.tabIndex.value = index;
          if (kIsWeb) {
            controller.pageController!.jumpToPage(index);
          }
        },
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 5.w),
        indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
      ).marginSymmetric(horizontal: 10.w),
    );
  }

  _buildClassifyItem(bool isSelected, AdultGameModel item) {
    return Tab(
      child: Container(
        height: 23.w,
        alignment: Alignment.center,
        padding: EdgeInsets.only(left: 8.w, right: 8.w, bottom: 2.w),
        constraints: BoxConstraints(
          minWidth: 54.w,
        ),
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(isSelected
                    ? AppImagePath.comics_comic_icon_main_classify_selected
                    : AppImagePath.comics_comic_icon_main_classify_normal),
                fit: BoxFit.fill)),
        child: TextView(
          text: item.gameCollectionName ?? "",
          fontSize: 12.5.w,
          color: isSelected ? COLOR.white : COLOR.color_4856CC,
        ),
      ),
    );
  }

  _buildTabView(HomeAdultgameController controller) {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabs.mapIndexed((index, item) {
        return KeepAliveWrapper(
          child: HomeAdultChildView(
            index: index,
            id: item.gameCollectionId ?? 0,
          ),
        );
      }).toList(),
    ).marginSymmetric(horizontal: 10.w);
  }

  _buildPageView(HomeAdultgameController controller) {
    return PageView.builder(
      controller: controller.pageController,
      itemCount: controller.tabs.length,
      onPageChanged: (index) => controller.tabIndex.value = index,
      itemBuilder: (context, index) {
        final item = controller.tabs[index];
        return HomeAdultChildView(
          index: index,
          id: item.gameCollectionId ?? 0,
        );
      },
    ).marginSymmetric(horizontal: 10.w);
  }
}

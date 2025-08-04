import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video_controls/src/controls/methods/video_state.dart';
import 'package:visibility_detector/visibility_detector.dart';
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
import '../../../../model/comics/comics_tag.dart';
import '../home_comic_child/home_comic_child_view.dart';
import '../home_comic_main_child/home_comic_main_child_controller.dart';
import '../home_comic_main_child/home_comic_main_child_view.dart';
import 'home_comic_controller.dart';

class HomeComicPage extends StatelessWidget {
  const HomeComicPage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeComicController controller = Get.put(HomeComicController());
    return GetBuilder<HomeComicController>(builder: (controller) {
      return controller.tabController != null
          ? NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AdBanner.index(
                        height: 170.w,
                      ),
                      10.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildTopItem(
                              img: AppImagePath.comics_comic_icon_bookshelf,
                              onTap: controller.toBookShelf),
                          _buildTopItem(
                              img: AppImagePath.comics_comic_icon_rank,
                              onTap: controller.toRank),
                          _buildTopItem(
                              img: AppImagePath.comics_comic_icon_collection,
                              onTap: controller.toCollection),
                          _buildTopItem(
                              img: AppImagePath.comics_comic_icon_end,
                              onTap: controller.toCompletion),
                          _buildTopItem(
                              img: AppImagePath.comics_comic_icon_classify,
                              onTap: controller.toClassify),
                        ],
                      ),
                      5.verticalSpace,
                    ],
                  ).marginSymmetric(horizontal: 10.w),
                ),
                SliverPersistentHeader(
                    pinned: true,
                    delegate: TabBarDelegate(child: _buildTab(controller)))
              ],
              body: _buildTabView(controller),
            )
          : const SizedBox.shrink();
    });
  }

  _buildTopItem({required String img, required VoidCallback onTap}) {
    return ImageView(
      src: img,
      width: 63.w,
    ).onOpaqueTap(onTap);
  }

  _buildTab(HomeComicController controller) {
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

  _buildClassifyItem(bool isSelected, ComicsTagModel item) {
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
          text: item.title ?? "",
          fontSize: 12.5.w,
          color: isSelected ? COLOR.white : COLOR.color_4856CC,
        ),
      ),
    );
  }

  _buildTabView(HomeComicController controller) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      child:
          kIsWeb ? _buildPageView(controller) : _buildTabChildView(controller),
    );
  }

  _buildPageView(HomeComicController controller) {
    return PageView.builder(
      controller: controller.pageController,
      itemCount: controller.tabs.length,
      onPageChanged: (index) {
        debugPrint('onPageChange index = $index');
        controller.tabIndex.value = index;
      },
      itemBuilder: (context, index) {
        final item = controller.tabs[index];
        return item.id == null
            ? HomeComicMainChildPage()
            : HomeComicChildPage(
                index: index,
                id: item.tagId ?? 0,
              );
      },
    );
  }

  _buildTabChildView(HomeComicController controller) {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabs.mapIndexed((index, item) {
        return KeepAliveWrapper(
          child: item.id == null
              ? HomeComicMainChildPage()
              : HomeComicChildPage(
                  index: index,
                  id: item.tagId ?? 0,
                ),
        );
      }).toList(),
    );
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/home_novel_child/home_novel_child_controller.dart';

import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/image_view.dart';
import '../../../components/keep_alive_wrapper.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/comics/comics_classify.dart';
import '../../../model/novel/novel_classify_model.dart';
import '../../../model/novel/novel_tag_model.dart';
import '../../../utils/color.dart';
import '../home/home_adult_game/tab_bar_delegate.dart';
import '../home/home_comic_main_child/home_comic_main_child_controller.dart';
import 'home_novel_child/home_novel_child_view.dart';
import 'novel_page_controller.dart';

class NovelPage extends StatelessWidget {
  const NovelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final NovelPageController controller = Get.put(NovelPageController());
    return GetBuilder<NovelPageController>(builder: (controller) {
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
                              img: AppImagePath.comics_novel_icon_bookshelf,
                              onTap: controller.toBookShelf),
                          _buildTopItem(
                              img: AppImagePath.comics_novel_icon_rank,
                              onTap: controller.toRank),
                          _buildTopItem(
                              img: AppImagePath.comics_novel_icon_end,
                              onTap: controller.toCompletion),
                          _buildTopItem(
                              img: AppImagePath.comics_novel_icon_classify,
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
      width: 79.w,
    ).onOpaqueTap(onTap);
  }

  _buildTab(NovelPageController controller) {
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

  _buildClassifyItem(bool isSelected, NovelTagModel item) {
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

  _buildTabView(NovelPageController controller) {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabs.mapIndexed((index, item) {
        return KeepAliveWrapper(
          child: HomeNovelChildPage(
            index: index,
            id: item.tagId ?? 0,
          ),
        );
      }).toList(),
    ).marginSymmetric(horizontal: 10.w);
  }

  _buildPageView(NovelPageController controller) {
    return PageView.builder(
      controller: controller.pageController,
      itemCount: controller.tabs.length,
      onPageChanged: (index) => controller.tabIndex.value = index,
      itemBuilder: (context, index) {
        final item = controller.tabs[index];
        return HomeNovelChildPage(
          index: index,
          id: item.tagId ?? 0,
        );
      },
    ).marginSymmetric(horizontal: 10.w);
  }
}

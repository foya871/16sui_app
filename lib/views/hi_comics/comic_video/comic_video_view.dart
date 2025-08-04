import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad_banner/ad_banner.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/short_widget/station_base_cell/station_base_cell_controller.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/tag/tags_model.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'comic_video_controller.dart';
import 'comics_video_station_main_page.dart';
import 'comics_video_station_page.dart';

class ComicVideoPage extends StatelessWidget {
  ComicVideoPage({super.key});

  final ComicVideoController controller = Get.put(ComicVideoController());
  final StationBaseCellController stationBaseCellController =
      Get.put(StationBaseCellController());

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          SliverToBoxAdapter(
            child: AdBanner.index(height: 170.w)
                .marginOnly(bottom: 10.w, left: 10.w, right: 10.w),
          ),
          SliverToBoxAdapter(
            child: _buildVideoList().marginBottom(10.w),
          )
        ];
      },
      body: Column(children: [
        _buildTabBar(),
        Expanded(child: kIsWeb ? _buildPagerView() : _buildTabBarView()),
      ]),
    );
  }

  _buildTabBar() {
    return Container(
      color: COLOR.color_F9F9F9,
      margin: EdgeInsets.only(bottom: 5.w),
      width: 1.sw,
      height: 23.w,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabList
            .mapIndexed((index, item) => Obx(
                () => _buildTagItem(index == controller.tabIndex.value, item)))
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

  _buildTagItem(bool isSelected, TagsModel item) {
    return Tab(
      child: Container(
        height: 23.w,
        alignment: Alignment.center,
        padding: EdgeInsets.only(left: 8.w, right: 8.w),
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
          text: item.tagsTitle ?? "",
          fontSize: 12.5.w,
          color: isSelected ? COLOR.white : COLOR.color_4856CC,
        ),
      ),
    );
  }

  Widget _buildVideoList() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ImageView(
            src: AppImagePath.comics_video_comic_video1,
            width: 79.w,
          ).onOpaqueTap(() {
            controller.onClickVideo("hot");
          }),
          ImageView(
            src: AppImagePath.comics_video_comic_video2,
            width: 79.w,
          ).onOpaqueTap(() {
            controller.onClickVideo("free");
          }),
          ImageView(
            src: AppImagePath.comics_video_comic_video3,
            width: 79.w,
          ).onOpaqueTap(() {
            controller.onClickVideo("vip");
          }),
          ImageView(
            src: AppImagePath.comics_video_comic_video4,
            width: 79.w,
          ).onOpaqueTap(() {
            controller.onClickVideo("gold");
          }),
        ],
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabList.map((e) {
        if (e.tagsId == 0) {
          return ComicsVideoStationMainPage(
            classifyId: e.tagsId,
            classifyTitle: e.tagsTitle,
          ).keepAlive;
        }
        return ComicsVideoStationPage(
          tagsId: e.tagsId,
          tagsTitle: e.tagsTitle,
        );
      }).toList(),
    );
  }

  Widget _buildPagerView() {
    return PageView.builder(
        controller: controller.pageController,
        itemCount: controller.tabList.length,
        onPageChanged: (index) => controller.tabIndex.value = index,
        itemBuilder: (context, index) {
          var e = controller.tabList[index];
          if (e.tagsId == 0) {
            return ComicsVideoStationMainPage(
              classifyId: e.tagsId,
              classifyTitle: e.tagsTitle,
            ).keepAlive;
          }
          return ComicsVideoStationPage(
            tagsId: e.tagsId,
            tagsTitle: e.tagsTitle,
          );
        });
  }
}

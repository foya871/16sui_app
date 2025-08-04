import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/comic_video/comic_video_view.dart';
import 'package:years_old_16/views/hi_comics/novel/novel_page.dart';

import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'home/home_adult_game/home_adultgame_view.dart';
import 'home/home_comic/home_comic_view.dart';
import 'home/home_comic_main_child/home_comic_main_child_controller.dart';
import 'novel/home_novel_child/home_novel_child_controller.dart';

class HiComicsPage extends StatefulWidget {
  const HiComicsPage({super.key});

  @override
  State<HiComicsPage> createState() => _HiComicsPageState();
}

class _HiComicsPageState extends State<HiComicsPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  List<(String, String)> tabs = [
    (AppImagePath.comics_tab_1, AppImagePath.comics_tab_1_y),
    (AppImagePath.comics_tab_2, AppImagePath.comics_tab_2_y),
    (AppImagePath.comics_tab_3, AppImagePath.comics_tab_3_y),
    (AppImagePath.comics_tab_4, AppImagePath.comics_tab_4_y),
  ];
  var tabIndex = 0.obs;

  @override
  void initState() {
    tabController = TabController(
        length: tabs.length, vsync: this, initialIndex: tabIndex.value);
    super.initState();
    tabController.addStableListener((index) {
      debugPrint(
        'addStableListener index = $index',
      );
      tabIndex.value = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: _buildTabBar(),
      ),
      body: VisibilityDetector(
        key: const Key("HiComicsPage"),
        onVisibilityChanged: (VisibilityInfo info) {
          if (Get.isRegistered<HomeComicMainChildController>()) {
            Get.find<HomeComicMainChildController>().requestWatchRecord();
          }
          if (Get.isRegistered<HomeNovelChildController>(tag: "00")) {
            Get.find<HomeNovelChildController>(tag: "00").requestWatchRecord();
          }
        },
        child: TabBarView(
          controller: tabController,
          children: [
            const HomeComicPage().keepAlive,
            ComicVideoPage().keepAlive,
            const NovelPage().keepAlive,
            const HomeAdultgameView(),
          ],
        ),
      ),
    );
  }

  _buildTabBar() {
    return Align(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: tabController,
        physics: const NeverScrollableScrollPhysics(),
        tabs: tabs
            .asMap()
            .entries
            .map((e) => Obx(() => Image.asset(
                  tabIndex.value == e.key ? e.value.$2 : e.value.$1,
                  height: 38.w,
                  fit: BoxFit.fitHeight,
                )))
            .toList(),
        onTap: (index) => tabIndex.value = index,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        indicatorPadding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 10.w),
        indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
      ),
    );
  }
}

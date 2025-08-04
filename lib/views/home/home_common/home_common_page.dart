import 'dart:async';

import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/short_widget/video_base_cell.dart';
import 'package:years_old_16/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/classify/classify_models.dart';
import 'package:years_old_16/model/tag/tags_model.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/player/views/av_player_loading.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/notice_marquee_view.dart';
import '../../../components/text_view.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../model/home_ann_modle.dart';
import '../../../services/app_service.dart';
import '../../../services/storage_service.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import 'home_common_logic.dart';
import 'home_common_state.dart';

class HomeCommonPage extends StatefulWidget {
  final ClassifyModel model;

  const HomeCommonPage({super.key, required this.model});

  @override
  State<HomeCommonPage> createState() => _HomeCommonPageState();
}

class _HomeCommonPageState extends State<HomeCommonPage> {
  ClassifyModel get model => widget.model;
  final storageService = Get.find<StorageService>();
  StreamSubscription? classifyChangeSubs;

  HomeCommonLogic get logic =>
      Get.find<HomeCommonLogic>(tag: model.classifyTitle);

  HomeCommonState get state => logic.state;

  var _vertical = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _vertical = storageService.isVertical ?? false;
    classifyChangeSubs = EventBusInst.listen<isVerticalEvent>((value) {
      _vertical = storageService.isVertical ?? false;
      setState(() {});
    });
  }

  @override
  void dispose() {
    if (Get.isRegistered<HomeCommonLogic>(tag: model.classifyTitle)) {
      Get.delete<HomeCommonLogic>(tag: model.classifyTitle);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExtendedNestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        final appService = Get.find<AppService>();
        List<HomeAnnModle> homeANNList = appService.annHome.value;
        return [
          Obx(() {
            var list = logic.tags;
            final ads = AdUtils().getAdLoadInOrder(AdApiType.TOP_BANNER);
            var row = ((list.length ~/ 4) + (list.length % 4 > 0 ? 1 : 0));
            var h = row * 35.w +
                (row + 1) * 5.w +
                (homeANNList.isNotEmpty ? logic.noticeH.value : 0);
            final adH = (Get.width - 30.w) / (332 / 170) + 10.w;
            if (ads.isNotEmpty) h = h + adH;
            return SliverAppBar(
              expandedHeight: h,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.pin,
                background: Column(
                  children: [
                    if (ads.isNotEmpty)
                      const AdBanner(adress: AdApiType.TOP_BANNER)
                          .marginSymmetric(vertical: 5.w, horizontal: 10.w),
                    NoticeMarqueeView(
                      backgroundColor: COLOR.color_ebf3ff,
                      isOtherAnn: false,
                      isHome: true,
                      onClose: () {
                        logic.noticeH.value = 0;
                      },
                    ).marginSymmetric(horizontal: 10),
                    Wrap(
                      spacing: 6.w,
                      runSpacing: 6.w,
                      children: list
                          .map(
                            (v) => buildTagItem(
                              v.tagsTitle ?? '',
                              onTap: () {
                                Get.toTagVideos(
                                  TagsModel.fromJson(
                                    {"tagsTitle": v.tagsTitle},
                                  ),
                                );
                              },
                            ),
                          )
                          .toList(),
                    ).marginOnly(top: logic.noticeH.value == 0 ? 0 : 5.w),
                  ],
                ),
              ),
            );
          })
        ];
      },
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            height: 25.w,
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    controller: logic.tabController,
                    tabAlignment: TabAlignment.start,
                    isScrollable: true,
                    indicator: const EasyFixedIndicator(height: 0),
                    labelColor: COLOR.color_63d2ff,
                    unselectedLabelColor: COLOR.color_8e8e93,
                    labelStyle: TextStyle(fontSize: 14.w),
                    unselectedLabelStyle: TextStyle(fontSize: 14.w),
                    labelPadding: EdgeInsets.only(right: 26.w),
                    tabs: state.tabs
                        .map((v) => Tab(
                              text: v,
                            ))
                        .toList(),
                    dividerColor: Colors.transparent,
                  ),
                ),

                ///切换按钮
                Image.asset(
                  _vertical
                      ? AppImagePath.home_ic_black_menu_two
                      : AppImagePath.home_vertical,
                  width: 15.w,
                  height: 15.w,
                ).onTap(() {
                  _vertical = !_vertical;
                  storageService.setVertical(_vertical);
                  EventBusInst.fire(isVerticalEvent());
                })
              ],
            ),
          ),
          Expanded(
              child: RefreshIndicator(
            onRefresh: () => Future.sync(() => logic.pageController.refresh()),
            child: _vertical
                ? _verticalList()
                : PagedGridView<int, VideoBaseModel>(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    addAutomaticKeepAlives: true,
                    pagingController: logic.pageController,
                    builderDelegate: PagedChildBuilderDelegate(
                      itemBuilder: (context, item, index) =>
                          VideoBaseCell.small(video: item),
                      noMoreItemsIndicatorBuilder: (_) => const NoMore(),
                      noItemsFoundIndicatorBuilder: (_) => const NoData(),
                      firstPageProgressIndicatorBuilder: (context) =>
                          const BaseLoadingWidget(),
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _vertical ? 1 : 2,
                      mainAxisSpacing: 10.w,
                      crossAxisSpacing: 7.w,
                      childAspectRatio:
                          VideoBaseCell.smallAsp(baseHorizonW: 15.w),
                    ),
                  ),
          )),
        ],
      ),
    );
  }

  Widget _verticalList() {
    return PagedMasonryGridView(
      pagingController: logic.pageController,
      gridDelegateBuilder: (childCount) =>
          const SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1),
      addAutomaticKeepAlives: true,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.w),
      builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          //插入广告
          // if (value.isVideAdMark) {
          //   return Column(
          //     crossAxisAlignment: CrossAxisAlignment.start,
          //     children: [
          //     //  ImageView(
          //     // width: Get.width,
          //     // height: Get.height / (ads.length > 3 ? 3 : ads.length),
          //     // src: value[index].adImage,
          //     // fit: BoxFit.fill,
          //     // defaultPlace:
          //     // widget.placeholder ?? AppImagePath.app_default_placeholder,
          //   )
          //       .onTap(() => kAdjump(ads[index]))
          //       .marginBottom(index == adLength - 1 ? 0 : 5.w);
          //       8.verticalSpaceFromWidth,
          //       TextView(
          //         text: '广告',
          //         color: Colors.white,
          //         fontSize: 13.w,
          //       ),
          //     ],
          //   );
          // }
          return VideoBaseCell.big(video: value).marginBottom(10.w);
        },
      ),
    );
  }

  Widget buildTagItem(String v, {VoidCallback? onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: COLOR.color_ECECEE,
        borderRadius: BorderRadius.circular(5.r),
      ),
      width: 84.w,
      height: 35.w,
      alignment: Alignment.center,
      child: Text(
        v,
        style: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_111316,
            fontWeight: FontWeight.w500),
      ),
    ).onTap(onTap);
  }
}

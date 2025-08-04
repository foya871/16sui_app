import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:years_old_16/components/keep_alive_wrapper.dart';
import 'package:years_old_16/components/no_more/no_data.dart';
import 'package:years_old_16/components/short_widget/video_base_cell.dart';
import 'package:years_old_16/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/model/video_base_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/search/search_result/comics_result_view.dart';
import 'package:years_old_16/views/search/search_result/game_result_view.dart';
import 'package:years_old_16/views/search/search_result/post_result_view.dart';
import 'package:years_old_16/views/search/search_result/topic_result_view.dart';
import 'package:years_old_16/views/search/search_result/video_result_view.dart';

import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/widget_utils.dart';
import 'dcomic_result_view.dart';
import 'novel_result_view.dart';
import 'same_city_result_view.dart';
import 'search_result_page_controller.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                KeepAliveWrapper(child: VideoResultView()),
                KeepAliveWrapper(child: PostResultView()),
                KeepAliveWrapper(child: ComicsResultView()), //漫画
                KeepAliveWrapper(child: DcomicResultView()), //动漫
                KeepAliveWrapper(child: NovelResultView()), //小说
                KeepAliveWrapper(child: SameCityResultView()), //外围
                KeepAliveWrapper(child: GameResultView()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),
      titleSpacing: 0,
      title: GestureDetector(
        onTap: Get.back,
        child: Container(
          decoration: BoxDecoration(
            color: COLOR.color_f3f5f8,
            borderRadius: BorderRadius.circular(16.w),
          ),
          height: 32.w,
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              ImageView(
                src: AppImagePath.home_ic_grey_search,
                width: 15.w,
              ),
              Expanded(
                child: SizedBox(
                  height: 30.w,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: TextView(
                        text: controller.keyWord,
                        fontSize: 14.w,
                        color: COLOR.color_111316,
                      ),
                    ),
                  ),
                ),
              ),
              10.horizontalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    var indicatorColor = COLOR.color_63d2ff;
    var selectedColor = COLOR.color_63d2ff;
    var unselectedColor = COLOR.black;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
      fontWeight: FontWeight.w400,
    );
    return SizedBox(
      height: 30.w,
      child: Container(
        alignment: Alignment.centerLeft,
        margin: EdgeInsets.only(left: 10.w),
        child: TabBar(
          controller: controller.tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: selectedStyle,
          unselectedLabelStyle: unselectedStyle,
          indicatorColor: indicatorColor,
          dividerHeight: 0,
          padding: EdgeInsets.zero,
          labelPadding: EdgeInsets.only(right: 20.w),
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          indicator: EasyFixedIndicator(
            color: indicatorColor,
            width: 10.w,
            height: 3.w,
            borderRadius: BorderRadius.circular(2.w),
          ),
          tabs: controller.tabs.map((e) {
            return Tab(text: e);
          }).toList(),
        ),
      ),
    );
  }

// Widget _buildVideoList({required bool isLongVideo}) {
//   return EasyRefresh(
//     controller: isLongVideo
//         ? controller.refreshControllerLong
//         : controller.refreshControllerShort,
//     refreshOnStart: true,
//     onRefresh: () => controller.getSearchResult(isRefresh: true),
//     onLoad: () => controller.getSearchResult(isRefresh: false),
//     child: PagedGridView<int, VideoBaseModel>(
//       padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
//       addAutomaticKeepAlives: true,
//       pagingController: isLongVideo
//           ? controller.pagingControllerLong
//           : controller.pagingControllerShort,
//       builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
//         firstPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
//         newPageProgressIndicatorBuilder: (_) => const SizedBox.shrink(),
//         noItemsFoundIndicatorBuilder: (_) => const NoData(),
//         itemBuilder: (_, item, __) => isLongVideo
//             ? VideoBaseCell.small(video: item)
//             : VideoBaseCell.big(
//                 video: item,
//                 onTap: () => Get.toShortVideoPlay(
//                     controller.pagingControllerShort.itemList ?? [],
//                     idx: __)),
//       ),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         mainAxisSpacing: 10.w,
//         crossAxisSpacing: 8.w,
//         crossAxisCount: 2,
//         childAspectRatio: isLongVideo ? 163 / 150 : 163 / 270,
//       ),
//     ),
//   );
// }
}

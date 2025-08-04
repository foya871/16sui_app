import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/ad/ad_enum.dart';
import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/app_bar/fixed_height_sliver_app_bar.dart';
import '../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data_sliver_list.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/play/video_info_model.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../widget/home_rank_cell.dart';
import '../widget/home_recommend_block.dart';
import 'home_rank_logic.dart';

class HomeRankPage extends GetView<HomeRankLogic> {
  const HomeRankPage({super.key});

  Widget _buildAd() => AdBanner(
        adress: AdApiType.TOP_BANNER,
        margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
      );

  Widget _buildRecommend() =>
      Obx(() => HomeRecommendBlock(videos: controller.recommendList()));

  Widget _buildTabItem(String v, {required bool selected}) => Container(
        width: 84.w,
        height: 30.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? COLOR.white : COLOR.color_f3f5f8,
          borderRadius: BorderRadius.circular(5.r),
          border: selected
              ? Border.all(color: COLOR.color_63d2ff, width: 1.r)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              v,
              style: TextStyle(
                  fontSize: 15.w,
                  color: selected ? COLOR.color_63d2ff : COLOR.color_8e8e93,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(
              width: 5.w,
            ),
            ImageView(
              src: selected
                  ? AppImagePath.home_ic_blue_arrow_down
                  : AppImagePath.home_ic_grey_arrow_down,
              width: 10.r,
            ),
          ],
        ),
      );

  Widget _buildSilverTabBar() => FixedHeightSliverAppBar(
        height: 44.w,
        pinned: true,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          alignment: Alignment.center,
          child: TabBar(
            controller: controller.tabController,
            indicator: const BoxDecoration(),
            tabAlignment: TabAlignment.fill,
            labelPadding: EdgeInsets.zero,
            onTap: (i) => controller.onTabChange(BaseRefreshTabIndexKey(i)),
            tabs: controller.tabs
                .mapIndexed(
                  (i, v) => _buildTabItem(
                    v,
                    selected: controller.currentTabIndex == i,
                  ),
                )
                .toList(),
            dividerColor: Colors.transparent,
          ),
        ),
      );

  Widget _buildSliverVideos() => Obx(() {
        final data = controller.getCurrentData<VideoInfoModel>();
        final dataInited = controller.currentDataInited;
        return NoDataSliverList.builder(
          itemCount: data.length,
          itemBuilder: (context, i) => HomeRankCell(MapEntry(i, data[i])),
          noData: dataInited,
        );
      });

  Widget _buildBody(ScrollPhysics physics) => CustomScrollView(
        physics: physics,
        slivers: [
          _buildAd().sliver,
          _buildRecommend().sliver,
          _buildSilverTabBar(),
          _buildSliverVideos(),
        ],
      );

  @override
  Widget build(BuildContext context) => Obx(
        () => BaseRefreshShareTabWidget.builder(
          controller,
          childBuilder: (context, physics) => _buildBody(physics),
          enableLoad: controller.currentTabIndex == HomeRankLogic.tabIndexTotal,
        ),
      );
}

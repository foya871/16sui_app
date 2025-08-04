import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/ad_banner/ad_banner.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/community/community_topic_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/community_page_controller.dart';
import 'package:years_old_16/views/community/list/community_list_page.dart';
import 'package:years_old_16/views/community/poster/poster_more_page.dart';
import 'package:years_old_16/views/community/topic/topic_more_page.dart';
import 'package:years_old_16/views/community/widget/district_button_view.dart';
import 'package:years_old_16/views/community/widget/tab_bar_delegate.dart';

import '../../components/ad/ad_enum.dart';

class CommunityChildPage extends StatefulWidget {
  const CommunityChildPage({
    super.key,
    required this.classify,
  });

  final String classify;

  @override
  State createState() => _CommunityChildPageState();
}

class _CommunityChildPageState extends State<CommunityChildPage> {
  var topics = <CommunityTopicModel>[];
  final controller = Get.find<CommunityPageController>();

  @override
  void initState() {
    getHotTopic(classify: widget.classify);
    super.initState();
  }

  Future getHotTopic({
    required String classify,
  }) async {
    final result = await Api.getHotTopic(classify: classify);

    if (result != null) {
      setState(() {
        List<CommunityTopicModel> list = [];
        list = result;
        topics = list;
      });
    }
  }

  _buildDistrict() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        DistrictButtonView(
          type: 1,
        ),
        DistrictButtonView(
          type: 2,
        ),
        DistrictButtonView(
          type: 3,
        ),
        DistrictButtonView(
          type: 4,
        ),
      ],
    ).marginOnly(left: 10.w, top: 15.w, right: 10.w).sliver;
  }

  _buildTopic() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Image.asset(
                  AppImagePath.community_line_vertical,
                  width: 3.w,
                  height: 15.w,
                  fit: BoxFit.fitHeight,
                ).marginOnly(bottom: 1.w),
                Text(
                  '精选话题',
                  style: TextStyle(
                    color: COLOR.black,
                    fontSize: 15.w,
                    fontWeight: FontWeight.w600,
                  ),
                ).marginOnly(left: 5.w),
              ],
            ),
            Row(
              children: <Widget>[
                Text(
                  '更多',
                  style: TextStyle(
                    color: COLOR.color_9f9f9f,
                    fontSize: 12.w,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Image.asset(
                  AppImagePath.community_arrow_right,
                  width: 10.w,
                  height: 10.w,
                ),
              ],
            ).onOpaqueTap(() {
              Navigator.push(
                Get.context!,
                MaterialPageRoute(
                  builder: (context) => TopicMorePage(
                    classify: widget.classify,
                  ),
                ),
              );
            }),
          ],
        ),
        if (topics.isNotEmpty)
          Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            children: topics.asMap().entries.map((e) {
              var model = e.value;
              return Stack(
                children: <Widget>[
                  ImageView(
                    src: model.logo ?? '',
                    width: 111.w,
                    height: 50.w,
                    borderRadius: Styles.borderRadius.xs,
                  ),
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      AppImagePath.community_topic_shadow,
                      width: 111.w,
                      height: 50.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            model.name ?? '',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 13.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '${model.postNum ?? 0}个帖子',
                            style: TextStyle(
                              color: COLOR.color_cecece,
                              fontSize: 12.w,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ).onOpaqueTap(() {
                Get.toTopicDetail(topic: model.name ?? '');
              });
            }).toList(),
          ).marginOnly(top: 7.w),
      ],
    ).marginOnly(left: 10.w, top: 10.w, right: 10.w).sliver;
  }

  _buildPoster() {
    return Obx(() {
      return controller.posterList.isNotEmpty
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Image.asset(
                          AppImagePath.community_line_vertical,
                          width: 3.w,
                          height: 15.w,
                          fit: BoxFit.fitHeight,
                        ).marginOnly(bottom: 1.w),
                        Text(
                          '16岁花魁楼主',
                          style: TextStyle(
                            color: COLOR.black,
                            fontSize: 15.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ).marginOnly(left: 5.w),
                      ],
                    ),
                    Row(
                      children: <Widget>[
                        Text(
                          '更多',
                          style: TextStyle(
                            color: COLOR.color_9f9f9f,
                            fontSize: 12.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 10.w,
                          height: 10.w,
                        ),
                      ],
                    ).marginOnly(right: 15.w).onOpaqueTap(() {
                      Navigator.push(
                        Get.context!,
                        MaterialPageRoute(
                          builder: (context) => const PosterMorePage(),
                        ),
                      );
                    }),
                  ],
                ),
                SizedBox(
                  height: 83.5.w,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.posterList.length,
                      itemBuilder: (context, index) {
                        var model = controller.posterList[index];
                        return Column(
                          children: <Widget>[
                            Stack(
                              children: <Widget>[
                                SizedBox(
                                  height: 63.w,
                                ),
                                CircleImage.network(
                                  model.logo ?? '',
                                  size: 56.w,
                                ),
                                if (model.online == true)
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 0,
                                    child: Center(
                                      child: Image.asset(
                                        AppImagePath.community_online,
                                        width: 26.w,
                                        height: 14.w,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              (model.nickName?.length ?? 0) > 4
                                  ? model.nickName!.substring(0, 4)
                                  : model.nickName ?? '',
                              style: TextStyle(
                                color: COLOR.black,
                                fontSize: 13.w,
                              ),
                            ),
                          ],
                        ).marginOnly(right: 10.w).onOpaqueTap(() {
                          Get.toBloggerDetail(userId: model.userId ?? 0);
                        });
                      }),
                ).marginOnly(top: 5.w),
              ],
            ).marginOnly(left: 10.w, top: 15.w).sliver
          : const SizedBox.shrink().sliver;
    });
  }

  _buildTabBar() {
    var selectedColor = COLOR.color_63d2ff;
    var unselectedColor = COLOR.color_8e8e93;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w400,
    );

    return Container(
      width: double.infinity,
      height: 37.w,
      color: COLOR.themColor,
      padding: EdgeInsets.only(left: 10.w, top: 10.w),
      child: TabBar(
        controller: controller.childTabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 45.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: const [
          Tab(text: '精选'),
          Tab(text: '最新'),
          Tab(text: '最热'),
        ],
      ),
    );
  }

  _buildPersistentTabBar(bool innerBoxIsScrolled) {
    return SliverPersistentHeader(
      pinned: innerBoxIsScrolled,
      delegate: TabBarDelegate(
        child: _buildTabBar(),
      ),
    );
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.childTabController,
      children: <Widget>[
        CommunityListPage(
          dataType: 1,
          loadType: 1,
          classify: widget.classify,
        ).marginOnly(top: 10.w),
        CommunityListPage(
          dataType: 2,
          loadType: 2,
          classify: widget.classify,
        ).marginOnly(top: 10.w),
        CommunityListPage(
          dataType: 3,
          loadType: 3,
          classify: widget.classify,
        ).marginOnly(top: 10.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          const AdBanner(adress: AdApiType.TOP_BANNER)
              .marginOnly(left: 10.w, top: 10.w, right: 10.w)
              .sliver,
          if (widget.classify == '推荐') _buildDistrict(),
          if (widget.classify == '推荐') _buildPoster(),
          _buildTopic(),
          _buildPersistentTabBar(innerBoxIsScrolled),
        ];
      },
      body: _buildTabBarView(),
    );
  }
}

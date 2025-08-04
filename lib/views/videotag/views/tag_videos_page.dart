import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/app_bg_view.dart';
import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/short_widget/video_base_cell.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../controllers/tag_videos_page_controller.dart';

class TagVideosPage extends GetView<TagVideosPageController> {
  const TagVideosPage({super.key});

  Widget _buildBody() => CustomScrollView(
        slivers: [
          Obx(() {
            final data = controller.data;
            final dataInited = controller.dataInited;
            return SliverGrid.builder(
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.w,
                childAspectRatio: VideoBaseCell.smallAsp(baseHorizonW: 15.w),
                mainAxisSpacing: 10.w,
              ),
              itemBuilder: (context, index) =>
                  VideoBaseCell.small(video: data[index]),
            );
          })
        ],
      ).baseMarginHorizontal;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: COLOR.black,
              ),
              onPressed: () => Get.back(),
            ),
            title: GetBuilder<TagVideosPageController>(
          init: controller,
          builder: (_) {
            return Text(
              _.tag.tagsTitle,
              style: TextStyle(
                  fontSize: 18.w,
                  color: const Color(0xff000000),
                  fontWeight: FontWeight.bold),
            );
          },
        )),
        body: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: _buildTabBar(),
            ),
            Expanded(
                child: BaseRefreshSimpleWidget(
              controller,
              child: Container(
                alignment: Alignment.center,
                child: Obx(() {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: GridView.builder(
                      itemCount: controller.data.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10.w,
                        childAspectRatio:
                            VideoBaseCell.smallAsp(baseHorizonW: 10.w),
                        mainAxisSpacing: 10.w,
                      ),
                      itemBuilder: (context, index) =>
                          VideoBaseCell.small(video: controller.data[index]),
                    ),
                  );
                }),
              ),
            ))
          ],
        ),
      );

  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        children: [
          Expanded(
            child: Obx(() => TabBar(
                  controller: controller.tabController,
                  tabs: controller.videoTabs.asMap().entries.map((v) {
                    return Obx(() {
                      var selected = controller.videoTabIndex.value == v.key;
                      return AppBgView(
                        text: v.value,
                        textSize: 14.w,
                        textColor: selected ? COLOR.white : COLOR.color_8e8e93,
                        // margin: EdgeInsets.only(left: 15.w),
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 2.w),
                        backgroundColor:
                            selected ? COLOR.color_63d2ff : COLOR.color_f3f5f8,
                        borderRadius: BorderRadius.circular(13.w),
                        onTap: () {
                          controller.videoTabIndex.value = v.key;
                          controller
                              .setSortMark(controller.videoTabIndex.value);
                          controller.onRefresh();
                        },
                      );
                    });
                  }).toList(),
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicator: const BoxDecoration(),
                  labelPadding: EdgeInsets.symmetric(horizontal: 5.w),
                  dividerHeight: 0,
                )),
          ),
        ],
      ),
    );
  }
}

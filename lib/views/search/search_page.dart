import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/ad_banner/ad_banner.dart';
import '../../components/image_view.dart';
import '../../components/short_widget/video_base_search_bottom_cell.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../../utils/utils.dart';
import 'search_input_widget.dart';
import 'search_page_controller.dart';

class SearchPage extends GetView<SearchPageController> {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: _buildBodyView(),
    );
  }

  _buildAppBarView() {
    return AppBar(
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
        ),
        onPressed: () => Get.back(),
      ),
      title: Container(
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
              child: SearchInputWidget(
                controller: controller.searchInputWidgetController,
              ),
            )
          ],
        ),
      ),
      actions: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Text(
            '搜索',
            style: TextStyle(fontSize: 15.w, color: COLOR.black),
          ),
        ).onTap(() => controller.startToSearch(controller.getSearchKey(), 1)),
      ],
    );
  }

  _buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: COLOR.color_63d2ff,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                height: 15.w,
                width: 3.w,
              ),
              SizedBox(
                width: 5.w,
              ),
              TextView(text: "搜索记录", color: COLOR.black, fontSize: 16.w),
              const Spacer(),
              ImageView(
                      src: AppImagePath.search_ic_clear,
                      width: 16.w,
                      height: 16.w)
                  .onOpaqueTap(
                () => controller.clearHistory(),
              ),
            ],
          ),
          10.verticalSpace,
          _buildSearchHistory(),
          20.verticalSpace,
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: COLOR.color_63d2ff,
                  borderRadius: BorderRadius.circular(5.w),
                ),
                height: 15.w,
                width: 3.w,
              ),
              SizedBox(
                width: 5.w,
              ),
              TextView(text: "热门搜索", color: COLOR.black, fontSize: 16.w),
            ],
          ),
          10.verticalSpace,
          _buildSearchHotWord(),
          15.verticalSpace,
          AdBanner(
            adress: AdApiType.TOP_BANNER,
            height: 100.w,
          ),
          15.verticalSpace,
          buildSelectList(),
          // 12.verticalSpaceFromWidth.sliver,
          10.verticalSpace,
          _verticalList(),
          // Obx(() {
          //   return ListView.builder(
          //     padding: EdgeInsets.zero,
          //     shrinkWrap: true,
          //     physics: const NeverScrollableScrollPhysics(),
          //     itemCount: controller.hotSpots.length,
          //     itemBuilder: (context, index) => buildHotVideo(index),
          //   );
          // })
        ],
      ),
    ).paddingSymmetric(horizontal: 14.w, vertical: 10.w);
  }

  Widget buildSelectList() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Obx(() => buildSelectBtn(controller.index1.value))],
    );
  }

  Widget _verticalList() {
    return GetBuilder<SearchPageController>(builder: (c) {
      if (controller.pageController.itemList == null) {
        return Container();
      }
      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.pageController.itemList?.length,
        itemBuilder: (context, index) {
          final video = controller.pageController.itemList![index];
          String imageNum = "";
          int color = 0xffff4a78;
          if (index == 0) {
            imageNum = AppImagePath.community_number_01;
            color = 0xffff4a78;
          } else if (index == 1) {
            imageNum = AppImagePath.community_number_02;
            color = 0xffff7349;
          } else if (index == 2) {
            imageNum = AppImagePath.community_number_03;
            color = 0xffffab49;
          } else if (index == 3) {
            imageNum = AppImagePath.community_number_04;
            color = 0xff8e8e93;
          } else if (index == 3) {
            imageNum = AppImagePath.community_number_04;
            color = 0xff8e8e93;
          } else if (index == 4) {
            imageNum = AppImagePath.community_number_05;
            color = 0xff8e8e93;
          } else if (index == 5) {
            imageNum = AppImagePath.community_number_06;
            color = 0xff8e8e93;
          } else if (index == 6) {
            imageNum = AppImagePath.community_number_07;
            color = 0xff8e8e93;
          } else if (index == 7) {
            imageNum = AppImagePath.community_number_08;
            color = 0xff8e8e93;
          } else if (index == 8) {
            imageNum = AppImagePath.community_number_09;
            color = 0xff8e8e93;
          } else if (index == 9) {
            imageNum = AppImagePath.community_number_10;
            color = 0xff8e8e93;
          } else {
            imageNum = "";
            color = 0xff8e8e93;
          }
          return Container(
            child: Column(
              children: <Widget>[
                Container(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        height: 66,
                        alignment: Alignment.center,
                        child: Text(
                          "${index + 1}  ",
                          style: TextStyle(
                            fontSize: 15.w,
                            color: Color(color),
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic,
                          ),
                        )),
                    SizedBox(
                      width: index == 9 ? 5.w : 15,
                    ),
                    VideoBaseSearchBottomCell.small(video: video),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          SizedBox(
                            child: Text(
                              video.title ?? '',
                              maxLines: 2,
                              style: const TextStyle(
                                fontSize: 13,
                                overflow: TextOverflow.ellipsis,
                                color: COLOR.color_18191c,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(
                                AppImagePath.community_hot,
                                color: Color(color),
                                height: 11.h,
                              ),
                              SizedBox(
                                width: 7.w,
                              ),
                              Text(
                                '${Utils.numFmt(video.watchNum ?? 0)}播放',
                                maxLines: 2,
                                style: TextStyle(
                                  fontSize: 13,
                                  overflow: TextOverflow.ellipsis,
                                  color: Color(color),
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                )),
                SizedBox(
                  height: 7.h,
                )
              ],
            ),
          );
        },
      );
    });
  }

  buildSelectBtn(int index) {
    return SizedBox(
      width: 0.7.sw,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: ScrollController(),
        child: Container(
          padding: EdgeInsets.only(top: 8.w),
          child: Row(
            children: controller.list1
                .map((e) => GestureDetector(
                      onTap: () {
                        controller.setListIndex(controller.list1.indexOf(e));
                      },
                      child: Container(
                        height: 22.w,
                        alignment: Alignment.center,
                        child: Row(
                          children: [
                            Text(
                              e,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 14.w,
                                  fontWeight:
                                      index == controller.list1.indexOf(e)
                                          ? FontWeight.w600
                                          : FontWeight.w500,
                                  color: index == controller.list1.indexOf(e)
                                      ? COLOR.color_63d2ff
                                      : COLOR.color_666666.withAlpha(180)),
                            ),
                            SizedBox(
                              width: 16.w,
                            ),
                          ],
                        ),
                      ),
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }

  _buildSearchHistory() {
    return Obx(
      () => Wrap(
          spacing: 8.w,
          runSpacing: 10.w,
          alignment: WrapAlignment.start,
          children: controller.history
              .map((e) => buildSearchHistoryItem(e))
              .toList()),
    );
  }

  _buildSearchHotWord() {
    return Obx(() => GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 7.w,
          ),
          itemCount: controller.tags.length,
          itemBuilder: (context, index) {
            return TextView(
              text: controller.tags[index].hotTitle ?? '',
              color: COLOR.color_8e8e93,
              fontSize: 13.w,
            ).onOpaqueTap(() {
              controller.startToSearch(controller.tags[index].hotTitle ?? "",
                  controller.tags[index].videoMark ?? 0);
            });
          },
        ));
  }

  Widget buildHotVideo(int index) {
    var item = controller.hotSpots[index];
    var isHot = index < 3;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.w),
      child: Row(
        children: [
          Text(
            "${index + 1}",
            style: TextStyle(
                fontSize: 15.w,
                color: isHot ? COLOR.color_F43670 : COLOR.color_8e8e93,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic),
          ),
          10.horizontalSpace,
          Expanded(
            child: Text(
              item.title ?? "",
              style: TextStyle(fontSize: 12.sp, color: COLOR.black),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          20.horizontalSpace,
          if (isHot)
            Image.asset(
              AppImagePath.search_ic_fire,
              width: 15.w,
            ),
          3.horizontalSpace,
          Text("${Utils.numFmt(item.watchNum ?? 0)}播放",
              style: TextStyle(
                  fontSize: 12.sp,
                  color: isHot ? COLOR.color_FF4a78 : COLOR.color_8e8e93)),
        ],
      ),
    ).onOpaqueTap(() => controller.toVideo(item.videoId ?? 0));
  }

  Widget buildSearchHistoryItem(String item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
                height: 27.w,
                decoration: BoxDecoration(
                    color: COLOR.color_f3f5f8,
                    borderRadius: BorderRadius.circular(5.w)),
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Center(
                  child: TextView(
                    text: item,
                    color: COLOR.color_8e8e93,
                    fontSize: 12.w,
                  ),
                )).onOpaqueTap(() {
              controller.startToSearch(item, 1);
            }),
            Positioned(
              top: -5.w,
              right: -5.w,
              child: ImageView(
                src: AppImagePath.search_ic_delete,
                width: 12.w,
              ).onTap(() => controller.deleteHistoryKey(item)),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../components/keep_alive_wrapper.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../comic_shelf_child/comic_shelf_child_view.dart';
import '../novel_shelf_child/novel_shelf_child_view.dart';
import 'comic_shelf_controller.dart';

class BookShelfPage extends GetView<BookShelfController> {
  const BookShelfPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _buildAppBar(),
        body: Column(
          children: [
            _buildTab(),
            10.verticalSpace,
            Expanded(
              child: Obx(() {
                return TabBarView(
                  controller: controller.tabController,
                  children: [
                    ComicShelfChildPage(
                      isEditMode: controller.editMode.value,
                    ).keepAlive,
                    NovelShelfChildPage(isEditMode: controller.editMode.value)
                        .keepAlive,
                  ],
                );
              }),
            ),
          ],
        ));
  }

  _buildTab() {
    return TabBar(
      controller: controller.tabController,
      tabs: controller.tabs.mapIndexed((index, item) {
        return Obx(() {
          return Tab(
              child:
                  _buildClassifyItem(index == controller.tabIndex.value, item));
        });
      }).toList(),
      onTap: (index) => controller.tabIndex.value = index,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      dividerHeight: 0,
      padding: EdgeInsets.zero,
      indicatorPadding: EdgeInsets.zero,
      labelPadding: EdgeInsets.only(right: 5.w),
      indicator: EasyFixedIndicator(width: 0.w, height: 0.w),
    ).marginSymmetric(horizontal: 10.w);
  }

  _buildClassifyItem(bool isSelected, BookShelf item) {
    return ImageView(
      src: isSelected ? item.selectImg : item.normalImg,
      height: 20.w,
      width: 73.w,
    );
  }

  _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(kToolbarHeight),
      child: Obx(() {
        return AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.black,
            ),
            onPressed: () => Get.back(),
          ),
          title: const Text('我的书架'),
          titleTextStyle: TextStyle(
            fontSize: 18.w,
            color: COLOR.black,
            fontWeight: FontWeight.w500,
          ),
          actions: _buildAction(),
          iconTheme: const IconThemeData(color: COLOR.black),
        );
      }),
    );
  }

  _buildAction() {
    return [
      if (controller.editMode.value)
        TextView(
          text: '移除',
          fontSize: 15.w,
          color: COLOR.color_FF4a78,
        ).onOpaqueTap(() => controller.exitEditMode(false)),
      if (controller.editMode.value)
        15.horizontalSpace,
      if (controller.editMode.value)
        TextView(
          text: '取消',
          fontSize: 15.w,
          color: COLOR.black,
        ).onOpaqueTap(() => controller.exitEditMode(true)),

      if (!controller.editMode.value)
        TextView(
          text: '编辑',
          fontSize: 15.w,
          color: COLOR.black,
        ).onOpaqueTap(controller.enterEditMode),
      10.horizontalSpace,
    ];
  }
}

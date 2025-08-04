import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/assets/styles.dart';
import 'package:years_old_16/components/base_page/base_loading_widget.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/list/community_list_page.dart';
import 'package:years_old_16/views/community/topic/topic_detail_page_controller.dart';

class TopicDetailPage extends GetView<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
    leading: IconButton(
      icon: const Icon(
        Icons.arrow_back_ios,
        color: COLOR.black,
      ),
      onPressed: () => Get.back(),
    ),
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.black),
        backgroundColor: COLOR.transparent,
        title: Obx(() {
          return Text(
            controller.communityTopic.value.name ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.black,
              fontSize: 18.w,
            ),
          );
        }),
        centerTitle: true,
        actions: [
          Image.asset(
            AppImagePath.community_release02,
            width: 69.w,
            height: 23.w,
          ).marginOnly(left: 10.w, right: 10.w).onOpaqueTap(() {
            Get.toNamed(Routes.communityRelease);
          }),
        ],
      );

  _buildHead() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Row(
                  children: <Widget>[
                    ImageView(
                      src: controller.communityTopic.value.logo ?? '',
                      width: 65.w,
                      height: 65.w,
                      borderRadius: Styles.borderRadius.s,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            controller.communityTopic.value.name ?? '',
                            style: TextStyle(
                              color: COLOR.black,
                              fontSize: 15.w,
                            ),
                            maxLines: 1,
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                '${Utils.numFmtCh(controller.communityTopic.value.postNum ?? 0)}个帖子',
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 12.w,
                                ),
                              ),
                              Text(
                                '${Utils.numFmtCh(controller.communityTopic.value.watchNum ?? 0)}浏览',
                                style: TextStyle(
                                  color: COLOR.color_8e8e93,
                                  fontSize: 12.w,
                                ),
                              ).marginOnly(left: 10.w),
                            ],
                          ).marginOnly(top: 5.w),
                        ],
                      ).marginOnly(left: 10.w),
                    ),
                  ],
                ),
              ),
              Image.asset(
                controller.communityTopic.value.subscribe == true
                    ? AppImagePath.community_join_in
                    : AppImagePath.community_join_in_no,
                width: 50,
                height: 23.w,
              ).onOpaqueTap(() {
                controller.subscribe(controller.communityTopic.value.id ?? '',
                    controller.communityTopic.value.subscribe ?? false);
              }),
            ],
          ).marginOnly(left: 10.w, right: 10.w),
          Divider(
            color: COLOR.color_f3f5f8,
            thickness: 1.5.w,
            height: 0.w,
          ).marginOnly(top: 10.w),
        ],
      ).sliver;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                _buildHead(),
              ];
            },
            body: Obx(() {
              return controller.communityTopic.value.name != ''
                  ? CommunityListPage(
                      dataType: 5,
                      loadType: 2,
                      topic: controller.communityTopic.value.name,
                    ).marginOnly(top: 10.w)
                  : const SizedBox.shrink();
            }),
          ),
          Obx(() {
            return controller.communityTopic.value.name == ''
                ? Container(
                    color: COLOR.themColor,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}

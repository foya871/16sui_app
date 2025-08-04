import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/base_page/base_loading_widget.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/community/blogger/blogger_detail_page_controller.dart';
import 'package:years_old_16/views/community/list/community_person_list_page.dart';

class BloggerDetailPage extends GetView<BloggerDetailPageController> {
  const BloggerDetailPage({super.key});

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
      );

  _buildHead() {
    return Obx(() {
      var tags = <String>[];
      if (controller.userInfo.value.tags != null && controller.userInfo.value.tags!.isNotEmpty) {
        tags = controller.userInfo.value.tags!;
      }
      return Column(
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              CircleImage.network(
                controller.userInfo.value.logo,
                size: 80.w,
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: -7,
                child: Center(
                  child: Container(
                    width: 35.w,
                    height: 15.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_ffeffb,
                      borderRadius: BorderRadius.circular(12.w),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Image.asset(
                            controller.userInfo.value.gender == 1
                                ? AppImagePath.community_male
                                : AppImagePath.community_female,
                            width: 8.w,
                            height: 8.w,
                          ),
                          Text(
                            '${controller.userInfo.value.ageInt}',
                            style: TextStyle(
                              color: COLOR.color_fc61d9,
                              fontSize: 10.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ).marginOnly(left: 5.w),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            controller.userInfo.value.nickName ?? '',
            style: TextStyle(
              fontSize: 20.w,
              color: COLOR.black,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ).marginOnly(top: 10.w),
          if (tags.isNotEmpty)
            Wrap(
              spacing: 10.w,
              children: tags.asMap().entries.map((e) {
                return Text(
                  '#${e.value}',
                  style: TextStyle(
                    fontSize: 15.w,
                    color: COLOR.color_7B808E,
                  ),
                );
              }).toList(),
            ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                controller.userInfo.value.attentionHe == true
                    ? AppImagePath.community_attention
                    : AppImagePath.community_attention_no,
                width: 50.w,
                height: 23.w,
              ).onOpaqueTap(() {
                controller.bloggerAttention(
                    controller.userInfo.value.userId ?? 0,
                    controller.userInfo.value.attentionHe ?? false);
              }),
              Image.asset(
                AppImagePath.community_chat02,
                width: 50.w,
                height: 23.w,
              ).marginOnly(left: 15.w).onOpaqueTap(() {
                Get.toMessageDetail(
                    conversationId: controller.userInfo.value.userId ?? 0);
              }),
            ],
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
              return controller.userInfo.value.userId != 0
                  ? CommunityPersonListPage(
                      userId: controller.userInfo.value.userId ?? 0,
                    ).marginOnly(top: 15.w)
                  : const SizedBox.shrink();
            }),
          ),
          Obx(() {
            return controller.userInfo.value.userId == 0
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

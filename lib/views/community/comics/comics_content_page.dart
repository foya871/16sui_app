import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comment/comment_list.dart';

import 'comics_content_page_controller.dart';

class ComicsContentPage extends GetView<ComicsContentPageController> {
  const ComicsContentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.chapter.value.chapterTitle ?? "漫画内容")),
        actions: [
          IconButton(
            icon: ImageView(
              src: AppImagePath.community_comics_share_black,
              width: 24.w,
              height: 24.w,
            ),
            onPressed: () => Get.toShare(),
          ),
        ],
      ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: Obx(() => ListView.builder(
                controller: controller.scrollController,
                itemCount: controller.imgList.length,
                itemBuilder: (_, index) {
                  return ImageView(
                    src: controller.imgList[index],
                    width: double.infinity,
                  );
                },
              )),
        ),
        _buildBottomView(),
      ],
    );
  }

  _buildBottomView() {
    return Container(
      height: 50.w,
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: AppBgView(
              height: 34.w,
              radius: 17.w,
              backgroundColor: COLOR.color_f5f7f8,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              onTap: () {
                Get.bottomSheet(
                  showCatalogView(),
                );
              },
              child: Row(
                children: [
                  Icon(
                    Icons.arrow_left_outlined,
                    size: 20.w,
                    color: COLOR.color_666666,
                  ),
                  Expanded(
                    child: TextView(
                      text: '目录',
                      color: COLOR.black,
                      fontSize: 12.w,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Icon(
                    Icons.arrow_right_outlined,
                    size: 20.w,
                    color: COLOR.color_666666,
                  ),
                ],
              ),
            ),
          ),
          12.horizontalSpace,
          Expanded(
            flex: 1,
            child: Obx(() => AppBgView(
                  height: 34.w,
                  radius: 17.w,
                  backgroundColor: COLOR.color_f5f7f8,
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  onTap: () {
                    controller.collectOrCancel(
                        controller.comics.value.isLike == true);
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ImageView(
                        src: controller.comics.value.isLike == true
                            ? AppImagePath.community_collect
                            : AppImagePath.community_collect_no,
                        width: 16.w,
                        height: 16.w,
                      ),
                      5.horizontalSpace,
                      TextView(
                        text: Utils.numFmt(
                            controller.comics.value.fakeLikes ?? 0),
                        fontSize: 12.w,
                        color: COLOR.color_8e8e93,
                      ),
                    ],
                  ),
                )),
          ),
          // 12.horizontalSpace,
          // Expanded(
          //   flex: 1,
          //   child: AppBgView(
          //     height: 34.w,
          //     radius: 17.w,
          //     backgroundColor: COLOR.color_f5f7f8,
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Row(
          //       mainAxisSize: MainAxisSize.min,
          //       children: [
          //         ImageView(
          //           src: AppImagePath.community_comment,
          //           width: 16.w,
          //           height: 16.w,
          //         ),
          //         5.horizontalSpace,
          //         Obx(() => TextView(
          //               text: Utils.numFmt(
          //                   controller.chapter.value.fakeWatchTimes ?? 0),
          //               fontSize: 12.w,
          //               color: COLOR.color_8e8e93,
          //             )),
          //       ],
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

  showCatalogView() {
    return Container(
      width: double.infinity,
      height: Get.height * 0.7,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.w),
          topRight: Radius.circular(12.w),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpace,
          TextView(
            text: "目录",
            fontSize: 18.w,
            color: COLOR.black,
          ),
          15.verticalSpace,
          Expanded(
            child: ListView.separated(
              itemCount: controller.chapters.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                final item = controller.chapters[index];
                return SizedBox(
                  height: 76.w,
                  child: Row(
                    children: [
                      ImageView(
                        src: item.coverImg ?? '',
                        width: 136.w,
                        height: 76.w,
                        borderRadius: BorderRadius.circular(5.w),
                      ),
                      10.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TextView(
                              text: "${item.chapterTitle}",
                              fontSize: 15.w,
                              color: COLOR.black,
                            ),
                            const Spacer(),
                            TextView(
                              text: Utils.dateFmtWith(item.createdAt ?? ""),
                              fontSize: 11.w,
                              color: COLOR.color_666666,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.chapter.value = item;
                  controller.getChapterDetail(item.chapterId ?? 0);
                  controller.scrollController.jumpTo(0);
                  Get.back();
                });
              },
              separatorBuilder: (context, index) => 10.verticalSpace,
            ),
          ),
          30.verticalSpace,
        ],
      ),
    );
  }

// showCommentView(){
//   return CommentList(dynamicId: dynamicId)
// }
}

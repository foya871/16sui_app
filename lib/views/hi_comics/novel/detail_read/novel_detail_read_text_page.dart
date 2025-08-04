import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/comment/comment_view.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/common/novel_detail_read_chapters_view.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/common/novel_detail_read_hot_comment_view.dart';

import '../../../../utils/utils.dart';
import 'comment/comment_enum.dart';
import 'common/novel_detail_read_favorite_view.dart';
import 'common/novel_detail_read_head_view.dart';
import 'common/novel_detail_read_recommend_view.dart';
import 'common/novel_detail_read_tag_view.dart';
import 'novel_detail_read_text_page_controller.dart';

class NovelDetailReadTextPage extends StatefulWidget {
  const NovelDetailReadTextPage({super.key});

  @override
  State<NovelDetailReadTextPage> createState() =>
      _NovelDetailReadTextPageState();
}

class _NovelDetailReadTextPageState extends State<NovelDetailReadTextPage> {
  final controller = Get.find<NovelDetailReadTextPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                controller.toggleBarsVisibility();
              });
            },
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: _buildBodyView(),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: controller.animationController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, controller.appBarAnimation.value),
                  child: _buildAppBarView(),
                );
              },
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: controller.animationController,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(0, controller.bottomBarAnimation.value),
                  child: _buildTextBottomBarView(),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Obx(() => !controller.isFavorite.value &&
              controller.isShowFloatingFavorite.value &&
              controller.isBarsVisible.value
          ? NovelDetailReadFavoriteView(
              fictionId: controller.fictionId,
              isFavorite: controller.isFavorite.value,
              onFavoriteChanged: (isFavorite) {
                controller.isFavorite.value = isFavorite;
                controller.novelDetail.update((model) {
                  model?.isLike = isFavorite;
                });
              })
          : const SizedBox.shrink()),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  _buildAppBarView() {
    return Obx(() => AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios,
              color: COLOR.white,
            ),
            onPressed: () => Get.back(),
          ),
          backgroundColor: controller.isChangeAppBarColor.value
              ? COLOR.white
              : COLOR.transparent,
          automaticallyImplyLeading: true,
          iconTheme: IconThemeData(
              color: controller.isChangeAppBarColor.value
                  ? COLOR.black.withValues(alpha: 0.8)
                  : COLOR.white),
          title: controller.isChangeAppBarColor.value
              ? TextView(
                  text: controller
                          .chaptersDetails[controller.currentChapterIndex.value]
                          .chapterTitle ??
                      "")
              : const SizedBox.shrink(),
          actions: [
            Badge(
              backgroundColor: COLOR.transparent,
              label: ImageView(
                src: AppImagePath.comics_novel_make_money,
                width: 24.w,
                height: 14.w,
                fit: BoxFit.fill,
              ),
              child: ImageView(
                src: controller.isChangeAppBarColor.value
                    ? AppImagePath.comics_black_share
                    : AppImagePath.home_ic_white_share,
                width: 22.w,
                height: 22.w,
              ),
            ).onOpaqueTap(Get.toShare),
            30.horizontalSpace,
          ],
        ));
  }

  Widget _buildBodyView() {
    return CustomScrollView(
      controller: controller.scrollController,
      slivers: [
        Obx(() => NovelDetailReadHeadView(
              model: controller.novelDetail.value,
              type: 1,
              novelCallback: (isFavorite, isShelf) =>
                  controller.isFavorite.value = isFavorite,
            ).sliver),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            //标签
            Obx(() => NovelDetailReadTagView(tags: controller.tags.value)),
            10.verticalSpace,
            //小说简介
            _buildIntroductionView(),
            10.verticalSpace,
            //用户信息和热评
            NovelDetailReadHotCommentView(fictionId: controller.fictionId),
            15.verticalSpace,
            //小说章节内容
            _buildChapterAndContentView(),
            _buildBuyButtonView(),
            ...[
              Obx(() => controller.chapters.isEmpty ||
                      (controller.chapters.isNotEmpty &&
                          controller.chaptersDetails.isNotEmpty &&
                          controller.chaptersDetails.last.chapterId ==
                              controller.chapters.last.chapterId)
                  ? Center(
                      child: ImageView(
                      src: AppImagePath.comics_novel_end,
                      height: 150.w,
                    ))
                  : const SizedBox.shrink()),
              20.verticalSpace,
            ],
            //人气推荐
            NovelDetailReadRecommend(fictionId: controller.fictionId),
            100.verticalSpace,
          ],
        ).marginHorizontal(12.w).sliver,
      ],
    );
  }

  ///小说简介
  Widget _buildIntroductionView() {
    return Obx(() {
      String tags = controller.tags.map((tag) => "#${tag.title}").join(" ");
      return RichTextView(
        text: "$tags ${controller.novelDetail.value.info ?? ""}",
        specifyTexts: controller.tags.map((tag) => "#${tag.title}").toList(),
        style: TextStyle(color: COLOR.black, fontSize: 13.w),
        highlightStyle:
            TextStyle(color: COLOR.themeSelectedColor, fontSize: 13.w),
        onTap: (value) {
          final tag =
              controller.tags.firstWhere((tag) => "#${tag.title}" == value);
          Get.toNovelTagMore(tagId: tag.tagId ?? 0, title: tag.title ?? "");
        },
      );
    });
  }

  ///小说章节内容 会员专享
  _buildChapterAndContentView() {
    return Obx(() {
      // 找到第一个不可观看的章节索引
      int firstLockedIndex =
          controller.novelContents.indexWhere((content) => !content.$3);
      // 如果没有不可观看的章节，显示所有章节；否则只显示到第一个不可观看的章节
      int displayCount = firstLockedIndex == -1
          ? controller.novelContents.length
          : min(firstLockedIndex + 1, controller.novelContents.length);

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: displayCount,
        itemBuilder: (context, index) {
          final item = controller.novelContents[index];
          final key = controller.chapterKeys[index];
          return _buildNovelContentItemView(item, key, index);
        },
        separatorBuilder: (context, index) => 15.verticalSpace,
      );
    });
  }

  Widget _buildNovelContentItemView((String, List<String>, bool, int, int) item,
      GlobalKey chapterKey, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          key: chapterKey,
          children: [
            Expanded(
                child: TextView(
              text: item.$1,
              fontSize: 15.w,
              color: COLOR.black,
              fontWeight: FontWeight.w500,
            )),
            10.horizontalSpace,
            (item.$4 == 2)
                ? Row(
                    children: [
                      ImageView(
                          src: AppImagePath.app_default_pay_gold_coin,
                          width: 15.w,
                          height: 15.w),
                      5.horizontalSpace,
                      TextView(
                          text: "${item.$5}",
                          fontSize: 15.w,
                          color: COLOR.color_FF5701),
                    ],
                  )
                : ImageView(
                    src: item.$4 == 0
                        ? AppImagePath.comics_free
                        : AppImagePath.comics_vip_exclusive,
                    width: 45.w,
                    height: 15.w,
                  ),
          ],
        ),
        5.verticalSpace,
        if (item.$2.isNotEmpty)
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: item.$2.length,
            itemBuilder: (context, textIndex) {
              return TextView(
                text: item.$2[textIndex],
                fontSize: 17.w,
                color: COLOR.color_333333,
                maxLines: item.$3 ? null : 5,
                overflow: item.$3 ? null : TextOverflow.ellipsis,
                wordSpacing: 1.5,
                height: 1.6,
              );
            },
          ),
        15.verticalSpace,
      ],
    );
  }

  Widget _buildBuyButtonView() {
    return Obx(() => controller.chapters.isEmpty ||
            controller.chaptersDetails.isEmpty ||
            controller.novelContents.isEmpty ||
            controller.novelContents.last.$3 == true ||
            controller.novelContents.last.$4 == 0
        ? const SizedBox.shrink()
        : Column(
            children: [
              if (controller.novelContents.last.$4 == 2)
                Row(
                  children: [
                    Expanded(
                      child: AppBgView(
                        height: 43.w,
                        imagePath: AppImagePath.comics_buy_btn_bg,
                        fit: BoxFit.fill,
                        text: Consts.vipMaxDiscountTips,
                        textColor: COLOR.color_FF5701,
                        textSize: 14.w,
                        onTap: () => Get.toVip(),
                      ),
                    ),
                    5.horizontalSpace,
                    Expanded(
                      child: AppBgView(
                        height: 43.w,
                        imagePath: AppImagePath.comics_buy_btn_bg,
                        fit: BoxFit.fill,
                        text: '${controller.novelContents.last.$5}金币 解锁立即阅读',
                        textColor: COLOR.color_FF5701,
                        textSize: 14.w,
                        onTap: () => controller.showCheck(2),
                      ),
                    )
                  ],
                ),
              13.verticalSpace,
              if (controller.novelContents.last.$4 != 0) ...[
                Badge(
                  offset: Offset(-92.w, -7.w),
                  label: controller.novelContents.last.$4 == 1
                      ? const SizedBox.shrink()
                      : ImageView(
                          src: AppImagePath.comics_novel_vip_bug_discount,
                          height: 14.w,
                        ),
                  backgroundColor: COLOR.transparent,
                  child: AppBgView(
                    width: double.infinity,
                    height: 43.w,
                    imagePath: AppImagePath.comics_buy_btn_bg_2,
                    fit: BoxFit.fill,
                    onTap: () => controller.buyAllNovel(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextView(
                          text: controller.novelContents.last.$4 == 1
                              ? "开通会员 一键解锁整本小说"
                              : '${controller.novelDetail.value.buyScore ?? 0}金币 一键解锁整本小说',
                          fontSize: 15.w,
                          color: COLOR.white,
                          fontWeight: FontWeight.w500,
                        ),
                        TextView(
                          text:
                              '${controller.novelDetail.value.end == true ? '完结 · 共' : '连载中 · 更新至'}'
                              '${controller.novelDetail.value.chapterNewNum ?? 0}章 · '
                              '${Utils.numFmt(controller.novelDetail.value.fakeWatchTimes ?? 0)}人气',
                          fontSize: 11.w,
                          color: COLOR.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ));
  }

  ///文字小说底部操作栏
  Widget _buildTextBottomBarView() {
    return SafeArea(
        bottom: kIsWeb,
        child: Container(
          color: COLOR.white,
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              10.verticalSpace,
              Row(
                children: [
                  AppBgView(
                    backgroundColor: COLOR.white,
                    onTap: (controller.goToPreviousChapter),
                    child: Row(
                      children: [
                        Icon(
                          Icons.arrow_left,
                          size: 24.w,
                          color: COLOR.color_cecece,
                        ),
                        TextView(
                          text: "上一章",
                          fontSize: 12.w,
                          color: COLOR.color_8e8e93,
                        ),
                      ],
                    ),
                  ),
                  10.horizontalSpace,
                  TextView(
                    text: "${controller.availableSpeeds.first.toString()}x",
                    fontSize: 12.w,
                    color: COLOR.color_8e8e93,
                  ),
                  Expanded(
                    child: Obx(() => Slider(
                          value: controller.autoReadSpeed.value,
                          min: controller.availableSpeeds.first,
                          max: controller.availableSpeeds.last,
                          divisions: controller.availableSpeeds.length - 1,
                          onChanged: (value) =>
                              controller.setAutoReadSpeed(value),
                          activeColor: COLOR.themeSelectedColor,
                          inactiveColor: COLOR.color_f3f5f8,
                          label: "${controller.autoReadSpeed.value}x",
                        )),
                  ),
                  TextView(
                    text: "${controller.availableSpeeds.last.toString()}x",
                    fontSize: 12.w,
                    color: COLOR.color_8e8e93,
                  ),
                  10.horizontalSpace,
                  AppBgView(
                    backgroundColor: COLOR.white,
                    onTap: (controller.goToNextChapter),
                    child: Row(
                      children: [
                        TextView(
                          text: "下一章",
                          fontSize: 12.w,
                          color: COLOR.color_8e8e93,
                        ),
                        Icon(
                          Icons.arrow_right,
                          size: 24.w,
                          color: COLOR.color_cecece,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              10.verticalSpace,
              Row(
                children: [
                  AppBgView(
                    width: 60.w,
                    height: 30.w,
                    radius: 15.w,
                    backgroundColor: COLOR.color_f3f5f8,
                    text: "目录",
                    textColor: COLOR.color_8e8e93,
                    textSize: 12.w,
                    onTap: () => showChapterBottomSheet(),
                  ),
                  10.horizontalSpace,
                  const Spacer(),
                  Obx(() => Badge.count(
                        count: controller.novelDetail.value.commentNum ?? 0,
                        offset: Offset(5.w, -10.w),
                        backgroundColor: COLOR.color_FF5C5C,
                        child: ImageView(
                          src: AppImagePath.comics_novel_comment,
                          width: 16.w,
                          height: 16.w,
                        ),
                      ).onOpaqueTap(() => showCommentBottomSheet())),
                  10.horizontalSpace,
                  AppBgView(
                    backgroundColor: COLOR.white,
                    height: 25.w,
                    width: 25.w,
                    onTap: (controller.toggleAutoReading),
                    child: Obx(() => ImageView(
                          src: controller.isAutoReading.value
                              ? AppImagePath.comics_auto_read_stop
                              : AppImagePath.comics_auto_reading,
                          width: 16.w,
                          height: 16.w,
                        )),
                  ),
                ],
              ),
              15.verticalSpace,
            ],
          ),
        ));
  }

  ///目录弹窗
  showChapterBottomSheet() {
    Get.bottomSheet(
        isScrollControlled: true,
        backgroundColor: COLOR.white,
        NovelDetailReadChaptersView(
          model: controller.novelDetail.value,
          chapters: controller.chapters,
          currentChapterIndex: controller.currentChapterIndex.value,
          onChapterSelected: (index, chapterId) {
            controller.jumpToChapter(index);
          },
        ));
  }

  showCommentBottomSheet() {
    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: COLOR.white,
      CommentView(
        id: controller.novelDetail.value.fictionId ?? 0,
        commentType: CommentType.novel,
        commentsCount: controller.novelDetail.value.commentNum ?? 0,
      ),
    );
  }
}

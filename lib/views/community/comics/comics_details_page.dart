import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/circle_image.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/comics_book.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/consts.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/utils/utils.dart';
import 'package:years_old_16/views/community/comics/comics_hi_cell.dart';
import 'package:years_old_16/views/community/comics/comment/comments_page.dart';
import 'package:years_old_16/views/community/comics/commic_menu.dart';
import 'package:years_old_16/views/hi_comics/read_hint_view.dart';

import '../../../components/comics_cell.dart';
import '../../../components/no_more/no_data.dart';
import 'comics_details_page_controller.dart';

class ComicsDetailsPage extends GetWidget<ComicsDetailsPageController> {
  ComicsDetailsPage({super.key});
  final chapterKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildNewContent(context),
    );
  }

  _buildNewContent(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          controller: controller.scrollController,
          slivers: [
            Obx(() => SliverAppBar(
              pinned: controller.isShowController.value,
              expandedHeight: 200.0,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: COLOR.white,
                ),
                onPressed: () => Get.back(),
              ),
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
                    src: AppImagePath.home_ic_white_share,
                    width: 22.w,
                    height: 22.w,
                  ),
                ).onTap(() {
                  Get.toShare();
                }),
                30.horizontalSpace,
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: _buildHeadView(),
              ),
              // flexibleSpace: _buildHeadView(),
            )),

            SliverToBoxAdapter(
              child: _buildTagListView(),
            ),

            _buildInfoView(),

            SliverToBoxAdapter(
              child: _buildComment(),
            ),
            SliverToBoxAdapter(
              child: Container(
                key: chapterKey,
              ),
            ),
            Obx(() => controller.imgList.length <= 0
                ? SizedBox.shrink().sliver
                : Container(
                        height: 32.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextView(
                              text: "第${controller.curIndex.value + 1}话",
                              fontSize: 14.sp,
                              color: COLOR.black,
                            ),
                            Expanded(child: Container()),
                            TextView(
                              text: "${controller.imgList.length}话",
                              fontSize: 14.sp,
                              color: COLOR.black,
                            ),
                            5.horizontalSpace,
                            _buildItem(controller.chapter.value),
                          ],
                        )
                            .onTap(() => controller.changeShowController())
                            .marginHorizontal(10.w))
                    .sliver),
            // // 漫画内容
            Obx(() => controller.imgList.length > 0
                ? SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, index) {
                        return ImageView(
                          src: controller.imgList[index],
                          width: double.infinity,
                        ).onTap(() {
                          controller.changeShowController();
                        });
                      },
                      childCount: controller.imgList.length,
                    ),
                  )
                : SizedBox.shrink().sliver),

            Obx(() => SliverToBoxAdapter(
                  child:controller.comics.value != null  && controller.comics.value.watchCondition == 2
                      ? _buildUnlockButton1()
                      : SizedBox.shrink(),
                )),
            Obx(() => SliverToBoxAdapter(
                  child:controller.comics.value != null  && controller.comics.value.watchCondition == 2
                      ? _buildUnlockButton(context)
                      : SizedBox.shrink(),
                )),
            Obx(() => SliverToBoxAdapter(
                  child:controller.comics.value != null && controller.comics.value.watchCondition == 1 &&
                          !controller.userService.isVIP
                      ? _buildUnlockButton2(context)
                      : SizedBox.shrink(),
                )),

            SliverToBoxAdapter(
              // 同类漫画
              child: _buildCommonTitle(),
            ),
            SliverToBoxAdapter(
              child: _buildRecommendView(),
            )
          ],
        ),

        // 控制器区域
        Obx(() => controller.isShowController.value
            ? Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height:110.0,
                child:Container(
                    color: Colors.white, // 可以根据需要更改颜色
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 36.w,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              ImageView(
                                src: AppImagePath.community_icon_left,
                                width: 10.w,
                                height: 10.w,
                              ).onTap(() {
                                controller.scrollToTop();
                                controller.lastChapter();
                              }).paddingRight(5.w),
                              TextView(
                                text: '上一话',
                                color: COLOR.color_8e8e93,
                                fontSize: 12.sp,
                              ).onTap(() {
                                controller.scrollToTop();
                                controller.lastChapter();
                              }),
                              10.horizontalSpace,
                              TextView(
                                text:
                                "${controller.availableSpeeds.first.toString()}x",
                                color: COLOR.color_8e8e93,
                                fontSize: 12.sp,
                              ),
                              Expanded(
                                child: Obx(() => Slider(
                                  value: controller.autoReadSpeed.value,
                                  min: controller.availableSpeeds.first,
                                  max: controller.availableSpeeds.last,
                                  divisions:
                                  controller.availableSpeeds.length - 1,
                                  onChanged: (value) =>
                                      controller.setAutoReadSpeed(value),
                                  activeColor: COLOR.themeSelectedColor,
                                  inactiveColor: COLOR.color_f3f5f8,
                                  label:
                                  "${controller.autoReadSpeed.value}x",
                                )),
                              ),
                              5.horizontalSpace,
                              TextView(
                                text:
                                "${controller.availableSpeeds.last.toString()}x",
                                color: COLOR.color_8e8e93,
                                fontSize: 12.sp,
                              ),
                              10.horizontalSpace,
                              TextView(
                                text: '下一话',
                                color: COLOR.color_8e8e93,
                                fontSize: 12.sp,
                              ).onTap(() {
                                controller.scrollToTop();
                                controller.nextChapter();
                              }).paddingRight(5.w),
                              ImageView(
                                src: AppImagePath.community_icon_right,
                                width: 10.w,
                                height: 10.w,
                              ).onTap(() {
                                controller.scrollToTop();
                                controller.nextChapter();
                              }),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              AppBgView(
                                width: 60.w,
                                height: 33.w,
                                radius: 16.w,
                                backgroundColor: COLOR.color_f3f5f8,
                                child: Text(
                                  "目录",
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      color: COLOR.color_8e8e93),
                                ).onTap(() {
                                  Get.bottomSheet(
                                    ComicMenuPage(
                                        comicsBook: controller.comics.value,
                                        onChapterSelected: (index, chapter) {
                                          Get.back();
                                          controller.fetchChapterDetail(index);
                                        },
                                        onLikeTapped: (index, chapter) {}),
                                  );
                                }),
                              ),
                              Spacer(),
                              // 评论
                              Badge.count(
                                count: controller.comics.value.commentNum ?? 0,
                                offset: Offset(5.w, -10.w),
                                backgroundColor: COLOR.color_FF5C5C,
                                child: ImageView(
                                  src: AppImagePath.comics_novel_comment,
                                  width: 16.w,
                                  height: 16.w,
                                ),
                              ).onTap(() {
                                showModalBottomSheet(
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(16.0)),
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (BuildContext context) {
                                      return Container(
                                        height: 600.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(16),
                                            topRight: Radius.circular(16),
                                          ),
                                        ),
                                        child: CommentsPage(
                                            dynamicId: controller
                                                .comics.value.comicsId ??
                                                0),
                                        // child: CommentsPage(dynamicId:17270),
                                      );
                                    });
                              }),
                              20.horizontalSpace,
                              Obx(() => ImageView(
                                src: controller.isAutoReading.value
                                    ? AppImagePath.comics_auto_read_stop
                                    : AppImagePath.comics_auto_reading,
                                width: 16.w,
                                height: 16.w,
                              ).onOpaqueTap(
                                      () => controller.toggleAutoReading())),
                            ],
                          ),
                        ),
                        30.verticalSpace,
                      ],
                    ).marginHorizontal(15.w)),
                // child: SafeArea(
                //   left: true,
                //   top: true,
                //   child:
              )
            : SizedBox.shrink()),

        // 5s 显示
        // Obx(() => controller.isShowTip.value
        //     ? Positioned(
        //         bottom: 0,
        //         left: 0,
        //         right: 0,
        //         height: 278.0,
        //         child: Container(
        //           child:ReadHintView().onTap(() => controller.cancleComicsFirstOpen()),
        //         ))
        //     : SizedBox.shrink()),

        Obx(() => Visibility(
              visible: controller.isShowFloatFavorite.value && controller.isShowController.value,
              child: Positioned(
                bottom: 120,
                right: 10,
                child: Image.asset(
                  AppImagePath.community_icon_favorite_float,
                  width: 40,
                  height: 40,
                ).onTap(() {
                  controller.isShowFloatFavorite.value = false;
                  controller.collectOrCancel(false);
                }),
              ),
            ))
      ],
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBar(
                leading: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: COLOR.white,
                  ),
                  onPressed: () => Get.back(),
                ),
                actions: [
                  IconButton(
                    icon: ImageView(
                      src: AppImagePath.community_comics_share_white,
                      width: 24.w,
                      height: 24.w,
                    ),
                    onPressed: () => Get.toShare(),
                  ),
                ],
                flexibleSpace: _buildHeadView(),
              ),
              15.verticalSpace,
              _buildTagListView(),
              10.verticalSpace,
              _buildComment(),
              _buildInfoView(),
              10.verticalSpace,
              _buildCatalogView(),
              TextView(
                text: "站长推荐",
                fontSize: 15.w,
                color: COLOR.black,
                fontWeight: FontWeight.w500,
              ).marginHorizontal(15.w),
              10.verticalSpace,
              _buildRecommendView(),
            ],
          ),
        )),
        Container(
          height: 50.w,
          color: COLOR.white,
          child: Row(
            children: [
              Expanded(
                  child: Obx(
                () => (controller.chapters.isNotEmpty &&
                        controller.chapters.first.chapterTitle != null &&
                        controller.chapters.first.chapterTitle!.isNotEmpty)
                    ? TextView(
                        text: controller.chapters.first.chapterTitle ?? "",
                        fontSize: 12.w,
                        color: COLOR.black,
                      ).paddingLeft(15.w)
                    : const SizedBox.shrink(),
              )),
              AppBgView(
                width: 120.w,
                backgroundColor: COLOR.themeSelectedColor,
                onTap: () =>
                    controller.goToComicsContent(controller.chapters.first),
                child: TextView(
                  text: "开始阅读",
                  fontSize: 15.w,
                  color: COLOR.white,
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  _buildHeadView() {
    return SizedBox(
      height: 180.w + kToolbarHeight,

      child: Stack(
        children: [
          Obx(() => ImageView(
                src: controller.comics.value.backImg ?? "",
                width: double.infinity,
                height: 180.w + kToolbarHeight,
                fit: BoxFit.cover,
              )),
          AppBgView(
            height: 180.w + kToolbarHeight,
            imagePath: AppImagePath.comics_novel_detail_head_bg,
          ),
          Positioned(
              left: 15.w,
              right: 15.w,
              bottom: 10.w,
              child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                        text:
                            (controller.comics.value.comicsTitle ?? "").trim(),
                        fontSize: 18.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.w600,
                      ),
                      Row(
                        children: [
                          TextView(
                            text: controller.comics.value.isEnd == true
                                ? "完结"
                                : "连载中",
                            fontSize: 15.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w600,
                          ),
                          3.horizontalSpace,
                          TextView(
                            text: "·",
                            fontSize: 15.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w600,
                          ),
                          3.horizontalSpace,
                          TextView(
                            text: controller.comics.value.isEnd == true
                                ? "共${controller.comics.value.chapterNewNum}话"
                                : "更新至${controller.comics.value.chapterNewNum}话",
                            fontSize: 15.w,
                            color: COLOR.white,
                          ),
                          3.horizontalSpace,
                          TextView(
                            text: "·",
                            fontSize: 15.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w600,
                          ),
                          3.horizontalSpace,
                          TextView(
                            text: Utils.numFmt(
                                controller.comics.value.fakeWatchTimes ?? 0),
                            fontSize: 15.w,
                            color: COLOR.white,
                            fontWeight: FontWeight.w600,
                          ),
                          const Spacer(),
                          AppBgView(
                                  width: 70.w,
                                  height: 30.w,
                                  radius: 15.w,
                                  border:
                                      Border.all(color: COLOR.white, width: 1),
                                  backgroundColor: Color.fromARGB(0, 0, 0, 0),
                                  text: controller.comics.value.isShelf ?? false ? "移出书架" : '+书架',
                                  textColor: COLOR.white,
                                  textSize: 12.sp,
                                  onTap: () {
                                    controller.addShelf(
                                        controller.comics.value.isShelf ??
                                            false);
                                  },
                                ),
                          10.horizontalSpace,
                          controller.comics.value.isLike ?? false
                              ? SizedBox.shrink() : AppBgView(
                            width: 70.w,
                            height: 30.w,
                            radius: 15.w,
                            backgroundColor:
                                controller.comics.value.isLike == true
                                    ? COLOR.color_999999.withValues(alpha: 0.8)
                                    : COLOR.themeSelectedColor,
                            text: controller.comics.value.isLike == true
                                ? '已收藏'
                                : '收藏',
                            textColor: controller.comics.value.isLike == true
                                ? COLOR.white
                                : COLOR.white,
                            textSize: 12.sp,
                            onTap: () {
                              controller.collectOrCancel(
                                  controller.comics.value.isLike == true);
                            },
                          ),
                        ],
                      )
                    ],
                  ))),
        ],
      ),
    );
  }

  _buildTagListView() {
    return Obx(() => controller.comics.value.tagList != null &&
            controller.comics.value.tagList!.isNotEmpty
        ? Row(
            spacing: 10.w,
            children: controller.comics.value.tagList!
                .map((e) => Container(
                        width: 85.w,
                        height: 23.w,
                        decoration: BoxDecoration(
                            border: Border.all(color: COLOR.color_f3f5f8),
                            borderRadius: BorderRadius.circular(12.w)),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 12.w,
                              height: 12.w,
                              decoration: BoxDecoration(
                                  color: COLOR.color_8e8e93,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(6.w),
                                      topRight: Radius.circular(6.w),
                                      bottomLeft: Radius.circular(6.w),
                                      bottomRight: Radius.circular(2.w))),
                              alignment: Alignment.center,
                              child: TextView(
                                text: "#",
                                color: Colors.white,
                                fontSize: 9.w,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            5.horizontalSpace,
                            TextView(
                              text: e.title ?? "",
                              color: COLOR.color_8e8e93,
                              textAlign: TextAlign.start,
                              fontSize: 12.w,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        )).onTap(() {
                      Get.toComicTagMore(
                          tagId: e.tagId ?? 0, title: e.title ?? "");
                    }))
                .toList(),
          ).marginHorizontal(15.w).marginBottom(10.w)
        : const SizedBox.shrink());
  }

  _buildInfoView() {
    return Obx(() => controller.comics.value.info == null || controller.comics.value.info!.isEmpty
        ? SizedBox.shrink().sliver
        : TextView(
            text: controller.comics.value.info ?? "zdfdsfdsafasdfadsfdsafsfdsaf",
            fontSize: 13.w,
            color: COLOR.black,
            textAlign: TextAlign.start,
          ).marginHorizontal(15.w).marginBottom(10.w).sliver);
  }

  ///目录
  _buildCatalogView() {
    return SizedBox(
      height: 130.w,
      child: Obx(() => controller.chapters.isNotEmpty
          ? ListView.separated(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              separatorBuilder: (context, index) => 10.horizontalSpace,
              itemCount: controller.chapters.length,
              itemBuilder: (context, index) {
                final item = controller.chapters[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                      src: item.coverImg ?? "",
                      width: 136.w,
                      height: 76.w,
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    5.verticalSpace,
                    SizedBox(
                      width: 136.w,
                      child: TextView(
                        text: item.chapterTitle ?? "",
                        fontSize: 12.w,
                        color: COLOR.color_666666,
                        textAlign: TextAlign.start,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ).onOpaqueTap(() {
                  if ((item.chapterId ?? 0) > 0) {
                    controller.goToComicsContent(item);
                  }
                });
              },
            ).marginHorizontal(15.w)
          : const SizedBox.shrink()),
    );
  }

  ///推荐
  _buildRecommendView() {
    return Obx(() => controller.recommends.isNotEmpty
        ? GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5.w,
              childAspectRatio: 0.51,
            ),
            itemCount: controller.recommends.length,
            itemBuilder: (context, index) => ComicsHiCell(
              model: controller.recommends[index],
              isPrevent: false,
              onComicsClick: (comics) {
                controller.scrollToTop();
                controller.goToComicsDetails(comics);
              },
            ),
          )
        : const NoData());
  }

  _buildComment() {
    return Obx(() => controller.featureComments.value.isEmpty
        ? SizedBox.shrink()
        : AppBgView(
            height: 65.w,
            radius: 10.w,
            backgroundColor: COLOR.color_f3f5f8,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleImage.network(
                      controller.featureComment.value.logo ?? '',
                      size: 35.w,
                    ),
                    5.horizontalSpace,
                    TextView(
                      text: controller.featureComment.value.nickName ?? "",
                      fontSize: 13.w,
                      color: COLOR.color_8e8e93,
                      textAlign: TextAlign.start,
                    ),
                    Spacer(),
                    ImageView(
                      src: controller.featureComment.value.isLike ?? false
                          ? AppImagePath.home_ic_red_like
                          : AppImagePath.home_ic_grey_like,
                      width: 11.w,
                      height: 11.w,
                    ).onTap(() => controller.commentLike(
                        controller.featureComment.value.isLike ?? false)),
                    5.horizontalSpace,
                    // 数量
                    TextView(
                      text: "${controller.featureComment.value.fakeLikes ?? 0}",
                      fontSize: 13.w,
                      color: COLOR.color_8e8e93,
                      textAlign: TextAlign.start,
                      maxLines: 1,
                    ),
                    11.horizontalSpace,
                  ],
                ).marginHorizontal(10.w).marginTop(10.w),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    36.5.horizontalSpace,
                    ImageView(
                      src: AppImagePath.community_icon_comment_feature,
                      width: 38.w,
                      height: 15.w,
                    ),
                    5.horizontalSpace,
                    TextView(
                      text: "${controller.featureComment.value.content ?? ""}",
                      fontSize: 12.w,
                      color: COLOR.black,
                      textAlign: TextAlign.start,
                    ),
                  ],
                ).marginTop(5.w)
              ],
            ))).marginHorizontal(11.w);
  }

  _buildItem(ChapterList chapter) {
    if (chapter.payType == 1) {
      return ImageView(
        src: AppImagePath.community_icon_fellow,
        width: 58.w,
        height: 17.w,
      );
    } else if (chapter.payType == 2) {
      return SizedBox.shrink();
      /*return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(src: AppImagePath.community_gold_icon, width: 15.w, height: 15.w, ),
          5.horizontalSpace,
          TextView(
            text: "${chapter.price}",
            fontSize: 14.w,
            color: COLOR.color_feb71e,
          ),
        ],
      );*/
    }
    return ImageView(
      src: AppImagePath.app_default_icon_time_free,
      width: 58.w,
      height: 17.w,
    );
  }

  _buildUnlockButton(BuildContext context) {
    return Container(
      height: 50.w,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            child: Container(
              height: 43.w,
              width: MediaQuery.of(context).size.width - 30.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      AppImagePath.community_bg_pay_button), // 使用指定的背景图片
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(25.w),
              ),
              child: Column(
                children: [
                  TextView(
                    text: "${controller.comics.value.price}金币 一键解锁整本漫画",
                    fontSize: 15.sp,
                    color: COLOR.white,
                    fontWeight: FontWeight.bold,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextView(
                        text: controller.comics.value.isEnd == true
                            ? "完结"
                            : "连载中",
                        fontSize: 11.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.w600,
                      ),
                      3.horizontalSpace,
                      TextView(
                        text: "·",
                        fontSize: 11.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.w600,
                      ),
                      3.horizontalSpace,
                      TextView(
                        text: controller.comics.value.isEnd == true
                            ? "共${controller.comics.value.chapterNewNum}话"
                            : "更新至${controller.comics.value.chapterNewNum}话",
                        fontSize: 11.w,
                        color: COLOR.white,
                      ),
                      controller.comics.value.isEnd == true
                          ? SizedBox.shrink()
                          : 3.horizontalSpace,
                      controller.comics.value.isEnd == true
                          ? SizedBox.shrink()
                          : TextView(
                              text: "·",
                              fontSize: 11.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w600,
                            ),
                      controller.comics.value.isEnd == true
                          ? SizedBox.shrink()
                          : 3.horizontalSpace,
                      controller.comics.value.isEnd == true
                          ? SizedBox.shrink()
                          : TextView(
                              text: "新章节免费看",
                              fontSize: 11.w,
                              color: COLOR.white,
                              fontWeight: FontWeight.w600,
                            ),
                    ],
                  ),
                ],
              ),
            ).onTap(()=> controller.showBuyAll()),
          ),
          Positioned(
            top: 0,
            right: 0,
            height: 14.w,
            width: 102.w,
            child: Image.asset(
              AppImagePath.community_bg_pay_five, // 使用指定的5折角标图片
              width: 30.w, // 根据实际需要调整宽度
              height: 30.w, // 根据实际需要调整高度
            ),
          ),
        ],
      ),
    ).marginHorizontal(15.w).paddingVertical(10.w);
  }

  _buildUnlockButton1() {
    return Container(
      height: 50.w,
      child: Row(
        children: [
          Expanded(
            child: AppBgView(
                imagePath: AppImagePath.community_bg_pay_button1,
                borderRadius: BorderRadius.circular(25.w),
              text: Consts.vipMaxDiscountTips,
              textSize: 14.sp,
              textColor: COLOR.color_ff5701,
              fontWeight: FontWeight.bold,
              onTap: ()=> Get.toVip()
            ),
          ),
          SizedBox(width: 10.w), // 添加间距
          Expanded(
            child:AppBgView(
              imagePath: AppImagePath.community_bg_pay_button1,
              borderRadius: BorderRadius.circular(25.w),
              text: controller.chapters.value.isNotEmpty && (controller.chapters.length == 1 || controller.curChapterCanNotWatch()) ? "${controller.getCurChapterPrice()}金币 解锁本章":
    "${controller.getNextChapterPrice()}金币 解锁看下一话",
              textSize: 14.sp,
              textColor: COLOR.color_ff5701,
              fontWeight: FontWeight.bold,
              onTap: ()=> controller.payCheckOne(),
            ),
          ),
        ],
      ),
    ).marginHorizontal(15.w).marginTop(10.w);
  }

  _buildUnlockButton2(BuildContext context) {
    return  Container(
      height: 43.w,
      width: MediaQuery.of(context).size.width - 30.w,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
              AppImagePath.community_bg_pay_button), // 使用指定的背景图片
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(25.w),
      ),
      child: Column(
        children: [
          TextView(
            text: "会员一键解锁整本漫画",
            fontSize: 15.sp,
            color: COLOR.white,
            fontWeight: FontWeight.bold,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: controller.comics.value.isEnd?? false
                    ? "完结"
                    : "连载中",
                fontSize: 11.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
              3.horizontalSpace,
              TextView(
                text: "·",
                fontSize: 11.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
              3.horizontalSpace,
              TextView(
                text: controller.comics.value.isEnd?? false
                    ? "共${controller.comics.value.chapterNewNum?? 0}话"
                    : "更新至${controller.comics.value.chapterNewNum ?? 0}话",
                fontSize: 11.w,
                color: COLOR.white,
              ),
              controller.comics.value.isEnd == true
                  ? SizedBox.shrink()
                  : 3.horizontalSpace,
              controller.comics.value.isEnd == true
                  ? SizedBox.shrink()
                  : TextView(
                text: "·",
                fontSize: 11.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
              controller.comics.value.isEnd == true
                  ? SizedBox.shrink()
                  : 3.horizontalSpace,
              controller.comics.value.isEnd == true
                  ? SizedBox.shrink()
                  : TextView(
                text: "新章节免费看",
                fontSize: 11.w,
                color: COLOR.white,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
        ],
      ),
    ).onTap(() {Get.toVip();}).marginHorizontal(15.w).paddingVertical(10.w);
  }

  _buildCommonTitle() {
    return Row(
      children: [
        ImageView(
          src: AppImagePath.community_icon_star,
          width: 18.w,
          height: 18.w,
        ),
        3.horizontalSpace,
        TextView(
          text: "同类漫画",
          fontSize: 15.w,
          color: COLOR.black,
          textAlign: TextAlign.start,
        ),
      ],
    ).marginHorizontal(10.w).marginTop(10.w);
  }
}

// 自定义 SliverPersistentHeaderDelegate（需实现抽象方法）
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({required this.minExtent, required this.maxExtent});

  final double minExtent;
  final double maxExtent;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(left: 16),
      child: Text('作品',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ); // 内容在 SliverPersistentHeader 的 child 中定义
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}

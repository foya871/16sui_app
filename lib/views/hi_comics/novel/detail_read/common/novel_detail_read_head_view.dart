import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/novel/novel_details_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/utils.dart';

import '../../../../../components/diolog/dialog.dart';
import '../../../../../utils/logger.dart';

///小说详情页头部控件
class NovelDetailReadHeadView extends StatefulWidget {
  final NovelDetailsModel model;
  final int type;
  final Function(bool, bool) novelCallback;

  const NovelDetailReadHeadView(
      {super.key,
      required this.model,
      required this.type,
      required this.novelCallback});

  @override
  State<NovelDetailReadHeadView> createState() =>
      _NovelDetailReadHeadViewState();
}

class _NovelDetailReadHeadViewState extends State<NovelDetailReadHeadView> {
  var isFavorite = false.obs; // 是否收藏
  var isShelf = false.obs; // 是否在书架

  @override
  void initState() {
    isFavorite.value = widget.model.isLike ?? false;
    isShelf.value = widget.model.isBookshelf ?? false;
    super.initState();
  }

  @override
  didUpdateWidget(NovelDetailReadHeadView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 更新收藏和书架状态
    isFavorite.value = widget.model.isLike ?? false;
    isShelf.value = widget.model.isBookshelf ?? false;
  }

  /// 收藏/取消收藏 小说
  novelFavoriteOrCancel() async {
    try {
      await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            final response = await Api.novelFavoriteOrCancel(
                fictionId: [widget.model.fictionId ?? 0],
                isLike: !isFavorite.value);
            if (response) {
              isFavorite.value = !isFavorite.value;
              widget.novelCallback(isFavorite.value, isShelf.value);
              showToast('收藏成功');
            }
          });
    } catch (e) {
      logger.e('收藏/取消收藏错误: $e');
    }
  }

  /// 加入/移除书架
  novelShelfOrRemove() async {
    try {
      await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            final response = await Api.novelShelfOrRemove(
                fictionId: widget.model.fictionId ?? 0,
                isShelf: !isShelf.value);
            if (response) {
              isShelf.value = !isShelf.value;
              widget.novelCallback(isFavorite.value, isShelf.value);
              showToast('操作成功');
            }
          });
    } catch (e) {
      logger.e('加入/移除书架错误: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.type == 1
        ? _buildFlexibleSpace()
        : SliverAppBar(
            backgroundColor: Colors.transparent,
            iconTheme: const IconThemeData(color: COLOR.white),
            expandedHeight: 211.h - kToolbarHeight,
            automaticallyImplyLeading: true,
            actions: _buildActions(),
            flexibleSpace: _buildFlexibleSpace(),
          );
  }

  _buildActions() {
    return [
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
      ).onOpaqueTap(Get.toShare),
      30.horizontalSpace,
    ];
  }

  _buildFlexibleSpace() {
    return SizedBox(
      height: 211.h,
      child: Stack(
        children: [
          ImageView(
            src: widget.model.coverImg ?? "",
            width: double.infinity,
            height: 211.h,
            fit: BoxFit.cover,
          ),
          _buildNovelView(),
        ],
      ),
    );
  }

  _buildNovelView() {
    return AppBgView(
      height: 211.h,
      imagePath: AppImagePath.comics_novel_detail_head_bg,
      fit: BoxFit.fill,
      child: Column(
        children: [
          const Spacer(),
          Row(
            children: [
              15.horizontalSpace,
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: widget.model.fictionTitle ?? "",
                    fontSize: 18.w,
                    color: COLOR.white,
                    fontWeight: FontWeight.w500,
                  ),
                  5.verticalSpace,
                  TextView(
                    text: "${widget.model.end == true ? '完结' : '连载中'}"
                        " · 更新至${widget.model.chapterNewNum ?? 0}章 · "
                        "${Utils.numFmt(widget.model.fakeWatchTimes ?? 0)}人气",
                    fontSize: 13.w,
                    color: COLOR.white,
                  ),
                ],
              )),
              10.horizontalSpace,
              Obx(() => !isShelf.value
                  ? AppBgView(
                      width: 60.w,
                      height: 24.w,
                      radius: 12.w,
                      border: Border.all(color: COLOR.white, width: 1.5.w),
                      text: isShelf.value ? "移出书架" : "+ 书架",
                      textSize: 12.w,
                      textColor: COLOR.white,
                      onTap: () => novelShelfOrRemove(),
                    )
                  : const SizedBox.shrink()),
              10.horizontalSpace,
              Obx(() => isFavorite.value
                  ? const SizedBox.shrink()
                  : AppBgView(
                      width: 60.w,
                      height: 24.w,
                      radius: 12.w,
                      backgroundColor: COLOR.themeSelectedColor,
                      text: isFavorite.value ? "已收藏" : "+ 收藏",
                      textSize: 12.w,
                      textColor: COLOR.white,
                      onTap: () => novelFavoriteOrCancel(),
                    ).marginRight(10.w)),
            ],
          ),
          10.verticalSpace,
        ],
      ),
    );
  }
}

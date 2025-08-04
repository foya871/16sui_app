import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/ext.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../model/comics/comics_base.dart';
import '../../../model/comics/comics_book.dart';

class ComicsHiCell extends StatelessWidget {
  ComicsHiCell(
      {super.key,
      required this.model,
      this.axis = ComicAxis.gradSpanThree,
      this.onComicsClick,
      this.isSelected,
      this.isPrevent = true,
      this.isEditMode = false,
      this.isShowType = false,
      this.showChapter = false,
      this.onSelected});

  final Function(ComicsBookModel)? onComicsClick;
  final bool isPrevent;
  final bool isEditMode;
  final bool showChapter;
  RxBool? isSelected = false.obs;
  final VoidCallback? onSelected;
  final ComicsBookModel model;

  final ComicAxis axis;

  final bool isShowType;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: axis.width.w,
      height: axis.height.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ImageView(
                src: model.coverImg ?? "",
                width: axis.width.w,
                height: axis.imageHeight.w,
                borderRadius: BorderRadius.circular(5.w),
              ),
              if (model.showNew)
                Positioned(
                    top: 0,
                    right: 0,
                    child: ImageView(
                      src: AppImagePath.comics_comic_icon_right_top_new,
                      width: 20.w,
                      height: 22.w,
                    )),
              if (model.showTopLeft)
                Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      alignment: Alignment.center,
                      width: 75.w,
                      height: 20.w,
                      decoration: BoxDecoration(
                          color: model.leftTopColor,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5.w),
                              bottomRight: Radius.circular(5.w))),
                      child: TextView(
                        text: model.leftTopText ?? "",
                        color: Colors.white,
                        fontSize: 12.w,
                      ).onTap(() {
                        final tip = model.leftTopText ?? "";
                        final isBang = tip.contains("榜");
                        if (isBang) {
                          Get.toNamed(Routes.comicRanks);
                        } else {
                          if (isEditMode) {
                            onSelected?.call();
                            return;
                          }
                          Get.toComicsDetail(
                              comicsId: model.comicsId ?? 0, model: model);
                        }
                      }),
                    )),
              if (model.showEnd)
                Positioned(
                    top: 0,
                    left: 0,
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      height: 20.w,
                      decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(5.w),
                              bottomRight: Radius.circular(5.w))),
                      child: TextView(
                        text: showChapter
                            ? (model.serializeChapter ?? "")
                            : (model.serializeStatus ?? ""),
                        color: Colors.white,
                        fontSize: 12.w,
                      ),
                    )),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                    alignment: Alignment.bottomCenter,
                    height: 38.w,
                    padding: EdgeInsets.all(5.w),
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5.w),
                        image: const DecorationImage(
                            image:
                                AssetImage(AppImagePath.comics_comic_bg_shadow),
                            fit: BoxFit.cover,
                            alignment: Alignment.bottomCenter)),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextView(
                            text: model.popularNum,
                            color: Colors.white,
                            fontSize: 13.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (model.haveClass && isShowType)
                          Container(
                            height: 20.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              border: Border.all(
                                  color: COLOR.color_63d2ff, width: 0.5),
                              borderRadius: BorderRadius.circular(5.w),
                            ),
                            padding: EdgeInsets.symmetric(horizontal: 3.w),
                            child: TextView(
                              text: model.classType,
                              fontSize: 12.w,
                              fontWeight: FontWeight.w500,
                              color: COLOR.color_63d2ff,
                            ),
                          )
                      ],
                    )),
              ),
              if (isEditMode)
                SizedBox(
                  width: axis.width.w,
                  height: axis.imageHeight.w,
                  child: Stack(
                    children: [
                      Container(
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                      Obx(() {
                        return Positioned(
                            right: 5.w,
                            top: 5.w,
                            child: ImageView(
                                    width: 15.w,
                                    height: 15.w,
                                    src: isSelected?.value == true
                                        ? AppImagePath
                                            .comics_icon_shelf_selected
                                        : AppImagePath.comics_icon_shelf_normal)
                                .onOpaqueTap(onSelected?.call));
                      })
                    ],
                  ),
                )
            ],
          ),
          5.verticalSpace,
          TextView(
            fontSize: 13.w,
            text: model.comicsTitle ?? "",
            overflow: TextOverflow.ellipsis,
            color: Colors.black,
            maxLines: 1,
            fontWeight: FontWeight.w500,
          ),
          3.verticalSpace,
          SizedBox(
              height: 20.w,
              child: Row(
                children: model.tagList?.take(3).mapIndexed((index, item) {
                      TagList item = model.tagList![index];
                      return Container(
                        margin: EdgeInsets.only(right: 5.w),
                        height: 20.w,
                        padding: EdgeInsets.symmetric(horizontal: 3.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: item.getExtTextBackColor(index),
                            borderRadius: BorderRadius.circular(5.w)),
                        constraints: BoxConstraints(minWidth: 25.w),
                        child: TextView(
                          text: item.title ?? "",
                          fontSize: 11.w,
                          color: item.getExtTextColor(index),
                        ),
                      ).onTap(isEditMode
                          ? onSelected?.call
                          : () => Get.toComicTagMore(
                              tagId: item.tagId ?? 0, title: item.title ?? ""));
                    }).toList() ??
                    [],
              )),
        ],
      ),
    ).onTap(isEditMode
        ? onSelected?.call
        : () =>
            Get.toComicsDetail(comicsId: model.comicsId ?? 0, model: model));
  }
}

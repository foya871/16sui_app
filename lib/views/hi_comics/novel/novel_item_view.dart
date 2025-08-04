import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/ext.dart';
import 'package:years_old_16/model/novel/novel_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../model/common_tag_model.dart';

class NovelItemView extends StatelessWidget {
  final NovelModel model;
  final bool isEditMode;
  final bool showChapter;
  RxBool? isSelected = false.obs;
  final VoidCallback? onSelected;
  ///需要在点击，或者跳转之前做操作
  final VoidCallback? onClickBefore;

  NovelItemView({
    super.key,
    required this.model,
    this.isSelected,
    this.isEditMode = false,
    this.onSelected,
    this.showChapter = false,
    this.onClickBefore,
  });

  static double asp({double? horizonW, double? gap}) {
    horizonW ??= 10.w;
    gap ??= 5.w;
    final w = (Get.width - 2 * horizonW - 2 * gap) / 3.0;
    final h = 160.w + 5.w + 20.w + 20.w;
    return w / h;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          child: Stack(
            children: [
              ImageView(
                src: model.coverImg ?? '',
                width: double.infinity,
                height: 160.w,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(5.w),
                defaultPlace: AppImagePath.app_default_placeholder_v,
              ),
              if (isEditMode)
                SizedBox(
                  height: 160.w,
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
                ),
              Positioned(
                top: 0,
                left: 0,
                child: _buildSerialOrEndView(),
              ),
              if (model.fictionType == 2)
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: AppBgView(
                      height: 30.w,
                      // imagePath: AppImagePath.comics_novel_detail_head_bg,
                      alignment: Alignment.bottomRight,
                      padding: EdgeInsets.only(bottom: 8.w, right: 5.w),
                      child: Icon(
                        Icons.graphic_eq_sharp,
                        color: COLOR.color_ffe763,
                        size: 14.w,
                      ),
                    )),
            ],
          ),
        ),
        5.verticalSpace,
        TextView(
          text: model.fictionTitle ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          fontSize: 13.w,
          color: COLOR.black,
          textAlign: TextAlign.start,
        ),
        3.verticalSpace,
        if (model.tagList?.isNotEmpty == true)
          SizedBox(
              height: 20.w,
              child: Row(
                children: model.tagList?.take(3).mapIndexed((index, item) {
                      CommonTagModel item = model.tagList![index];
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
                          : () => Get.toNovelTagMore(
                              tagId: item.tagId ?? 0, title: item.title ?? ""));
                    }).toList() ??
                    [],
              )
              // ListView.separated(
              //   physics: const NeverScrollableScrollPhysics(),
              //   scrollDirection: Axis.horizontal,
              //   itemCount: model.tagList?.take(3).length ?? 0,
              //   itemBuilder: (BuildContext context, int index) {
              //     CommonTagModel item = model.tagList![index];
              //     return Container(
              //       height: 20.w,
              //       padding: EdgeInsets.symmetric(horizontal: 3.w),
              //       alignment: Alignment.center,
              //       decoration: BoxDecoration(
              //           color: item.getExtTextBackColor(index),
              //           borderRadius: BorderRadius.circular(5.w)),
              //       constraints: BoxConstraints(minWidth: 30.w),
              //       child: TextView(
              //         text: item.title ?? "",
              //         fontSize: 12.w,
              //         color: item.getExtTextColor(index),
              //       ),
              //     ).onTap(() => Get.toNovelTagMore(
              //         tagId: item.tagId ?? 0, title: item.title ?? ""));
              //   },
              //   separatorBuilder: (BuildContext context, int index) {
              //     return 5.horizontalSpace;
              //   },
              // ),
              )
      ],
    ).onOpaqueTap(() {
      onClickBefore?.call();
      if (onSelected?.call != null) {
        onSelected?.call();
      } else {
        Get.toNovelDetailRead(model.fictionId ?? 0, model.fictionType ?? 1);
      }
    });
  }

  _buildSerialOrEndView() {
    return AppBgView(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(5.w),
        bottomRight: Radius.circular(5.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.w),
      backgroundColor: COLOR.black.withValues(alpha: 0.7),
      text: showChapter ? model.serializeChapter : model.serializeStatus,
      textSize: 12.w,
      textColor: COLOR.white,
    );
  }
}

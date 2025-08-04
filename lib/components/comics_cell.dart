import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/app_bg_view.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/routes/routes.dart';

import '../model/comics/comics_book.dart';
import '../utils/color.dart';
import '../utils/utils.dart';

class ComicsCell extends StatelessWidget {
  final ComicsBookModel comics;
  final bool isPrevent;
  final bool isShowUpdate;
  final Function(ComicsBookModel)? onComicsClick;

  const ComicsCell({
    super.key,
    required this.comics,
    required this.isPrevent,
    this.isShowUpdate = false,
    this.onComicsClick = null
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {

        if (onComicsClick != null) {
          onComicsClick!(comics);
          return;
        }

        Get.toComicsDetail(
          comicsId: comics.comicsId ?? 0,
          model: comics,
          isPrevent: isPrevent,
        );
      },
      child: Column(
        children: [
          Stack(
            children: [
              ImageView(
                src: comics.coverImg ?? "",
                width: 108.w,
                height: 151.w,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(5.w),
              ),
              if (isShowUpdate)
                Positioned(
                  top: 0,
                  left: 0,
                  child: AppBgView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                    radius: 5.w,
                    backgroundColor: comics.isEnd == true
                        ? COLOR.color_1B1B1B
                        : COLOR.themeSelectedColor,
                    text: comics.isEnd == true
                        ? "共${comics.chapterNewNum}话"
                        : "更新至${comics.chapterNewNum}话",
                    textSize: 12.w,
                    textColor:
                        comics.isEnd == true ? COLOR.white : COLOR.color_111316,
                  ),
                ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: AppBgView(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(5.w),
                    bottomRight: Radius.circular(5.w),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
                  backgroundColor: COLOR.color_111316.withValues(alpha: 0.5),
                  text: "${Utils.numFmt(comics.fakeWatchTimes ?? 0)}观看",
                  textColor: COLOR.white,
                  textSize: 12.sp,
                  alignment: Alignment.centerLeft,
                ),
              ),
            ],
          ),
          5.verticalSpace,
          TextView(
            text: comics.comicsTitle ?? "",
            fontSize: 13.w,
            color: COLOR.black,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

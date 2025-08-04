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

import '../../../model/comics/comics_base.dart';
import '../../../model/common_tag_model.dart';

class NovelRankItemView extends StatelessWidget {
  final NovelModel model;
  final int position; //排行榜的position

  const NovelRankItemView(
      {super.key, required this.model, required this.position});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 1.sw,
      height: 135.w,
      child: Row(
        children: [
          Stack(
            children: [
              ImageView(
                src: model.coverImg ?? "",
                width: 97.w,
                height: 135.w,
                borderRadius: BorderRadius.circular(5.w),
              ),
              Positioned(
                  top: 0,
                  left: 0,
                  child: SizedBox(
                    height: 24.w,
                    width: 22.w,
                    child: Stack(
                      children: [
                        ImageView(
                          src: model.getRankBg(position),
                          height: 24.w,
                          width: 22.w,
                        ),
                        TextView(
                          text: '${position + 1}',
                          color: Colors.white,
                          fontSize: 11.5.w,
                          fontWeight: FontWeight.w600,
                        ).marginOnly(top: 2.w, left: 6.w),
                      ],
                    ),
                  )),
            ],
          ),
          10.horizontalSpace,
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    fontSize: 15.w,
                    text: model.fictionTitle ?? "",
                    overflow: TextOverflow.ellipsis,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    maxLines: 1,
                  ),
                  5.verticalSpace,
                  TextView(
                    text: model.serializeChapter ?? "",
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                  ),
                  5.verticalSpace,
                  Row(
                    children: [
                      if (model.haveClass)
                        Container(
                          margin: EdgeInsets.only(right: 5.w),
                          height: 20.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: COLOR.color_63d2ff,
                            borderRadius: BorderRadius.circular(5.w),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 3.w),
                          child: TextView(
                            text: model.classType,
                            fontSize: 12.w,
                            fontWeight: FontWeight.w500,
                            color: COLOR.white,
                          ),
                        ),
                      SizedBox(
                        height: 26.w,
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: model.tagList?.take(3).length ?? 0,
                          itemBuilder: (BuildContext context, int index) {
                            CommonTagModel item = model.tagList![index];
                            return Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(3.w),
                              decoration: BoxDecoration(
                                  color: COLOR.color_f3f5f8,
                                  borderRadius: BorderRadius.circular(5.w)),
                              constraints: BoxConstraints(minWidth: 30.w),
                              child: TextView(
                                text: item.title ?? "",
                                fontSize: 12.w,
                                color: COLOR.color_8e8e93,
                              ),
                            ).onTap(() => Get.toNovelTagMore(
                                tagId: item.tagId ?? 0, title: item.title ?? ""));
                          },
                          separatorBuilder: (BuildContext context, int index) {
                            return 5.horizontalSpace;
                          },
                        ),
                      )
                    ],
                  ),
                  const Spacer(),
                  TextView(
                    text: model.popularNum,
                    color: COLOR.color_8e8e93,
                    fontSize: 13.w,
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).onOpaqueTap(() =>
        Get.toNovelDetailRead(model.fictionId ?? 0, model.fictionType ?? 1));
  }
}

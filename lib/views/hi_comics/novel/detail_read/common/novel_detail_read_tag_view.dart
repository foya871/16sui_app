import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/model/comics/ext.dart';
import 'package:years_old_16/model/common_tag_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../../../components/image_view.dart';
import '../../../../../components/text_view.dart';
import '../../../../../generate/app_image_path.dart';

///小说详情标签控件
class NovelDetailReadTagView extends StatelessWidget {
  final List<CommonTagModel> tags;

  const NovelDetailReadTagView({super.key, required this.tags});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.w,
      alignment: WrapAlignment.start,
      children: tags
          .take(3)
          .mapIndexed((index, item) => _buildTagItemView(tags[index], index))
          .toList(),
    );
  }

  Widget _buildTagItemView(CommonTagModel tag, index) {
    return Container(
      height: 24.w,
      decoration: BoxDecoration(
        color: tag.getExtTextBackColor(index),
        borderRadius: BorderRadius.circular(12.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ImageView(
            src: AppImagePath.comics_novel_tag,
            width: 12.w,
            height: 12.w,
          ),
          5.horizontalSpace,
          TextView(
            text: "${tag.title}",
            fontSize: 12.w,
            color: tag.getExtTextColor(index),
          ),
        ],
      ),
    ).onOpaqueTap(() =>
        Get.toNovelTagMore(tagId: tag.tagId ?? 0, title: tag.title ?? ""));
  }
}

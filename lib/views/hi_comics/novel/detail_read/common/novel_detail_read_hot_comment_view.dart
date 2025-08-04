import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/comment/comment_model.dart';
import 'package:years_old_16/utils/color.dart';

import '../../../../../components/app_bg_view.dart';
import '../../../../../components/image_view.dart';
import '../../../../../components/text_view.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/utils.dart';

class NovelDetailReadHotCommentView extends StatefulWidget {
  final int fictionId;

  const NovelDetailReadHotCommentView({super.key, required this.fictionId});

  @override
  State<NovelDetailReadHotCommentView> createState() =>
      _NovelDetailReadHotCommentViewState();
}

class _NovelDetailReadHotCommentViewState
    extends State<NovelDetailReadHotCommentView> {
  RxList<CommentModel> comments = <CommentModel>[].obs; // 热门评论列表

  /// 获取小说评论(取热评)
  getNovelComment() {
    Api.getNovelComment(fictionId: widget.fictionId).then((response) {
      if (response.isNotEmpty) {
        response.where((comment) => comment.feature == true).forEach((comment) {
          comments.add(comment);
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    getNovelComment();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (comments.isEmpty) {
        return const SizedBox.shrink();
      }
      final comment = comments.first; // 取第一个热评
      return AppBgView(
        radius: 10.w,
        backgroundColor: COLOR.color_f3f5f8,
        padding: EdgeInsets.all(10.w),
        child: Column(
          children: [
            Row(
              children: [
                ImageView(
                  src: comment.logo,
                  width: 24.w,
                  height: 24.w,
                  borderRadius: BorderRadius.circular(12.w),
                  defaultPlace: AppImagePath.app_default_avatar,
                ),
                5.horizontalSpace,
                Expanded(
                  child: Row(
                    children: [
                      TextView(
                        text: comment.nickName,
                        fontSize: 13.w,
                        color: COLOR.color_8e8e93,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      ///TODO: 这里需要显示评论人的性别
                      AppBgView(
                        child: Row(
                          children: [],
                        ),
                      ),
                    ],
                  ),
                ),
                5.horizontalSpace,
                ImageView(
                  src: comment.isLike == true
                      ? AppImagePath.community_praise
                      : AppImagePath.community_praise_no,
                  width: 12.w,
                  height: 12.w,
                ),
                5.horizontalSpace,
                TextView(
                  text: Utils.numFmt(comment.fakeLikes.value),
                  fontSize: 13.w,
                  color: COLOR.color_8e8e93,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            5.verticalSpace,
            Row(
              children: [
                30.horizontalSpace,
                ImageView(
                  src: AppImagePath.comics_novel_hot_comment,
                  width: 38.w,
                  height: 16.w,
                ),
                5.horizontalSpace,
                Expanded(
                  child: TextView(
                    text: comment.content,
                    fontSize: 12.w,
                    color: COLOR.black,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}

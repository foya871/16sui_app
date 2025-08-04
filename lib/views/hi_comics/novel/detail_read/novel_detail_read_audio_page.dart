import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/components/rich_text_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/color.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/common/novel_detail_read_favorite_view.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/common/novel_detail_read_hot_comment_view.dart';
import 'package:years_old_16/views/hi_comics/novel/detail_read/novel_audio_player.dart';

import 'comment/comment_enum.dart';
import 'comment/comment_view.dart';
import 'common/novel_detail_read_chapters_view.dart';
import 'common/novel_detail_read_head_view.dart';
import 'common/novel_detail_read_recommend_view.dart';
import 'common/novel_detail_read_tag_view.dart';
import 'novel_detail_read_audio_page_controller.dart';

class NovelDetailReadAudioPage extends StatefulWidget {
  const NovelDetailReadAudioPage({super.key});

  @override
  State<NovelDetailReadAudioPage> createState() =>
      _NovelDetailReadAudioPageState();
}

class _NovelDetailReadAudioPageState extends State<NovelDetailReadAudioPage> {
  final controller = Get.find<NovelDetailReadAudioPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
      floatingActionButton: Obx(() => !controller.isFavorite.value
          ? NovelDetailReadFavoriteView(
              fictionId: controller.fictionId,
              isFavorite: controller.isFavorite.value,
              onFavoriteChanged: (isFavorite) {
                controller.isFavorite.value = isFavorite;
              })
          : const SizedBox.shrink()),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildBodyView() {
    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              Obx(() => NovelDetailReadHeadView(
                    model: controller.novelDetail.value,
                    type: 2,
                    novelCallback: (isFavorite, isShelf) =>
                        controller.isFavorite.value = isFavorite,
                  )),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.verticalSpace,
                  // 标签
                  Obx(() =>
                      NovelDetailReadTagView(tags: controller.tags.value)),
                  10.verticalSpace,
                  // 小说简介
                  _buildIntroductionView(),
                  10.verticalSpace,
                  // 用户信息和热评
                  NovelDetailReadHotCommentView(
                      fictionId: controller.fictionId),
                  15.verticalSpace,
                  // 人气推荐
                  NovelDetailReadRecommend(
                    fictionId: controller.fictionId,
                    onClickBefore: () {
                      controller.player.dispose();
                    },
                  ),
                ],
              ).marginHorizontal(12.w).sliver,
            ],
          ),
        ),
        10.verticalSpace,
        // 有声小说底部操作栏
        Obx(() => NovelAudioPlayer(
              initCallback: (_player) => controller.player = _player,
              controller: controller.audioPlayerController,
              onTapCatalog: showChapterBottomSheet,
              onTapPrev: controller.onSkipPrev,
              onTapNext: controller.onSkipNext,
              onCompleted: controller.onCompleted,
              playChecker: controller.playChecker,
              seekChecker: controller.seekChecker,
              onTapComment: showCommentBottomSheet,
              commentCount: controller.novelDetail.value.commentNum ?? 0,
              // onTapPlay: controller.onTapPlay,
            )),
      ],
    );
  }

  /// 小说简介
  Widget _buildIntroductionView() {
    return Obx(() {
      String tags = controller.tags.map((tag) => "#${tag.title}").join(" ");
      return RichTextView(
        text: "$tags ${controller.novelDetail.value.info ?? ""}",
        specifyTexts: controller.tags.map((tag) => "#${tag.title}").toList(),
        style: TextStyle(color: COLOR.black, fontSize: 13.w),
        highlightStyle:
            TextStyle(color: COLOR.themeSelectedColor, fontSize: 13.w),
      );
    });
  }

  /// 目录弹窗
  void showChapterBottomSheet() {
    Get.bottomSheet(
      isScrollControlled: true,
      backgroundColor: COLOR.white,
      NovelDetailReadChaptersView(
        model: controller.novelDetail.value,
        chapters: controller.chapters,
        currentChapterIndex: controller.currentChapterIndex.value,
        onChapterSelected: (index, chapterId) async {
          await controller.loadChapterIndex(index);
        },
      ),
    );
  }

  /// 评论弹窗
  void showCommentBottomSheet() {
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

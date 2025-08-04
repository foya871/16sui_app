import 'dart:async';

import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/components/generic_player/base/generic_media_player.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/common_tag_model.dart';
import 'package:years_old_16/model/novel/novel_details_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../../model/novel/novel_chapters_details_model.dart';
import 'novel_audio_player.dart';

class NovelDetailReadAudioPageController extends GetxController {
  final userService = Get.find<UserService>();
  var fictionId = 0;

  Rx<NovelDetailsModel> novelDetail = NovelDetailsModel().obs; // 小说详情
  var isFavorite = false.obs; // 是否收藏
  RxList<CommonTagModel> tags = <CommonTagModel>[].obs; // 小说标签
  RxList<Chapters> chapters = <Chapters>[].obs; // 章节列表
  RxList<NovelChaptersDetailsModel> chaptersDetails =
      <NovelChaptersDetailsModel>[].obs; // 章节详情列表
  Rx<NovelChaptersDetailsModel> currentChapterDetail =
      NovelChaptersDetailsModel().obs; // 当前章节详情
  RxInt currentChapterIndex = 0.obs; // 当前章节索引
  RxBool isAutoPlaying = false.obs; // 是否正在自动播放

  final audioPlayerController = NovelAudioPlayerController();
  late final GenericMediaPlayer player;

  @override
  void onInit() {
    fictionId = Get.arguments ?? 0;
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        await getNovelDetails();
      },
    );
  }

  /// 获取小说详情并加载第一章
  Future<void> getNovelDetails() async {
    try {
      final response = await Api.getNovelDetails(fictionId: fictionId);
      if (response != null) {
        novelDetail.value = response;
        isFavorite.value = response.isLike ?? false;
        tags.value = response.tagList ?? [];
        chapters.value = novelDetail.value.chapters ?? [];
        if (chapters.isNotEmpty) {
          await loadChapterIndex(0); // 默认加载第一章
        }
      }
    } catch (e) {
      logger.e('获取小说详情错误: $e');
    }
  }

  /// 加载指定章节
  Future<void> loadChapterIndex(int index) async {
    if (index < 0 || index >= chapters.length) return;
    currentChapterIndex.value = index;
    final chapter = chapters[index];
    final reqIndex = index;

    // 检查是否已缓存
    if (!chaptersDetails
        .any((detail) => detail.chapterId == chapter.chapterId)) {
      await getNovelChapterDetails(index: index);
    }

    final response = chaptersDetails
        .firstWhereOrNull((detail) => detail.chapterId == chapter.chapterId);
    if (!checkReadPermission()) {
      logger.d('没有阅读权限，无法加载章节');
      return;
    }
    if (reqIndex != currentChapterIndex.value) {
      // 异步过程中索引被改变
      logger.d('章节索引已改变，当前索引: $currentChapterIndex');
      return;
    }
    if (response == null) return;

    currentChapterDetail.value = response;

    // 检查权限并自动播放
    if (checkReadPermission()) {
      logger.d('音频URL: ${response.audioURL}');
      await audioPlayerController.open(response.audioURL);
      if (!isAutoPlaying.value) {
        isAutoPlaying.value = true;
        audioPlayerController.play();
      }
    } else {
      isAutoPlaying.value = false;
      audioPlayerController.pause();
    }
  }

  /// 获取章节详情
  Future<void> getNovelChapterDetails({required int index}) async {
    if (index < 0 || index >= chapters.length) return;
    final chapter = chapters[index];

    // 检查是否已缓存
    if (chaptersDetails
        .any((detail) => detail.chapterId == chapter.chapterId)) {
      return;
    }

    try {
      final response = await Api.getNovelChapterDetails(
        fictionId: fictionId,
        chapterId: chapter.chapterId ?? -1,
        chapterNum: chapter.chapterNum ?? -1,
      );
      if (response != null) {
        chaptersDetails.add(response);
      }
    } catch (e) {
      logger.e('获取章节详情错误: $e');
    }
  }

  /// 检查阅读权限
  bool checkReadPermission() {
    if (currentChapterDetail.value.canWatch != true) {
      if (currentChapterDetail.value.feeType == 1 && !userService.isVIP) {
        // showToast('请开通VIP后阅读');
        // showCheck(1); // 1表示VIP章节
        return false;
      }
      if (currentChapterDetail.value.feeType == 2) {
        // showToast('请购买章节后阅读');
        // showCheck(2); // 2表示付费章节
        return false;
      }

    }
    return true;
  }

  bool get hasNextChapter => currentChapterIndex.value <= chapters.length - 1;

  bool get hasPrevChapter => currentChapterIndex.value > 0;

  Future<void> onSkipNext() async {
    if (!hasNextChapter) {
      showToast('已是最后一章');
      return;
    }
    await loadChapterIndex(currentChapterIndex.value + 1);
  }

  Future<void> onSkipPrev() async {
    if (!hasPrevChapter) {
      showToast('已是第一章');
      return;
    }
    await loadChapterIndex(currentChapterIndex.value - 1);
  }

  showCheck(int buyType) {
    if (buyType == 1) {
      DialogUtils.showVipDialog(VipDialogType.openVIP,
          onPayTypeSelected: (type) async {
        Get.back();
      });
    } else {
      DialogUtils.showVipDialog(VipDialogType.dialogTypeVipSheet,
          goldNum: buyType == 2
              ? currentChapterDetail.value.price?.toString() ?? '0'
              : novelDetail.value.price?.toString() ?? '0',
          onPayTypeSelected: (type) async {
        Get.back();
        if (type == 2) {
          await buyChapterNovel(currentChapterIndex.value);
        } else {
          await buyAllNovel();
        }
        return;
      });
    }
  }

  ///购买章节小说
  Future<void> buyChapterNovel(int chapterIndex) async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyNovelChapter(
            fictionId: fictionId,
            chapterId: chapters[chapterIndex].chapterId ?? -1,
          );
          if (response) {
            showToast('购买成功');
            userService.updateAPIAssetsInfo();
            await loadChapterIndex(chapterIndex);
          } else {
            showToast('购买失败');
          }
        });
  }

  ///购买全本小说
  Future<void> buyAllNovel() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyNovelWholeBook(fictionId: fictionId);
          if (response) {
            showToast('购买成功');
            userService.updateAPIAssetsInfo();
            await loadChapterIndex(currentChapterIndex.value);
          } else {
            showToast('购买失败');
          }
        });
  }

  void onCompleted() => onSkipNext();

  bool seekChecker() => checkReadPermission();

  bool playChecker() => checkReadPermission();
}

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/common_tag_model.dart';
import 'package:years_old_16/model/novel/novel_details_model.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/hi_comics/read_hint_view.dart';

import '../../../../model/novel/novel_chapters_details_model.dart';

class NovelDetailReadTextPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  final storageService = Get.find<StorageService>();
  var fictionId = 0;

  Rx<NovelDetailsModel> novelDetail = NovelDetailsModel().obs; // 小说详情
  var isFavorite = false.obs; // 是否收藏
  RxList<CommonTagModel> tags = <CommonTagModel>[].obs; // 小说标签
  RxList<Chapters> chapters = <Chapters>[].obs; // 章节列表
  RxList<NovelChaptersDetailsModel> chaptersDetails =
      <NovelChaptersDetailsModel>[].obs; // 章节详情列表
  Rx<NovelChaptersDetailsModel> currentChapterDetail =
      NovelChaptersDetailsModel().obs; // 当前章节详情

  final ScrollController scrollController = ScrollController(); // 滚动控制器
  var isShowFloatingFavorite = false.obs; // 是否显示悬浮收藏按钮
  var isShowBuyChapter = true.obs; // 是否显示购买章节提示
  var isWholeBookPurchased = false.obs; // 是否已购买全本小说

  RxBool isAutoReading = false.obs; // 自动阅读状态
  Timer? _autoReadTimer; // 自动阅读定时器
  RxDouble autoReadSpeed = 1.0.obs; // 自动阅读速度，默认为 1.0 倍速
  final List<double> availableSpeeds = [0.5, 1.0, 1.5, 2.0, 2.5]; // 可用速度
  final Map<int, double> chapterOffsets = {}; // 存储章节标题偏移量
  RxInt currentChapterIndex = 0.obs; // 当前章节索引
  ///小说内容列表：(章节标题, 章节内容, 是否可观看, 付费类型, 价格)
  ///付费： 0-免费 1-VIP 2-金币
  RxList<(String, List<String>, bool, int, int)> novelContents =
      <(String, List<String>, bool, int, int)>[].obs;

  /// 用来给每一章标题定位
  late List<GlobalKey> chapterKeys;

  ///动画相关
  late AnimationController animationController;
  late Animation<double> appBarAnimation;
  late Animation<double> bottomBarAnimation;
  var isBarsVisible = false.obs;
  var isChangeAppBarColor = false.obs;

  bool novelTopSlipIsSecond = false;

  @override
  void onInit() {
    fictionId = Get.arguments ?? 0;
    initAnimation();
    super.onInit();
    scrollController.addListener(_updateCurrentChapterIndex);
    novelTopSlipIsSecond = storageService.novelTopSlipIsSecond;
  }

  @override
  void onReady() {
    if (!novelTopSlipIsSecond) {
      storageService.saveNovelTopSlipIsSecond(true);
      Get.bottomSheet(const ReadHintView());
    }

    super.onReady();
    initHttpData();
    toggleBarsVisibility();
  }

  initAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    appBarAnimation = Tween<double>(begin: 0.0, end: -150.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
    bottomBarAnimation = Tween<double>(begin: 0.0, end: 150.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
  }

  void toggleBarsVisibility() {
    isBarsVisible.value = !isBarsVisible.value;
    if (isBarsVisible.value) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      animationController.reverse();
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky,
          overlays: []);
      animationController.forward();
    }
  }

  initHttpData() {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await getNovelDetails();
          // 延迟获取每章标题的偏移量
          SchedulerBinding.instance.addPostFrameCallback((_) {
            updateChapterOffsets();
          });
        });
  }

  /// 更新所有章节的偏移量
  void updateChapterOffsets() {
    for (int i = 0; i < chapterKeys.length; i++) {
      final ctx = chapterKeys[i].currentContext;
      if (ctx != null) {
        final box = ctx.findRenderObject() as RenderBox;
        final offset =
            box.localToGlobal(Offset.zero).dy + scrollController.offset;
        updateChapterOffset(i, offset);
      }
    }
    // 触发 UI 更新
    novelContents.refresh();
  }

  /// 小说详情
  Future<void> getNovelDetails() async {
    try {
      final response = await Api.getNovelDetails(fictionId: fictionId);
      if (response != null) {
        novelDetail.value = response;
        isFavorite.value = response.isLike ?? false;
        tags.value = response.tagList ?? [];
        chapters.value = novelDetail.value.chapters ?? [];
        novelContents.clear();
        chapterOffsets.clear();
        if (chapters.isNotEmpty) {
          // 初始化 GlobalKeys，数量与章节一致
          chapterKeys = List.generate(chapters.length, (_) => GlobalKey());

          // 加载前三章（如果存在）或直到第一个不可观看的章节
          int loadCount = min(3, chapters.length);
          for (int i = 0; i < loadCount; i++) {
            await getNovelChapterDetails(index: i);
            if (novelContents.isNotEmpty && !novelContents.last.$3) {
              break; // 遇到不可观看的章节停止加载
            }
          }
          // 预加载下一章（如果存在）
          if (loadCount < chapters.length) {
            await getNovelChapterDetails(index: loadCount);
          }
        }
      }
    } catch (e) {
      logger.e('获取小说详情错误: $e');
    }
  }

  /// 小说章节详情
  Future<void> getNovelChapterDetails({required int index}) async {
    if (index < 0 || index >= chapters.length) return;
    final chapter = chapters[index];
    final hasLoadedDetail =
        chaptersDetails.any((detail) => detail.chapterId == chapter.chapterId);

    // 检查 novelContents 是否已有该章节标题
    final contentIndex = novelContents.indexWhere(
      (content) => content.$1.contains(chapter.chapterTitle ?? ''),
    );

    // 是否已加载内容段落且长度超过一定阈值（如超过 3 段 ＝ 约 300 字）
    final isLikelyFullContent =
        contentIndex != -1 && novelContents[contentIndex].$2.length >= 3;

    // 若已加载详情并且内容充足，说明是完整内容，则跳过
    if (hasLoadedDetail &&
        isLikelyFullContent &&
        (novelContents[contentIndex].$3 || isWholeBookPurchased.value)) {
      return;
    }

    try {
      final response = await Api.getNovelChapterDetails(
        fictionId: fictionId,
        chapterId: chapter.chapterId ?? -1,
        chapterNum: chapter.chapterNum ?? -1,
      );
      if (response != null) {
        if (index == currentChapterIndex.value) {
          currentChapterDetail.value = response;
        }
        // 避免重复添加章节详情
        if (!chaptersDetails.any((d) => d.chapterId == response.chapterId)) {
          chaptersDetails.add(response);
        }
        // 立即加载小说内容并更新 novelContents
        await getNovelContent(
          response.playPath ?? '',
          '第${chapter.chapterNum ?? 0}章 ${chapter.chapterTitle}',
          response.canWatch ?? false,
          response.feeType ?? 0,
          response.price ?? 0,
          index,
        );
        // 更新章节偏移量
        SchedulerBinding.instance.addPostFrameCallback((_) {
          updateChapterOffsets();
        });
      }
    } catch (e) {
      logger.e('获取章节详情错误: $e');
    }
  }

  /// 根据小说章节获取小说内容
  /// [fictionUrl] 小说章节内容的 URL
  /// [chaptersTitle] 章节标题
  /// [isCanWatch] 是否可以观看
  /// [feeType] 付费类型 0-免费 1-VIP 2-付费
  /// [price] 购买的价格
  /// [index] 章节索引
  Future<void> getNovelContent(String fictionUrl, String chaptersTitle,
      bool isCanWatch, int feeType, int price, int index) async {
    if (fictionUrl.isEmpty) return;

    try {
      List<String> novelContent = [];
      final response = await Dio().get(
        fictionUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      if (response.statusCode == 200) {
        const firstLength = 100;
        const String key = 'a';
        final keyBytes = utf8.encode(key);
        Uint8List novelContentBytes = response.data;
        for (int i = 0; i < min(firstLength, novelContentBytes.length); i++) {
          novelContentBytes[i] ^= keyBytes[i % keyBytes.length];
        }
        String content = const Utf8Decoder().convert(novelContentBytes);
        if (content.isEmpty) return;

        if (isCanWatch || isWholeBookPurchased.value) {
          novelContent = _splitText(content, 200);
        } else {
          // 截取前 100 字
          String preview =
              content.length > 100 ? content.substring(0, 100) : content;
          novelContent = _splitText(preview, 200);
        }

        // 判断 novelContents 是否已存在该章节标题
        final contentIndex =
            novelContents.indexWhere((content) => content.$1 == chaptersTitle);
        if (contentIndex != -1) {
          // 已存在该章节标题，更新内容
          novelContents[contentIndex] = (
            chaptersTitle,
            novelContent,
            isCanWatch || isWholeBookPurchased.value,
            feeType,
            price,
          );
        } else {
          // 新增章节内容
          novelContents.add((
            chaptersTitle,
            novelContent,
            isCanWatch || isWholeBookPurchased.value,
            feeType,
            price,
          ));
        }
        // 触发 UI 更新
        novelContents.refresh();
      } else {
        logger.d('章节 $chaptersTitle 获取失败，状态码: ${response.statusCode}');
        return;
      }
    } catch (e) {
      logger.e('获取小说章节内容错误: $e');
    }
  }

  /// 分割文本为段落
  List<String> _splitText(String text, int chunkSize) {
    List<String> chunks = [];
    if (text.isEmpty) return chunks;

    // 按换行符分割
    if (text.contains('\n')) {
      chunks = text.split('\n').where((s) => s.trim().isNotEmpty).toList();
    } else {
      // 按字数分割
      for (int i = 0; i < text.length; i += chunkSize) {
        int end = min(i + chunkSize, text.length);
        chunks.add(text.substring(i, end));
      }
    }

    // 确保每个段落不超过 chunkSize
    List<String> finalChunks = [];
    for (String chunk in chunks) {
      if (chunk.length > chunkSize) {
        for (int i = 0; i < chunk.length; i += chunkSize) {
          int end = min(i + chunkSize, chunk.length);
          finalChunks.add(chunk.substring(i, end));
        }
      } else {
        finalChunks.add(chunk);
      }
    }
    return finalChunks;
  }

  /// 更新当前章节索引
  Future<void> _updateCurrentChapterIndex() async {
    if (!scrollController.hasClients || isAutoReading.value) return;
    double currentOffset = scrollController.offset;
    if (currentOffset >= 211.h) {
      isShowFloatingFavorite.value = true;
      isChangeAppBarColor.value = true;
    } else {
      isShowFloatingFavorite.value = false;
      isChangeAppBarColor.value = false;
    }
    int newIndex = currentChapterIndex.value;
    chapterOffsets.forEach((i, off) {
      if (currentOffset >= off &&
          (i == chapterOffsets.length - 1 ||
              currentOffset < chapterOffsets[i + 1]!)) {
        newIndex = i;
      }
    });
    if (newIndex != currentChapterIndex.value) {
      currentChapterIndex.value = newIndex;
      if (newIndex < chapters.length - 1) {
        await getNovelChapterDetails(index: newIndex + 1);
      }
      if (newIndex < chapters.length - 2) {
        await getNovelChapterDetails(index: newIndex + 2);
      }
    }
  }

  /// 跳转到指定章节
  Future<void> jumpToChapter(int index) async {
    if (index < 0 || index >= chapters.length) {
      showToast('章节目录错误，请重试');
      return;
    }

    final chapter = chapters[index];
    final chapterId = chapter.chapterId ?? -1;

    // 检查是否已加载目标章节详情
    NovelChaptersDetailsModel? targetChapterDetail =
        chaptersDetails.firstWhereOrNull(
      (detail) => detail.chapterId == chapterId,
    );

    // 如果未加载章节详情，异步加载
    if (targetChapterDetail == null) {
      try {
        await getNovelChapterDetails(index: index);
        // 重新查找加载后的章节详情
        targetChapterDetail = chaptersDetails.firstWhereOrNull(
          (detail) => detail.chapterId == chapterId,
        );
        if (targetChapterDetail == null) {
          showToast('加载章节失败，请稍后重试');
          return;
        }
      } catch (e) {
        showToast('加载章节失败，请检查网络');
        return;
      }
    }

    // 滚动到指定章节
    final key = chapterKeys[index];
    try {
      await Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: 0.0,
      );
    } catch (e) {
      logger.e('滚动到章节失败: index=$index, error=$e');
      // fallback: 手动 animateTo
      final off = chapterOffsets[index] ?? 0.0;
      scrollController.animateTo(
        off.clamp(0.0, scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }

    // 更新当前章节索引
    currentChapterIndex.value = index;

    // 更新偏移量
    SchedulerBinding.instance.addPostFrameCallback((_) {
      updateChapterOffsets();
    });

    // 预加载后续两章
    if (index < chapters.length - 1) {
      await getNovelChapterDetails(index: index + 1);
    }
    if (index < chapters.length - 2) {
      await getNovelChapterDetails(index: index + 2);
    }
  }

  /// 切换到上一章
  void goToPreviousChapter() {
    int target = currentChapterIndex.value - 1;
    if (target < 0) target = 0;
    jumpToChapter(target);
  }

  /// 切换到下一章
  Future<void> goToNextChapter() async {
    int target = currentChapterIndex.value + 1;
    if (target >= chapters.length) {
      final max = scrollController.position.maxScrollExtent;
      scrollController.animateTo(max,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      showToast('已到达最后一章');
      return;
    }
    // 如果目标章节未加载或内容不完整，滚动到当前章节结尾并加载目标章节（包含标题和预览）
    if (!isChapterLoaded(target)) {
      final max = scrollController.position.maxScrollExtent;
      scrollController.animateTo(max,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      // 异步加载目标章节（自动添加标题和100字预览）
      getNovelChapterDetails(index: target).then((_) {
        // 加载完成后更新偏移量
        SchedulerBinding.instance.addPostFrameCallback((_) {
          updateChapterOffsets();
        });
      });
    } else {
      // 目标章节已加载且内容完整，直接跳转
      await jumpToChapter(target);
    }
    // 预加载后续两章
    if (target < chapters.length - 1) {
      await getNovelChapterDetails(index: target + 1);
    }
    if (target < chapters.length - 2) {
      await getNovelChapterDetails(index: target + 2);
    }
  }

  /// 检查章节是否已加载
  bool isChapterLoaded(int index) {
    if (index < 0 || index >= chapters.length) return false;
    final chapter = chapters[index];
    final detailLoaded =
        chaptersDetails.any((detail) => detail.chapterId == chapter.chapterId);
    final contentIndex = novelContents.indexWhere(
        (content) => content.$1.contains(chapter.chapterTitle ?? ''));
    // 确保内容已加载且段落数足够（至少3段，约300字）
    return detailLoaded &&
        contentIndex != -1 &&
        novelContents[contentIndex].$2.length >= 3 &&
        (novelContents[contentIndex].$3 || isWholeBookPurchased.value);
  }

  /// 更新章节偏移量
  void updateChapterOffset(int index, double offset) {
    chapterOffsets[index] = offset;
  }

  /// 切换自动阅读状态
  void toggleAutoReading() {
    if (isAutoReading.value) {
      _autoReadTimer?.cancel();
      isAutoReading.value = false;
    } else {
      isAutoReading.value = true;
      toggleBarsVisibility();
      startAutoReading();
    }
  }

  /// 设置自动阅读速度
  void setAutoReadSpeed(double speed) {
    // 确保速度在 availableSpeeds 中
    final closestSpeed = availableSpeeds
        .reduce((a, b) => (a - speed).abs() < (b - speed).abs() ? a : b);
    autoReadSpeed.value = closestSpeed;
    if (isAutoReading.value) {
      _autoReadTimer?.cancel();
      startAutoReading();
    }
    logger.d('自动阅读速度设置为: ${closestSpeed}x');
  }

  /// 自动阅读逻辑
  void startAutoReading() {
    double pixelsPerTick = 2.5 * autoReadSpeed.value; // 基础速度 2.5 像素/100ms
    _autoReadTimer =
        Timer.periodic(const Duration(milliseconds: 100), (timer) async {
      if (scrollController.hasClients) {
        double newOffset = scrollController.offset + pixelsPerTick;
        if (newOffset < scrollController.position.maxScrollExtent) {
          scrollController.animateTo(
            newOffset,
            duration: const Duration(milliseconds: 100),
            curve: Curves.linear,
          );
          _updateCurrentChapterIndex();
        } else {
          timer.cancel();
          isAutoReading.value = false;
          if (currentChapterIndex.value < chapters.length - 1) {
            await goToNextChapter();
          } else {
            showToast('已到达最后一章');
          }
        }
      }
    });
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
            // 重新加载当前章节详情，确保内容完整
            await getNovelChapterDetails(index: chapterIndex);
            // 预加载后续两章（如果存在）
            if (chapterIndex < chapters.length - 1) {
              await getNovelChapterDetails(index: chapterIndex + 1);
            }
            if (chapterIndex < chapters.length - 2) {
              await getNovelChapterDetails(index: chapterIndex + 2);
            }
            // 更新偏移量
            SchedulerBinding.instance.addPostFrameCallback((_) {
              updateChapterOffsets();
            });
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
            isShowBuyChapter.value = false;
            isWholeBookPurchased.value = true; // 设置全本已购买
            userService.updateAPIAssetsInfo();

            // 更新所有已加载章节的内容和状态
            for (int i = 0; i < novelContents.length; i++) {
              final content = novelContents[i];
              final chapterIndex = chapters.indexWhere(
                  (chapter) => content.$1.contains(chapter.chapterTitle ?? ''));
              if (chapterIndex != -1) {
                await getNovelChapterDetails(index: chapterIndex);
              }
            }
            // 预加载当前章节及后续两章
            final idx = currentChapterIndex.value;
            await getNovelChapterDetails(index: idx);
            if (idx < chapters.length - 1) {
              await getNovelChapterDetails(index: idx + 1);
            }
            if (idx < chapters.length - 2) {
              await getNovelChapterDetails(index: idx + 2);
            }
            // 更新偏移量
            SchedulerBinding.instance.addPostFrameCallback((_) {
              updateChapterOffsets();
            });
          } else {
            showToast('购买失败');
          }
        });
  }

  @override
  void onClose() {
    _autoReadTimer?.cancel();
    scrollController.removeListener(_updateCurrentChapterIndex);
    scrollController.dispose();
    animationController.dispose();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.onClose();
  }
}

import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/model/comics/comics_chapter.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/hi_comics/read_hint_view.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../model/comics/comics_book.dart';
import '../../../model/comment/comic_comment_dynamic_model.dart';
import '../../../services/user_service.dart';

class ComicsDetailsPageController extends GetxController {
  final userService = Get.find<UserService>();
  final localService = Get.find<StorageService>();

  RxBool isAutoReading = false.obs; // 自动阅读状态
  int comicsId = Get.arguments['comicsId'] ?? 0;
  var comics = ComicsBookModel().obs;
  EasyRefreshController refreshController = EasyRefreshController();
  RxList<ChapterList> chapters = <ChapterList>[].obs;
  RxList<ComicsBookModel> recommends = <ComicsBookModel>[].obs;
  RxList<String> imgList = <String>[].obs;
  ScrollController scrollController = ScrollController();
  var chapter = ChapterList().obs;
  RxDouble autoReadSpeed = 1.0.obs; // 自动阅读速度，默认为 1.0 倍速
  final List<double> availableSpeeds = [0.5, 1.0, 1.5, 2.0, 2.5]; // 可用速度

  final currentProgress = 0.0.obs;

  int pageIndex = 1;

  var isShowController = false.obs;
  var curIndex = 0.obs;
  var isShowTip = true.obs;

  var isShowFloatFavorite = false.obs;
  RxList<CommicCommentDynamicModel> featureComments =
      <CommicCommentDynamicModel>[].obs;
  var featureComment = CommicCommentDynamicModel().obs;

  Timer? _autoReadTimer; // 定时器

  Map<String, int> history = {}; // 添加这个变量声明

  ComicsChapterModel? chapterDetailModel;
  ComicsChapterModel? canChapterDetailModel;

  @override
  void onInit() async {
    // comics.value = Get.arguments['comicsModel'];
    // comicsId = 18903;
    super.onInit();
    bool showTip = localService.isComicsFistOpen ?? true;
    isShowTip.value = showTip;
    history = localService.historyComicChapter ?? {};
    readCurIndex();
    scrollController.addListener(_handleScroll);
  }

  @override
  void onReady() {
    super.onReady();
    getComicsDetails();
    getRecommends(isRefresh: true);
    startCountdown();
    //                      width: MediaQuery.of(context).size.width - 22.w,
    changeShowController();
  }

  void toggleBarsVisibility() {
    if (isShowController.value) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky,
          overlays: []);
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

  void toggleAutoReading() {
    if (isAutoReading.value) {
      _autoReadTimer?.cancel();
      isAutoReading.value = false;
    } else {
      isAutoReading.value = true;
      startAutoReading();
    }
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
        } else {
          timer.cancel();
          isAutoReading.value = false;
          if (curIndex.value < chapters.length - 1) {
            nextChapter();
          } else {
            showToast('已到达最后一章');
          }
        }
      }
    });
  }

  @override
  void onClose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.onClose();
    scrollController
        .removeListener(_handleScroll); // Remove listener after execution
    refreshController.dispose();
    scrollController.dispose();
  }

  void _handleScroll() {
    if (isShowTip.value && scrollController.position.pixels > 0) {
      cancleComicsFirstOpen(); // Call the method when scrolling starts
    }

    isShowFloatFavorite.value = !(comics.value.isLike ?? false) &&
        scrollController.position.pixels >
            300; // Remove listener after execution
    if (!isShowController.value &&
        scrollController.position.pixels >=
            scrollController.position.maxScrollExtent) {
      // 已经滑动到底部
      print("已经滑动到底部");
      isShowController.value = true;
      // 可以在这里触发加载更多数据的操作
    }
  }

  ///购买全本小说
  Future<void> buyAllComics() async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyComicWholeBook(comicsId: comicsId);
          if (response) {
            showToast('购买成功');
            comics.value.canWatch = true;
            comics.refresh();
            userService.updateAPIAssetsInfo();
          } else {
            showToast('购买失败');
          }
        });
  }

  showBuyAll() {
    showCheck(0, 0, 0);
  }

  showCheck(int showtype, double price, int index) {
    DialogUtils.showVipDialog(VipDialogType.dialogTypeVipSheet,
        goldNum: showtype == 1
            ? price.toString() ?? '0'
            : comics.value.price?.toString() ?? '0',
        onPayTypeSelected: (type) async {
      Get.back();
      if (showtype == 1) {
        await buyChapterComics(index);
      } else if (showtype == 0){
        await buyAllComics();
      }
      return;
    });
  }

  Future<void> buyChapterComics(int chapterIndex) async {
    if (chapterIndex == -1) {
      return;
    }
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyComicsChapter(
            comicsId: comicsId,
            chapterId: chapters[chapterIndex].chapterId ?? -1,
          );
          if (response) {
            showToast('购买成功');
            chapters[chapterIndex].canWatch = true;
            playChapter(chapterIndex);
            userService.updateAPIAssetsInfo();
          } else {
            showToast('购买失败');
          }
        });
  }

  Future<void> startCountdown() async {
    await Future.delayed(const Duration(seconds: 5));

    isShowTip.value = false;
    localService.setIsComicsFistOpen(false);
  }

  cancleComicsFirstOpen() async {
    isShowTip.value = false;
    localService.setIsComicsFistOpen(false);
  }

  getChapterDetail(int chapterId) {
    Api.getChapterDetails(chapterId: chapterId).then((response) {
      if (response != null &&
          response.imgList != null &&
          response.imgList!.isNotEmpty) {
        addComicsEndTips(response);
        imgList.value = response.imgList!;
        chapterDetailModel = response;
        if (isShowTip.value) {
          showRaedHintDialog();
          cancleComicsFirstOpen();
        }
      }
      if (response != null) {
        chapterDetailModel = response;
        chapters.refresh();
      }
    });
  }

  void addComicsEndTips(ComicsChapterModel response) {
    if (!response.isCanWatch()) {
      return;
    }
    if (curIndex.value == (chapters.length -1)) {
      response.imgList!.add(AppImagePath.comics_comic_bg_comics_end);
    } else {
      response.imgList!.add(AppImagePath.comics_comic_bg_comics_next);
    }
  }

  /// 获取漫画详情
  getComicsDetails() {
    Api.getComicsDetails(comicsId: comicsId).then((response) {
      if (response != null) {
        comics.value = response;
        chapters.assignAll(response.chapterList ?? []);
        if(chapters.isNotEmpty) {
          chapter.value = chapters[curIndex.value];
          getChapterDetail(chapters[curIndex.value].chapterId ?? 0);
        }
      }
    });
  }

  /// 获取推荐漫画
  getRecommends({required bool isRefresh}) {
    if (isRefresh) {
      pageIndex = 1;
      recommends.clear();
    }
    Api.getRecommends(comicsId: comicsId, page: pageIndex).then((response) {
      if (response.isNotEmpty) {
        recommends.addAll(response);
        pageIndex++;
      }
    });
  }

  getFeatureComment() {
    Api.getComicCommentList(
            dynamicId: comicsId,
            parentId: 0,
            page: 1,
            pageSize: 1,
            feature: true)
        .then((response) {
      if (response != null && response.isNotEmpty) {
        featureComment.value = response.first;
        featureComments.value = response;
      }
    });
  }

  fetchChapterDetail(int index) async {
    if (!(await canWatch(index))) {
      if (canChapterDetailModel != null) {
        showPayDialog(index, canChapterDetailModel!!);
      }
      return;
    }
    playChapter(index);
  }

  void playChapter(int index) {
    scrollToTop();
    final selectChapter = chapters[index];
    saveCurChapter(index);
    chapter.value = chapters[curIndex.value];
    LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: getChapterDetail(selectChapter.chapterId ?? 0),
    );
  }

  void saveCurChapter(int index) {
    curIndex.value = index;
    history[comicsId.toString()] = index;
    localService.setCurComicChapter(history);
  }

  void scrollToChapterExact(GlobalKey key) {
    final RenderObject? renderBox = key.currentContext?.findRenderObject();
    if (renderBox is RenderBox) {
      final offset = renderBox.localToGlobal(Offset.zero).dy;
      scrollController.animateTo(
        offset,
        duration: Duration(milliseconds: 10),
        curve: Curves.easeInOut,
      );
    }
  }

  void scrollToTop() {
    scrollController.animateTo(
      // 滑动到顶部
      0,
      duration: Duration(milliseconds: 10),
      curve: Curves.easeInOut,
    );
  }

  lastChapter() async {
    if (curIndex.value > 0) {
      var tempIndex = curIndex.value - 1;
      var response = await Api.getChapterDetails(
          chapterId: chapters[tempIndex].chapterId ?? 0);
      if (response == null) {
        return;
      }
      if (!response.isCanWatch()) {
        logger.i("不能观看");
        showPayDialog(tempIndex, response);
        return;
      }
      curIndex.value--;
      saveCurChapter(curIndex.value);
      chapter.value = chapters[curIndex.value];
      getChapterDetail(chapter.value.chapterId ?? 0);
    } else {
      Get.snackbar("提示", "已经是第一话了");
    }
  }

  nextChapter() async {
    if (curIndex.value < chapters.length - 1) {
      var tempIndex = curIndex.value + 1;

      var response = await Api.getChapterDetails(
          chapterId: chapters[tempIndex].chapterId ?? 0);
      if (response == null) {
        return;
      }
      if (!response.isCanWatch()) {
        logger.i("不能观看");
        showPayDialog(tempIndex, response);
        return;
      }
      curIndex.value++;
      saveCurChapter(curIndex.value);
      chapter.value = chapters[curIndex.value];
      getChapterDetail(chapter.value.chapterId ?? 0);
    } else {
      Get.snackbar("提示", "已经是最后一话了");
    }
  }

  double getCurChapterPrice() {
    if(chapters.isEmpty) {
      return 0;
    }
    return chapters[curIndex.value].price ?? 0;
  }

  double getNextChapterPrice() {
    if (curIndex.value >= chapters.length - 1) {
      return 0;
    }
    return chapters[curIndex.value + 1].price ?? 0;
  }

  int getChapterIndex() {
    if (curIndex.value >= chapters.length - 1) {
      return -1;
    }
    return curIndex.value + 1;
  }

  void showVipDialog() {
    if (!userService.isVIP) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
        Get.toVip();
      });
    }
  }

  ///收藏或者取消收藏
  collectOrCancel(bool isCollect) async {
    final isLike = !isCollect;
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitCollectOrCancel(comicsId: comicsId, isCollect: isLike)
              .then((response) {
            if (response) {
              getComicsDetails();
            }
          });
        });
  }

  void updateProgress(double value) {
    currentProgress.value = value;
    // 更新当前章节索引
    curIndex.value = value.toInt();
    // 更新 UI
    update();
  }

  void goToPreviousChapter() {
    if (curIndex.value > 0) {
      curIndex.value--;
      updateProgress(curIndex.value.toDouble());
    }
  }

  void goToNextChapter() {
    if (curIndex.value < chapters.length - 1) {
      curIndex.value++;
      updateProgress(curIndex.value.toDouble());
    }
  }

  goToComicsContent(ChapterList chapter) {
    if (!userService.isVIP) {
      showAlertDialog(Get.context!,
          title: "提示",
          message: "开通会员，随意观看",
          rightText: "去开通", onRightButton: () {
        Get.toVip();
      });
    } else {
      Get.toComicsContent(
          chapter: chapter, comics: comics.value, chapters: chapters);
    }
  }

  changeShowController() {
    isShowController.value = !isShowController.value;
    toggleBarsVisibility();
  }

  void goToComicsDetails(ComicsBookModel comics) {
    this.comics.value = comics;
    comicsId = comics.comicsId ?? 0;
    readCurIndex();
    getComicsDetails();
    getRecommends(isRefresh: true);
  }

  void addShelf(bool isShelf) {
    final isShelfStatus = !isShelf;

    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.addComicShelf(comicsId: comicsId, isShelf: isShelfStatus)
              .then((response) {
            if (response) {
              comics.value.isShelf = isShelfStatus;
              comics.refresh();
            }
          });
        });
  }

  Future<bool> canWatch(int tempIndex) async {
    var tempChapter = chapters.value[tempIndex];
    var response =
        await Api.getChapterDetails(chapterId: tempChapter.chapterId ?? 0);
    canChapterDetailModel = response;
    if (response == null) {
      return false;
    }
    return response.isCanWatch();
  }

  void showPayDialog(int tempIndex, ComicsChapterModel response) {
    var tempChapter = chapters.value[tempIndex];
    if (tempChapter.payType == 1) {
      showVipDialog();
    }
    if (tempChapter.payType == 2) {
      // 金币支付
      showCheck(1, tempChapter.price ?? 0, tempIndex);
    }
  }

  commentLike(bool isLike) {
    final isLikeCur = !isLike;
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          if (isLikeCur) {
            Api.commentComicSaveLike(
                    commentId: featureComment.value.commentId ?? 0)
                .then((response) {
              if (response) {
                featureComment.value.isLike = isLikeCur;
                featureComment.value.fakeLikes =
                    (featureComment.value.fakeLikes ?? 0) + 1;
                featureComment.refresh();
              }
            });
            return;
          }
          Api.commentComicSaveUnlike(
                  commentId: featureComment.value.commentId ?? 0)
              .then((response) {
            if (response) {
              featureComment.value.isLike = isLikeCur;
              featureComment.value.fakeLikes =
                  (featureComment.value.fakeLikes ?? 0) - 1;
              featureComment.refresh();
            }
          });
        });
  }

  void readCurIndex() {
    // 从历史记录中获取当前章节索引
    final historyIndex = history[comicsId.toString()];
    curIndex.value = historyIndex ?? 0;
  }

//第二次
  showRaedHintDialog() {
    final isSecond = Get.find<StorageService>().comicsTopSlipIsSecond;
    if (!isSecond) {
      Get.find<StorageService>().saveComicsTopSlipIsSecond(true);
      Get.bottomSheet(ReadHintView());
    }
  }

  isNextChapterCanWatch() {
    if (curIndex.value >= chapters.length - 1) {
      return false;
    }
    return chapters[curIndex.value + 1].isCanWatch();
  }

  payCheckOne() async {
    if (chapterDetailModel != null && !chapterDetailModel!.isCanWatch()) {
      showCheck(1, chapterDetailModel!.price ?? 0, curIndex.value);
    } else {
      var isCanWatch = await canWatch(getChapterIndex());
      if (isCanWatch) {
        fetchChapterDetail(getChapterIndex());
        return;
      }
      showCheck(1, getNextChapterPrice(), getChapterIndex());
    }
  }

  bool curChapterCanNotWatch() {
    if(chapterDetailModel == null) {
      return false;
    }
    return !chapterDetailModel!.isCanWatch();
  }
}

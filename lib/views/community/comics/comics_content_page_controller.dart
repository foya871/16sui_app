import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/views/hi_comics/read_hint_view.dart';

import '../../../components/diolog/loading/loading_view.dart' show LoadingView;
import '../../../model/comics/comics_book.dart';

class ComicsContentPageController extends GetxController {
  var chapter = ChapterList().obs;
  var comics = ComicsBookModel().obs;
  final scrollController = ScrollController();

  RxList<ChapterList> chapters = <ChapterList>[].obs;
  RxList<String> imgList = <String>[].obs;

  @override
  void onInit() {
    chapter.value = Get.arguments['chapter'];
    comics.value = Get.arguments['comics'];
    chapters.value = Get.arguments['chapters'];
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getChapterDetail(chapter.value.chapterId ?? 0);
  }

  getChapterDetail(int chapterId) {
    Api.getChapterDetails(chapterId: chapterId).then((response) {
      if (response != null &&
          response.imgList != null &&
          response.imgList!.isNotEmpty) {
        imgList.value = response.imgList!;
      }
    });
  }

  ///收藏或者取消收藏
  collectOrCancel(bool isCollect) async {
    final isLike = !isCollect;
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          Api.submitCollectOrCancel(
                  comicsId: chapter.value.comicsId ?? 0, isCollect: isLike)
              .then((response) {
            if (response) {
              comics.value.isLike = isLike;
              if (isLike) {
                comics.value.fakeLikes = (comics.value.fakeLikes ?? 0) + 1;
              } else {
                comics.value.fakeLikes = (comics.value.fakeLikes ?? 0) - 1;
              }
              getChapterDetail(chapter.value.chapterId ?? 0);
            }
          });
        });
  }


}

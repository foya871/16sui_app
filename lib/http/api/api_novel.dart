part of 'api.dart';

///小说
extension ApiNovel on _Api {
  /// 获取分类
  Future<List<NovelClassifyModel>> getNovelClassify() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/classList',
        complete: NovelClassifyModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取TAG
  Future<List<NovelTagModel>> getNovelTags() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/other/tagList',
        complete: NovelTagModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取书架数据
  Future<List<NovelModel>> getNovelShelf({
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/shelf/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 批量移除书架小说
  Future<bool> removeNovels({
    required List<int> fictionId,
  }) async {
    try {
      await httpInstance.post(
        url: 'fiction/shelf/submitAll',
        body: {'fictionId': fictionId},
        complete: NovelModel.fromJson,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 获取排行榜
  Future<List<NovelModel>> getNovelRank({
    required NovelRankType type,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/getFictionRank',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'type': type.type,
        },
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取最近观看记录
  Future<List<NovelModel>> getNovelWatchRecord() async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/getBrowseRecord',
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取小说列表
  /// [classId] 分类ID
  /// [comicsMark] 0-免费，1-vip，2-付费
  /// [fictionSpace] 小说篇幅：1、长篇小说 2、短篇小说
  /// [isEnd] 是否完结
  /// [orderType] 0-全部 1-最新 2-人气 3-收藏 4-购买
  Future<List<NovelModel>> getNovelList({
    int? classId,
    int? comicsMark,
    bool? isEnd,
    int? fictionSpace,
    ComicOrderType orderType = ComicOrderType.all,
    int tagId = 0,
    required int page,
    required int pageSize,
  }) async {
    try {
      var map = <String, dynamic>{
        'orderType': orderType.type,
        'page': page,
        'pageSize': pageSize,
      };

      if (fictionSpace != null) {
        map.put("fictionSpace", fictionSpace);
      }

      if (classId != null && classId != 0) {
        map.put("classId", classId);
      }
      if (tagId != 0) {
        map.put("tagIds", [tagId]);
      }

      if (comicsMark != null) {
        map.put('comicsMark', comicsMark);
      }

      if (isEnd != null) {
        map.put("isEnd", isEnd);
      }

      final resp = await httpInstance.post(
          url: 'fiction/base/findList',
          body: map,
          complete: NovelModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // Future<List<NovelModel>> getNovelList({
  //   int classId = -1,
  //   int fictionSpace = -1,
  //   int orderType = -1,
  //   List<int>? tagIds,
  //   required int page,
  //   int pageSize = 20,
  // }) async {
  //   try {
  //     final response = await httpInstance.post(
  //       url: 'fiction/base/findList',
  //       body: {
  //         if (classId != -1) 'classId': classId,
  //         if (fictionSpace != -1) 'fictionSpace': fictionSpace,
  //         if (orderType != -1) 'orderType': orderType,
  //         if (tagIds != null && tagIds.isNotEmpty) 'tagIds': tagIds,
  //         'page': page,
  //         'pageSize': pageSize,
  //       },
  //       complete: NovelModel.fromJson,
  //     );
  //     return response ?? [];
  //   } catch (e) {
  //     return [];
  //   }
  // }

  /// 小说详情
  Future<NovelDetailsModel?> getNovelDetails({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/info',
        queryMap: {'fictionId': fictionId},
        complete: NovelDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  /// 小说章节详情
  Future<NovelChaptersDetailsModel?> getNovelChapterDetails({
    required int fictionId,
    int chapterId = -1,
    int chapterNum = -1,
  }) async {
    try {
      Map<String, dynamic> queryMap = {'fictionId': fictionId};
      if (chapterId != -1) {
        queryMap['chapterId'] = chapterId;
      }
      if (chapterNum != -1) {
        queryMap['chapterNum'] = chapterNum;
      }
      final response = await httpInstance.get(
        url: 'fiction/base/chapterInfo',
        queryMap: queryMap,
        complete: NovelChaptersDetailsModel.fromJson,
      );
      return response;
    } catch (e) {
      logger.e('e: $e');
      return null;
    }
  }

  ///购买小说(章节)
  Future<bool> buyNovelChapter(
      {required int fictionId, required int chapterId}) async {
    try {
      await httpInstance.post(
        url: 'fiction/tran/chapter/pur',
        body: {'fictionId': fictionId, 'chapterId': chapterId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///购买小说全本
  Future<bool> buyNovelWholeBook({required int fictionId}) async {
    try {
      await httpInstance.post(
        url: 'fiction/buy/submit',
        body: {'fictionId': fictionId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 根据小说获取推荐小说列表
  Future<List<NovelModel>> getNovelRecommendations({
    required int fictionId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/base/getRec',
        queryMap: {'fictionId': fictionId},
        complete: NovelModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 收藏/取消收藏 小说
  Future<bool> novelFavoriteOrCancel({
    required List<int> fictionId,
    required bool isLike,
  }) async {
    try {
      await httpInstance.post(
        url: 'fiction/like/submit',
        body: {'fictionIds': fictionId, 'isLike': isLike},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 加入/移除书架
  Future<bool> novelShelfOrRemove(
      {required int fictionId, required bool isShelf}) async {
    try {
      await httpInstance.post(
        url: 'fiction/shelf/submit',
        body: {'fictionId': fictionId, 'isShelf': isShelf},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取小说评论列表
  /// [fictionId] 小说ID
  Future<List<CommentModel>> getNovelComment({
    required int fictionId,
    int parentId = -1,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'fiction/commentList',
        queryMap: {
          'fictionId': fictionId,
          if (parentId != -1) 'parentId': parentId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }
//
// ///  购买小说
// Future<void> novelBuy({
//   required int chapterId,
//   required int fictionId,
// }) async {
//   try {
//     final response = await httpInstance.post(
//       url: 'fiction/buy/submit',
//       body: {"chapterId": chapterId, "fictionId": fictionId},
//     );
//     return response;
//   } catch (e) {
//     throw e;
//   }
// }
}

/*
 * @Author: momomo1123
 * @Date: 2025-06-20 19:09:31
 * @Description: 漫画API
 */
part of 'api.dart';

extension ApiComic on _Api {
  /// 首页漫画推荐下方漫画频道列表
  Future<List<ComicsStationModel>> getComicsStations() async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/station/getComicsStations',
          complete: ComicsStationModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 合集分类
  Future<List<ComicsStationModel>> getComicsCollection(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/base/getComicsCollection',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsStationModel.fromJson);
      return resp ?? [];
    } catch (e) {
      logger.d('getComicsCollection e = $e');
      return [];
    }
  }

  /// 批量移除书架漫画
  Future<bool> removeComics({
    required List<int> comicsIds,
  }) async {
    try {
      await httpInstance.post(
        url: 'comics/shelf/cancelList',
        body: {'comicsIds': comicsIds},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  /// 首页漫画分类列表
  /// [type] 1 代表漫画（固定值）
  Future<List<ComicsClassify>> getComicsClassList() async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/other/classList',
          queryMap: {
            "type": 1,
          },
          complete: ComicsClassify.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 成人游戏
  Future<List<AdultGameModel>> getAdultGameClassList() async {
    try {
      final resp = await httpInstance.get(
          url: 'adultgame/getGameCollection',
          complete: AdultGameModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取漫画列表
  /// 分别在首页、分类、完结使用
  Future<List<ComicsBookModel>> getComicsList({
    int? classifyId,
    int? comicsMark,
    bool? isEnd,
    int? collectionId,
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

      if (collectionId != null) {
        map.put("collectionId", collectionId);
      }

      if (classifyId != null && classifyId != 0) {
        map.put("classifyId", classifyId);
      }
      if (tagId != 0) {
        map.put("tagId", tagId);
      }

      if (comicsMark != null) {
        map.put('comicsMark', comicsMark);
      }

      if (isEnd != null) {
        map.put("isEnd", isEnd);
      }

      final resp = await httpInstance.get(
          url: 'comics/base/findList',
          queryMap: map,
          complete: ComicsBookModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 成人游戏筛选
  ///
  Future<List<AdultGameListItemModel>> getGameList({
    required int gameCollectionId,
    required hostType,
    required int page,
    required int pageSize,
  }) async {
    try {
      var map = {
        'gameCollectionId': gameCollectionId,
        'hostType': hostType,
        'page': page,
        'pageSize': pageSize,
      };
      final resp = await httpInstance.get(
          url: 'adultgame/getGameList',
          queryMap: map,
          complete: AdultGameListItemModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 漫画排行榜
  /// [type] 榜单
  Future<List<ComicsBookModel>> getComicsRankList({
    ComicRankType type = ComicRankType.all,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/base/getComicsRank',
          queryMap: {
            'type': type.type,
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsBookModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 漫画标签列表
  Future<List<ComicsTagModel>> getComicTagList() async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/other/tagList', complete: ComicsTagModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取用户漫画书架
  Future<List<ComicsBookModel>> getUserShelf({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/shelf/list',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsBookModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取漫画最近观看记录
  Future<List<ComicsBookModel>> getWatchRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/base/getComicsWatchRecord',
          queryMap: {
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsBookModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 漫画频道详情更多
  /// [stationId] 频道ID
  Future<List<ComicsBookModel>> getStationComicMore({
    required int stationId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'comics/station/getStationComicsMore',
          queryMap: {
            'stationId': stationId,
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicsBookModel.fromJson);

      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取动漫分类列表
  Future<List<ComicClassifyModel>> getComicClassifyList() async {
    try {
      final resp = await httpInstance.get(
          url: 'video/classifyListByMark',
          complete: ComicClassifyModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<ComicVideoStationModel>> getVideoStationList({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'station/getStationIndex',
          queryMap: {
            'classifyId': classifyId,
            'page': page,
            'pageSize': pageSize,
          },
          complete: ComicVideoStationModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取动漫频道更多
  /// [stationId] 频道ID
  Future<List<VideoInfoModel>> getVideoListByStationId({
    required int stationId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
          url: 'station/getStationMore',
          queryMap: {
            'stationId': stationId,
            'page': page,
            'pageSize': pageSize,
          },
          complete: VideoInfoModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<ComicZoneModel>> getZoneList() async {
    try {
      final resp = await httpInstance.get(
          url: 'video/getZoneList', complete: ComicZoneModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///购买小说全本
  Future<bool> buyComicWholeBook({required int comicsId}) async {
    try {
      await httpInstance.post(
        url: 'comics/tran/pur',
        body: {'comicsId': comicsId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> buyComicsChapter(
      {required int comicsId, required int chapterId}) async {
    try {
      await httpInstance.post(
        url: 'comics/tran/chapter/pur',
        body: {'comicsId': comicsId, 'chapterId': chapterId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}

part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 获取标签
  Future<List<TagsModel>?> fetchVideoHotTagsByClassify(int classifyId) =>
      fetchVideoTagsByClassify(classifyId: classifyId, mark: 2);

  Future<List<TagsModel>?> fetchVideoTagsByClassify(
      {required int classifyId, int? mark, bool? hot}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/getTags',
        queryMap: {'classifyId': classifyId, 'mark': mark, 'hot': hot},
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取视频/动漫标签列表
  Future<List<TagsModel>?> fetchVideoTags(
      {int? mark, bool? hot, int? page, int? pageSize}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/getTags',
        queryMap: {
          'mark': mark,
          'hot': hot,
          'page': page,
          'pageSize': pageSize
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 榜单视频
  Future<List<VideoBaseModel>?> fetchVideoRankByClassify({
    required int classifyId,
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRankVideos',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询网黄
  Future<PornographyListResp?> fetchPornography({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'content/getPornographyList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PornographyListResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 短视频-关注
  Future<List<VideoBaseModel>?> fetchShortVideoFocusList({
    required int page,
    required int pageSize,
  }) =>
      _fetchShortVideo(
        page: page,
        pageSize: pageSize,
        recommend: false,
      );

  // 短视频-推荐
  Future<List<VideoBaseModel>?> fetchShortVideoRecommend({
    required int page,
    required int pageSize,
    bool? refresh,
  }) =>
      _fetchShortVideo(
          page: page, pageSize: pageSize, recommend: true, refresh: refresh);

  // 短视频
  Future<List<VideoBaseModel>?> _fetchShortVideo({
    required int page,
    required int pageSize,
    bool? recommend,
    bool? refresh,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryBrushVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          //排序：1-关注 2-推荐
          'sortType': recommend == true ? 2 : 1,
          "refresh": refresh,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchVideoHouse({
    required int page,
    required int pageSize,
    int? sortMark,
    int? videoType,
    String? tagsTitle,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoHouse',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortMark': sortMark,
          'videoType': videoType,
          'tagsTitle': tagsTitle,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///查询分类视频
  Future<List<VideoBaseModel>?> fetchVideoByClassify({
    required String classifyTitle,
    required int page,
    required int pageSize,

    ///1-最新 2-本周最热 3-最多观看 4-推荐
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyTitle': classifyTitle,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///筛选条件查询视频
  Future<List<VideoBaseModel>?> fetchVideoByCondition({
    required int page,
    required int pageSize,
    required int classifyId,
    int? sortType,
    List<int>? tagsId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
          'tagsId': tagsId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///首页公告
  ///[prompt] true 不是首页，false 首页
  Future<List<HomeAnnModle>> fetchHomeAnnList({
    bool prompt = false,
  }) async {
    try {
      final resp = await httpInstance.get<HomeAnnModle>(
        url: 'sys/homeAnnList',
        queryMap: {'prompt': prompt},
        complete: HomeAnnModle.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<AttentionUserVideosResp?> fetchAttentionUserVideo({
    required int page,
    required int pageSize,
    VideoSortType? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/attentionUserVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: AttentionUserVideosResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 标签列表
  Future<List<TagsModel>?> fetchTagsList({int? parentId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tagsList',
        queryMap: {
          'parentId': parentId,
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 我的分类列表
  Future<List<ClassifyModel>?> fetchMyClassifyList() async {
    try {
      final resp = await httpInstance.get(
        url: 'video/userClassifyList',
      );

      if (resp != null &&
          resp is Map &&
          resp["data"] != null &&
          resp["data"] is List) {
        List<String> arr = List<String>.from(resp["data"]);
        final items = arr
            .map((e) => ClassifyModel.fromJson({"classifyTitle": e}))
            .toList();
        return items;
      }
    } catch (e) {
      return null;
    }
  }

  ///所有分类
  Future<List<ClassifyModel>?> fetchAllClassifyList({
    ///1-全部热门分类 2-首页导航栏
    required int sign,

    ///分类类型：1-首页 2-暗网
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/classifyList',
        queryMap: {
          "sign": sign,
          "type": type,
        },
      );
      if (resp != null &&
          resp is Map &&
          resp["data"] != null &&
          resp["data"] is List) {
        List<String> arr = List<String>.from(resp["data"]);
        final items = arr
            .map((e) => ClassifyModel.fromJson({"classifyTitle": e}))
            .toList();
        return items;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<List<CheckinGiftList>?> getDailyCircles() async {
    try {
      final resp = await httpInstance.get(
        url: 'dailyFitUser/circles',
        queryMap: {},
        complete: CheckinGiftList.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<DailyFitUserCircles?> getBaseUserReward() async {
    try {
      final resp = await httpInstance.post(
        url: 'dailyFitUser/base/UserReward',
        complete: DailyFitUserCircles.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///保存分类
  Future<bool> saveCustomClassify(List<ClassifyModel> list) async {
    try {
      final resp = await httpInstance.post(
        url: 'video/add/customizeClassify',
        body: {
          "classifyTitles": list.map((e) => e.classifyTitle).toList(),
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<VideoInfoModel>?> getVideoRanking(int cycleType) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getVideoRanking',
        queryMap: {
          'cycleType': cycleType,
        },
        complete: VideoInfoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoInfoModel>?> queryVideoByNewClassify({
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryVideoByNewClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: VideoInfoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 为你推荐-首页
  Future<List<VideoInfoModel>?> getVideoRecommendedForYouInHome(
          {required int page, required int pageSize}) =>
      _getVideoRecommendedForYou(page: page, pageSize: pageSize, sign: 1);

  // 为你推荐-更多
  Future<List<VideoInfoModel>?> getVideoRecommendedForYouInList(
          {required int page, required int pageSize}) =>
      _getVideoRecommendedForYou(page: page, pageSize: pageSize, sign: 2);

  // 为你推荐-新版
  Future<List<VideoInfoModel>?> _getVideoRecommendedForYou({
    required int sign,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRecommendedForYou',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sign': sign,
        },
        complete: VideoInfoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoInfoModel>?> getVideoByType({
    required int page,
    required int pageSize,
    required int sortType, // 1-人气 2-最新 3-收藏 4-购买 5-全部
    required int videoType, //0-普通视频 1-VIP视频 2-付费视频
    int mark = 2, //1-视频 2-动漫
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryVideoList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
          'videoType': videoType,
          'mark': mark,
        },
        complete: VideoInfoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> getVideoBySearchType({
    required int videoType, //0-普通视频 1-VIP视频 2-付费视频
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryVideoList',
        queryMap: {
          'page': 1,
          'pageSize': 50,
          'sortType': 5,
          'videoType': videoType,
          'mark': 1,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询动漫——分类、标签、专题
  Future<List<VideoInfoModel>> queryCartoonList({
    required int page,
    required int pageSize,
    String? classifyTitle,
    String? tagsTitle,
    int? zoneId,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryCartoonList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyTitle': classifyTitle,
          'tagsTitle': tagsTitle,
          'zoneId': zoneId,
          'sortType': sortType,
        },
        complete: VideoInfoModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 查询动漫——分类、标签、专题
  Future<List<VideoBaseModel>> queryCartoonListByTag({
    required int page,
    required int pageSize,
    String? classifyTitle,
    String? tagsTitle,
    int? zoneId,
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryCartoonList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyTitle': classifyTitle,
          'tagsTitle': tagsTitle,
          'zoneId': zoneId,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取弹幕
  Future<List<BarrageModel>> fetchBarrageListByVideoId(
      {required int videoId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/barrageList',
        queryMap: {
          'page': 1,
          'pageSize': 100,
          'videoId': videoId,
        },
        complete: BarrageModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  ///添加弹幕
  Future<bool> sendBarrage(
      {required String content, required int videoId}) async {
    try {
      await httpInstance.post(
          url: 'video/saveBarrage',
          body: {'content': content, 'videoId': videoId});
      return true;
    } catch (e) {
      return false;
    }
  }
}

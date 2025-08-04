/*
 * @Author: wdz
 * @Date: 2025-06-30 16:23:14
 * @LastEditTime: 2025-06-30 17:07:23
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/http/api/api_search.dart
 */
/*
 * @Author: momomo1123
 * @Date: 2025-04-17 15:09:31
 * @Description: 
 * @FilePath: /years_old_16/lib/http/api/api_activity.dart
 */
part of 'api.dart';

extension SearchApi on _Api {
  /// 热门搜索
  Future<List<ClassifyHotModel>> getHotSearchKey() async {
    try {
      final resp = await httpInstance.get<ClassifyHotModel>(
        url: 'search/hotSearchWord',
        complete: ClassifyHotModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 滚动标题
  Future<List<SearchTitleModel>> getScrollTitleList() async {
    try {
      final resp = await httpInstance.get<SearchTitleModel>(
        url: 'search/getScrollTitleList',
        complete: SearchTitleModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 热点
  Future<List<SearchHotSpotModel>> getHorSpot() async {
    try {
      final resp = await httpInstance.get<SearchHotSpotModel>(
        url: 'search/hotspot',
        complete: SearchHotSpotModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 关键词搜索
  ///sortMark 排序：0-综合排序 1-最新发布 2-最多观看 3-最多点赞 4-最多收藏 5-最多购买
  Future<SearchResultModel?> searchKey({
    required int searchType,
    required String searchWord,
    required int page,
    required int pageSize,
    String classifyTitle = "",
    int startPlayTime = -1,
    int endPlayTime = -1,
    //小说类型：1、文字小说 2、音频小说 (只有小说查询使用)
    int? fictionType,
    int? sortMark,
  }) async {
    Map<String, dynamic> map = {
      'searchWord': searchWord,
      'searchType': searchType,
      'pageSize': pageSize,
      'page': page,
      'fictionType': fictionType,
    };
    if (classifyTitle.isNotEmpty) {
      map["classifyTitle"] = classifyTitle;
    }
    if (sortMark != -1) {
      map["sortMark"] = sortMark;
    }

    if (startPlayTime != -1) {
      map["startPlayTime"] = startPlayTime;
    }

    if (endPlayTime != -1) {
      map["endPlayTime"] = endPlayTime;
    }

    try {
      final resp = await httpInstance.get<SearchResultModel>(
        url: 'search/keyWord',
        queryMap: map,
        complete: SearchResultModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  /// 搜索页面底部视频
  Future<List<VideoBaseModel>?> fetchSearchBottomVideos() async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'search/hotspot',
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}

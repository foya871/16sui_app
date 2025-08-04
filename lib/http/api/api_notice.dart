/*
 * @Author: momomo1123
 * @Date: 2025-04-17 15:09:31
 * @Description: 
 * @FilePath: /years_old_16/lib/http/api/api_activity.dart
 */
part of 'api.dart';

extension ApiNotice on _Api {
  /// 分类列表(消息类型: 1-公告 4-我的互动 6-获赞)
  Future<List<NoticeModel>> getNoticeList({
    required NoticeType informationType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<NoticeModel>(
        url: 'information/noticeList',
        queryMap: {
          'informationType': informationType.type,
          'page': page,
          'pageSize': pageSize,
        },
        complete: NoticeModel.fromJson,
      );
      Get.find<NoticeService>().updateNoticeNum(page == 1);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取通知数量
  Future<NoticeNumModel?> getNoticeNum() async {
    try {
      final resp = await httpInstance.get<NoticeNumModel>(
        url: 'information/msgNoticeNum',
        complete: NoticeNumModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}

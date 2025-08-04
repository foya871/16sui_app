/*
 * @Author: momomo1123
 * @Date: 2025-04-17 15:09:31
 * @Description: 
 * @FilePath: /years_old_16/lib/http/api/api_activity.dart
 */
part of 'api.dart';

extension ApiApplication on _Api {
  /// 合作伙伴分类列表
  Future<List<ApplicationClassifyModel>> fetchApplicationClassifyList() async {
    try {
      final resp = await httpInstance.get<ApplicationClassifyModel>(
        url: 'sys/classifyList',
        complete: ApplicationClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取合作伙伴列表
  Future<List<ApplicationPartnerChildModel>> fetchPartnerByClassifyId({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ApplicationPartnerChildModel>(
        url: 'sys/partner/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ApplicationPartnerChildModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 合作伙伴点击上报
  Future<void> clickReport({required String id}) async {
    try {
      final resp = await httpInstance.post<ApplicationClassifyModel>(
        url: 'sys/partner/click/report',
        body: {'id': id},
      );
      return resp ?? [];
    } catch (e) {
      return;
    }
  }

  /// 获取商务合作
  Future<String> getContact() async {
    try {
      final resp = await httpInstance.get<OfficialCommunityModel>(
        url: 'sys/group/list',
        complete: OfficialCommunityModel.fromJson
      );
      final match = (resp as List)
          .whereType<OfficialCommunityModel?>()
          .firstWhere((item) => item?.type == 2, orElse: () => null);
      return match?.link??"" ;
    } catch (e) {
      return "";
    }
  }
}

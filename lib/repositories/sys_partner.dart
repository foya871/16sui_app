/*
 * @Author: wangdazhuang
 * @Date: 2025-02-18 21:00:57
 * @LastEditTime: 2025-03-14 16:12:42
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /years_old_16/lib/repositories/sys_partner.dart
 */
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/sys_partner_cell_model/sys_partner_cell_model.dart';

abstract class SignInRepository {
  Future<List<SysPartnerCellModel>?> fetchPartnerList(int stationId);

  Future<void> fetchClickReport(String id);
}

class SignInRepositoryImpl implements SignInRepository {
  @override
  Future<List<SysPartnerCellModel>?> fetchPartnerList(int stationId) async {
    return await httpInstance.get(
        url: "sys/partner/list",
        complete: SysPartnerCellModel.fromJson,
        queryMap: {
          "stationId": stationId,
        });
  }

  @override
  Future<void> fetchClickReport(String id) async {
    return await httpInstance.post(url: "sys/partner/click/report", body: {
      "id": id,
    });
  }
}

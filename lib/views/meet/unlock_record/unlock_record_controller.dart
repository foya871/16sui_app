/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-21 20:01:44
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-03-22 11:50:20
 * @FilePath: /dou_yin_jie_mi_app/lib/views/same_city/unlock_record/unlock_record_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/meet/unlock_record_model.dart';

class UnlockRecordController extends GetxController {
  var records = <UnlockRecordModel>[].obs;
  int page = 0;

  EasyRefreshController refreshController = EasyRefreshController();

  fetchReocrds(bool isRefresh) async {
    if (isRefresh) {
      page = 1;
    }
    final resp = await Api.fetchUnlockRecords(page);
    if (resp != null) {
      if (isRefresh) {
        records.value = resp;
      } else {
        records.addAll(resp);
      }
      page++;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchReocrds(true);
  }
}

/*
 * @Author: wdz
 * @Date: 2025-06-03 09:25:07
 * @LastEditTime: 2025-06-03 20:07:23
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/application_activity/application_child_controller.dart
 */
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/application/application_partner_child_model.dart';

import '../../utils/ad_jump.dart';

class ApplicationChildPageController extends GetxController {
  late final int tabIndex;
  late final int classifyId;
  final int _pageSize = 100;

  final RxList<ApplicationPartnerChildModel> list =
      <ApplicationPartnerChildModel>[].obs;

  ApplicationChildPageController(this.tabIndex, this.classifyId);

  void clickReport(String id, String link) async {
    jumpExternalAddress(link, null);
    // FirebaseUtils().sendEvent(
    //   eventName: FirebaseEvent.click,
    //   pageName: FirebaseEventPage.adJump,
    //   parameters: {'adId': id, 'link': link},
    // );
    Api.clickReport(id: id);
  }

  @override
  void onReady() {
    super.onReady();
    requestList();
  }

  void requestList() async {
    list.value = await Api.fetchPartnerByClassifyId(
      classifyId: classifyId,
      page: 1,
      pageSize: _pageSize,
    );
  }
}

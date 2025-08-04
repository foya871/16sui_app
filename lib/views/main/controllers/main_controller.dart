/*
 * @Author: wdz
 * @Date: 2025-06-04 11:06:01
 * @LastEditTime: 2025-06-28 16:39:09
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/main/controllers/main_controller.dart
 */
import 'package:get/get.dart';
import 'package:years_old_16/services/app_service.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/services/user_service.dart';

import '../../../components/announcement/announcement.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/mine/service_model.dart';
import '../../../services/notice_service.dart';
import '../../../utils/logger.dart';
import '../../../zim/im_service.dart';

class MainController extends GetxController {
  final userService = Get.find<UserService>();
  final noticeService = Get.find<NoticeService>();
  static const homeIndex = 0;
  static const community = 1;
  static const live = 2;
  static const forbidden = 3;
  static const ai = 4;
  static const mine = 5;

  var showRightAd = true.obs;
  var showBottomAd = true.obs;

  final currentIndex = 0.obs;
  DateTime? lastPressedAt; //上次点击时间

  final Map<int, AppEvent> _tabEvents = {
    0: AppEvent.bottom_16,
    1: AppEvent.bottom_sq,
    2: AppEvent.bottom_zb,
    3: AppEvent.bottom_lld,
    4: AppEvent.bottom_yy,
    5: AppEvent.bottom_wd,
  };

  final List<(String, String, String, bool)> mainTabs = [
    ('16岁', AppImagePath.tabbar_t1, AppImagePath.tabbar_t1_y, false),
    ('社区', AppImagePath.tabbar_t2, AppImagePath.tabbar_t2_y, false),
    ('Hi漫', AppImagePath.tabbar_t3, AppImagePath.tabbar_t3_y, false),
    ('萝莉岛', AppImagePath.tabbar_t4, AppImagePath.tabbar_t4_y, false),
    ('脱衣', AppImagePath.tabbar_t5, AppImagePath.tabbar_t5_y, false),
    ('我的', AppImagePath.tabbar_t6, AppImagePath.tabbar_t6_y, true),
  ];

  void changeToAi() => changeMainTabIndex(ai);

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      final event = _tabEvents[i];
      logger.d('tab click event >>> $event index: $i');
      if (event != null) Api.reportAppEvent(event: event);

      currentIndex.value = i;
      if (Get.find<AppService>().hasForbidden) {
        ///个人中心或者是禁区
        if (i == forbidden) {
          userService.updateAll();
        }
      }

      ///个人中心
      if (i == mine || i == ai) {
        userService.updateAll();
      }
    }
  }

  ///存储在线客服地址
  void _fetchOnLineApi() async {
    try {
      ServiceModel? resp = await httpInstance.get(
        url: 'news/customer/sign',
        complete: ServiceModel.fromJson,
      );
      if (resp == null) return;
      Get.find<StorageService>().setOneLineApI(resp.signUrl ?? '');
    } catch (_) {}
  }

  ///更新用户信息
  void _updateAll() async {
    Get.find<UserService>().updateAll();
  }

  @override
  void onInit() {
    ///写代码时候老是弹 节约时间就先debugmode屏蔽
    // if (!kDebugMode)
    showAllEntranceAds();
    _fetchOnLineApi();
    Api.fetchAILink();
    _updateAll();
    Api.reportAppEvent(event: AppEvent.home_complete);
    super.onInit();
  }

  @override
  void onReady() {
    Get.find<ImService>().connectIM();
    super.onReady();
  }
}

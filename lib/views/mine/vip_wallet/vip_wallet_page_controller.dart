import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/pay/model/gold_model.dart';
import '../../../components/pay/model/recharge_type_model.dart';
import '../../../components/pay/model/vip_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/timer_utils.dart';
import '../../../utils/utils.dart';

class VipWalletPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: "会员中心"),
    Tab(text: "金币充值"),
  ];
  var tabIndex = 0.obs;

  RxList<VipModel> vipList = <VipModel>[].obs;
  Rx<VipModel> currentVipCard = VipModel().obs;
  RxList<RightsDesc> currentRightsDesc = <RightsDesc>[].obs;
  var mCurrentVipPayType = RechargeTypeModel.empty();

  RxList<GoldModel> goldList = <GoldModel>[].obs;
  Rx<GoldModel> currentGoldCard = GoldModel().obs;
  var mCurrentGoldPayType = RechargeTypeModel.empty();
  RxMap<int, String> countdowns = <int, String>{}.obs;

  @override
  void onInit() {
    tabIndex.value = Get.arguments ?? 0;
    tabController = TabController(
        length: tabs.length, vsync: this, initialIndex: tabIndex.value);
    tabController.addFastListener((index) {
      tabIndex.value = tabController.index;
    });
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _getVipGoldData();
    userService.updateAll();
  }

  _getVipGoldData() async {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        vipList.assignAll(response.vipCardList ?? []);
        if (vipList.isNotEmpty) {
          currentVipCard.value = vipList.first;
          currentRightsDesc.assignAll(currentVipCard.value.desc ?? []);
          startTimer();
        }
        goldList.assignAll(response.goldVipList ?? []);
        if (goldList.isNotEmpty) {
          currentGoldCard.value = goldList.first;
        }
      }
    });
  }
  startTimer() {
    for (int i = 0; i < vipList.length; i++) {
      var item = vipList[i];
      var expiredTimeInSeconds = (item.expiredTime ?? 0) / 1000; // 将毫秒转换为秒

      if (expiredTimeInSeconds <= 0) continue;

      TimerUtils.instance.startTimer(
        taskId: "vip_$i",
        intervalSeconds: 1,
        totalSeconds: expiredTimeInSeconds.toInt(),
        startImmediately: true,
        isCountdown: true,
        resetIfExists: true,
        onTimerTick: (elapsedSeconds) {
          String formattedTime = Utils.convertSeconds(elapsedSeconds);
          countdowns[i] = formattedTime;
        },
        onTimerFinish: () {
          countdowns[i] = '';
          _getVipGoldData();
        },
      );
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}

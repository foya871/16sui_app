import 'package:get/get.dart';
import 'package:marqueer/marqueer.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/mine/check_in_daily_benefits_model.dart';
import 'package:years_old_16/model/mine/check_in_gift_model.dart';
import 'package:years_old_16/model/mine/lottery_info_model.dart';
import 'package:years_old_16/model/mine/lottery_model.dart';
import 'package:years_old_16/model/mine/winning_model.dart';
import 'package:years_old_16/utils/logger.dart';

import '../../../routes/routes.dart';

class LotteryPageController extends GetxController {
  RxList<LotteryModel> wheels = <LotteryModel>[].obs;
  Rx<LotteryInfoModel> lotteryInfo = LotteryInfoModel().obs;
  RxList<WinningModel> winnings = <WinningModel>[].obs;

  bool isSpinning = true;

  RxList<CheckInDailyBenefitsModel> welfareMissions =
      <CheckInDailyBenefitsModel>[].obs;
  RxList<CheckInDailyBenefitsModel> newbieMission =
      <CheckInDailyBenefitsModel>[].obs;

  @override
  void onReady() {
    logger.d('LotteryPageController onReady');
    getRoulettePrizes();
    getDailyBenefitsData();
    super.onReady();
    getWinningRecord();
  }

  ///获取抽奖信息
  getLotteryInfo() {
    Api.getLotteryInfo().then((value) {
      if (value != null) {
        lotteryInfo.value = value;
        isSpinning = false;
      }
    });
  }

  ///获取抽奖奖品列表
  getRoulettePrizes() {
    Api.getRoulettePrizes().then((value) {
      if (value.isNotEmpty) {
        wheels.clear();
        wheels.assignAll(value);
        getLotteryInfo();
      }
    });
  }

  ///获取中奖记录
  getWinningRecord() {
    Api.getWinningRecord(type: 1, page: 1, pageSize: 50).then((value) {
      if (value.isNotEmpty) {
        winnings.value = value;
      }
    });
  }

  startSpin() async {
    if (isSpinning) return;
    isSpinning = true;
    final response = await Api.startLottery();
    if (response == null) {
      showToast('网络异常,请稍后再试');
      isSpinning = false;
      return 0;
    }
    int index = wheels.indexWhere((element) => element.id == response.id);
    isSpinning = false;
    getLotteryInfo();
    return index;
  }

  ///获取福利任务
  getDailyBenefitsData() {
    Api.getDailyBenefits().then((response) {
      if (response.isNotEmpty) {
        for (var item in response) {
          if (item.dailyBenefitType == 1) {
            welfareMissions.add(item);
          } else {
            newbieMission.add(item);
          }
        }
      }
    });
  }

  String getGiftToString(List<CheckInGiftModel> gift) {
    if (gift.isEmpty) {
      return "";
    }
    StringBuffer sb = StringBuffer();
    for (var element in gift) {
      sb.write("${element.giftName}*${element.giftNum}\t");
    }
    return sb.toString().trim();
  }

  void onClickTaskItem(String name) {
    switch (name) {
      case '':
        break;
      case '绑定手机号':
        Get.toNamed(Routes.mineBindPhone, arguments: '绑定手机号');
        break;
      case '编辑资料提升异性缘':
        Get.toNamed(Routes.mineEdit);
        break;
      default:
        showToast('快去完成吧');
        break;
    }
  }
}

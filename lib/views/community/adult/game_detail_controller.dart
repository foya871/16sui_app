/*
 * @Author: wdz
 * @Date: 2025-07-01 13:40:35
 * @LastEditTime: 2025-07-03 20:51:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/views/community/adult/game_detail_controller.dart
 */
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/loading/loading_view.dart';
import 'package:years_old_16/http/service/base_repsponse_model.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/extension.dart';
import '../../../components/diolog/dialog.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_code.dart';
import '../../../http/service/api_service.dart';
import '../../../model/adult/gamedetailmodel.dart';
import '../../../services/user_service.dart';
import '../../../utils/enum.dart';

class GameDetailController extends GetxController {
  int gameId = 0;
  var detail = Gamedetailmodel.fromJson({}).obs;
  RxBool isCollected = false.obs; // 初始状态：未收藏
  Future<void> initDetail() async {
    final result = await Api.fetchGameDetailById(videoId: gameId);
    if (result != null) {
      detail.value = result;
      isCollected.value = detail.value.isFavorite!;
      price.value = (detail.value.priceGold ?? 0.0).toDouble();
      var gold = (detail.value.priceGold ?? 0.0).toDouble();
      var finalPrice = '$gold';
      if (discount != 0.0) {
        double discountedPrice = gold * discount;
        double roundedPrice =
            double.parse(discountedPrice.toStringAsShort(2, RoundingMode.ceil));
        finalPrice = roundedPrice.toStringAsShort(2, RoundingMode.ceil);
      }
      disPrice.value = double.tryParse(finalPrice) ?? 0.0;
      detail.refresh();
    }
  }

  var hasDisCount = false.obs;
  double get discount => Get.find<UserService>().user.vipGoldVideoDis ?? 0.0;
  var price = 0.0.obs;
  var disPrice = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    hasDisCount.value = discount > 0;

    gameId = int.tryParse(Get.parameters['gameId'] ?? '') ?? 0;
  }

  toggleCollect() {
    isCollected.value = !isCollected.value; // 切换收藏状态
    communityPraise(gameId, isCollected.value ? 1 : 0);
  }

  ///游戏购买
  Future<Gamedetailmodel?> fetchBuyGame({required int gameId}) async {
    try {
      final resp = await httpInstance.post<Gamedetailmodel>(
          url: "adultgame/buyGame",
          complete: Gamedetailmodel.fromJson,
          body: {"gameId": gameId});
      return resp;
    } catch (_) {
      if (_ is BaseRespModel) {
        if (_.code == ApiCode.goldLack) {
          ///
          DialogUtils.showVipDialog(VipDialogType.goldNotGameEnough,
              goldNum: '${price.value}');
        }
      }
      return null;
    }
  }

  ///收藏游戏
  Future communityPraise(int gameId, int type) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.fetchFavoriteGame(
            gameId: gameId,
            type: type,
          );
        });
  }

  ///解锁游戏
  Future<void> unLockGame() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await fetchBuyGame(gameId: gameId);
        });
    if (result != null) {
      showToast("解锁成功");
      initDetail();
    }
  }

  @override
  void onReady() {
    super.onReady();
    gameId = int.tryParse(Get.parameters['gameId'] ?? '') ?? 0;
    initDetail();
  }
}

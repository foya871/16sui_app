import 'package:flutter/material.dart';
import 'package:flutter_udid/flutter_udid.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/swipe_cards/swipe_controller.dart';
import 'package:years_old_16/components/swipe_cards/swipe_info.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/meet/meet_user_list_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/meet/view/card_view.dart';
import 'package:years_old_16/views/meet/view/meet_ad_view.dart';

import '../../components/ad/ad_enum.dart';
import '../../components/ad/ad_info_model.dart';
import '../../components/ad/ad_utils.dart';

class MeetController extends GetxController {
  late SwipeController cardsController;
  var userList = <dynamic>[].obs;

  List<Widget> cardList = [];

  Rx<MeetUserListModel?> currentUser = Rx(null);

  Rx<String?> city = Rx(null);
  final autoJump2Detail = false.obs;
  final Rx<AdInfoModel?> ad = Rx(null);
  final showAd = true.obs;

  getAd() {
    final ad = AdUtils().getAdInfo(AdApiType.FLOATING_ICON_BOTTOM_RIGHT);
    this.ad.value = ad;
  }

  fetchUserList() async {
    try {
      final list = await Api.fetchMeetUserListByCityName(city.value ?? "");
      if (list == null) {
        return;
      }
      userList.value = getAndInsertAdsIntoUserList(list);
      cardsController.reset(generateCardsView());
      currentUser.value = userList.first;
    } catch (e) {
      logger.i(e);
    }
  }

  List<dynamic> insertAdIntoUserList<T>(
      List<dynamic> list, AdInfoModel? ad, int insertGap) {
    if (insertGap == 0) {
      insertGap = 5;
    }

    List<dynamic> result = [];
    int count = 0;

    for (var a in list) {
      result.add(a);
      count++;
      if (count == insertGap) {
        result.add(ad);
        count = 0;
      }
    }

    return result;
  }

  List getAndInsertAdsIntoUserList(List list) {
    final ad = AdUtils().getAdInfo(AdApiType.INSERT_IMAGE);
    if (ad == null) {
      return list;
    }
    var insertGap = AdUtils().getInsertInterval(AdApiType.INSERT_IMAGE);
    insertGap = insertGap == 0 ? 5 : insertGap;
    final result = insertAdIntoUserList(list, ad, insertGap);
    return result;
  }

  networkForUnlikeUser(String id) async {
    await Api.setMeetUserUnlikeId(id);
    cardsController.exitLeft();
  }

  networkForUnlockUser(int id, int payType) async {
    try {
      final contact = await Api.setMeetUserUnlock(id, payType);
      logger.i(contact);
      if (contact != null) {
        for (var user in userList) {
          if (user is MeetUserListModel) {
            if (user.meetUserId == id) {
              user.unlocked = true;
              if (currentUser.value?.meetUserId == id) {
                currentUser.value?.unlocked = true;
                currentUser.refresh();
              }
            }
          }
        }
        // Get.toMeetDetail(meetUserId: currentUser.value!.meetUserId!);
      }
    } catch (e) {
      logger.e(e);
    }
  }

  bool confirmUnlockUser(MeetUserListModel model, int payType) {
    if (model.unlockGold == null) {
      return false;
    }
    if (model.unlockGold == 0) {
      networkForUnlockUser(model.meetUserId!, payType);
    } else {
      final userService = Get.find<UserService>();
      final canUnlock = userService.checkGold(model.unlockGold!);
      if (canUnlock) {
        networkForUnlockUser(model.meetUserId!, payType);
      } else {
        return false;
      }
    }
    return true;
  }

  List<Widget> generateCardsView() {
    return userList.map((item) {
      if (item is MeetUserListModel) {
        return CardView(
          key: ValueKey(item.meetUserId ?? FlutterUdid.udid),
          model: item,
          filteredCityAction: (city) {
            this.city.value = city;
            fetchUserList();
          },
        );
      } else {
        return MeetAdView(info: item);
      }
    }).toList();
  }

  cardChanged(SwipeInfo info) {
    final current = userList[info.cardIndex];
    if (current is MeetUserListModel) {
      currentUser.value = userList[info.cardIndex];
    } else {
      currentUser.value = null;
    }
  }

  @override
  void onInit() {
    super.onInit();
    getAd();
    cardsController = SwipeController(cardList);
    cardsController.onChanged = cardChanged;
    fetchUserList();
  }
}

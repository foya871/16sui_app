/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-03-22 21:27:16
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-06-30 15:31:23
 * @FilePath: /dou_yin_jie_mi_app/lib/views/meet/meet_detail/meet_detail_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/model/meet/meet_send_commet_mode.dart';
import 'package:years_old_16/model/meet/meet_user_detail_model.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/community/comics/comment/debounce_click.dart';

class MeetDetailController extends GetxController {
  late int meetUserId;

  final PageController pageController = PageController();
  final imageIndex = 0.obs;
  final debounceClick = DebounceClick(milliseconds: 1000);

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('快来说说你的感想吧');

  var sendComment = MeetSendCommentModel(
    content: '',
    img: '',
    meetUserId: 0,
    parentId: 0,
    topId: 0,
  );

  Rx<MeetUserDetailModel?> user = Rx(null);

  bool isLoading = false;

  fetchUserInfo() async {
    final info = await Api.fetchMeetUserDetailById(meetUserId);
    user.value = info;
  }

  networkForUnlockUser(int id, int payType) async {
    final result = await Api.setMeetUserUnlock(id, payType);
    if (result != null) {
      showToast("解锁成功");
      user.value = user.value?.copyWith(contactDtl: result);
      fetchUserInfo();
    }
  }

  bool confirmUnlockUser(MeetUserDetailModel model, int payType) {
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

  networkForLikeOrUnlike(bool isLike) async {
    final result = await Api.setMeetUserLikeOrUnlike(meetUserId, isLike);
    if (result) {
      user.value = user.value?.copyWith(favorites: isLike);
    }
  }

  @override
  void onInit() async {
    super.onInit();
    meetUserId = Get.arguments["meetUserId"];
    fetchUserInfo();
  }

  @override
  void onClose() {
    debounceClick.dispose();
    showComm.dispose();
    focusNode.dispose();
    defaultText.dispose();
    commTextController.dispose();
    super.onClose();
  }
}

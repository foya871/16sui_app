import 'package:get/get.dart';
import 'package:years_old_16/components/easy_toast.dart';
import 'package:years_old_16/event_bus/event_bus.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/views/mine/message/message_detail/message_detail_controller.dart';
import 'package:years_old_16/zim/im_enum.dart';
import 'package:years_old_16/zim/im_storage_service.dart';

class MessageSettingController extends GetxController {
  late int conversationId;
  final service = Get.find<ImStorageService>();
  var focusValue = false.obs;

  focusAction() {
    Api.followOrUnfollow(
      toUserId: conversationId,
      isAttention: focusValue.value,
    ).then((value) {
      if (value) {
        focusValue.value = !focusValue.value;
        Get.find<MessageDetailPageController>().focusValue.value =
            focusValue.value;
      }
    });
  }

  /// 清除消息
  clearMessage({bool clearConversation = false}) {
    EventBusInst.fire(ClearMessageEvent(conversationId, clearConversation));
    if (clearConversation) {
      /// 回到对话界面
      Get.untilNamed(Routes.mineMessageCenter);
    }
    EasyToast.show('清除成功');
  }

  @override
  void onInit() {
    conversationId = Get.arguments?[IMMessageParamEnum.CONVERSATION_ID] ?? 0;
    focusValue.value = Get.find<MessageDetailPageController>().focusValue.value;
    super.onInit();
  }
}

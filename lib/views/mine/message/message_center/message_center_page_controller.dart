import 'dart:async';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:years_old_16/event_bus/event_bus.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/notice_service.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/zim/im_service.dart';
import 'package:years_old_16/zim/im_storage_service.dart';

import '../../../../utils/ad_jump.dart';
import '../../../../zim/im_conversation_model.dart';

class MessageCenterPageController extends GetxController {
  late StreamSubscription<ClearMessageEvent> _subscription;
  final conversationList = <IMConversationModel>[].obs;
  final service = Get.find<ImStorageService>();


  var noticeService = Get.find<NoticeService>();

  @override
  void onInit() {
    super.onInit();
    //防止进入后删除消息，再点击toast
    toastification.dismissAll(delayForAnimation: false);
    loadConversationList();

    /// 监听删除消息
    _subscription = EventBusInst.listen<ClearMessageEvent>((event) {
      int conversationId = event.conversationId;
      int index = conversationList.indexWhere(
          (conversation) => conversation.conversationId == conversationId);
      if (index >= 0) {
        deleteConversationAtIndex(index,
            deleteConversation: event.clearConversation);
      }
    });
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }

  /// 客服
  void toCustomerAction() => kOnLineService();

  // 互动
  void toInteraction() => Get.toNamed(Routes.mineInteraction);

  //获赞
  void toPraiseMe() => Get.toNamed(Routes.minePraiseMe);

  //我的话题
  void toMyTopic() => Get.toNamed(Routes.mineTopic);

  //公告
  void toNotice() => Get.toNamed(Routes.mineNotice);

  /// 所有已读
  void clearMessage() async {
    await service.clearAllUnread();
    loadConversationList();
  }

  /// 顶部操作
  void operateAtIndex(int index) {
    switch (index) {
      case 0:
        toNotice();
        break;
      case 1:
        toInteraction();
        break;
      case 2:
        toPraiseMe();
        break;
      case 3:
        toMyTopic();
        break;
    }
  }

  /// 加载会话列表
  void loadConversationList() {
    final conversations = service.getAllConversations();
    logger.d("${ImService.TAG}conversations $conversations");
    conversationList.assignAll(conversations);
    conversationList.refresh();
  }

  /// 移除会话
  void deleteConversationAtIndex(int index,
      {bool deleteConversation = true}) async {
    int convId = conversationList[index].conversationId ?? 0;
    await service.deleteConversation(convId,
        deleteConversation: deleteConversation);
    if (deleteConversation) {
      conversationList.removeAt(index);
      conversationList.refresh();
    } else {
      var conversation = service.getConversation(convId);
      if (conversation != null) {
        conversationList[index] = conversation;
        conversationList.refresh();
      }
    }
  }

  ///跳转详情
  void toDetail(int conversationId) {
    Get.toMessageDetail(conversationId: conversationId);
  }

  /// 将某个会话标记为已读，并刷新该条会话记录
  Future<void> markConversationAsReadAndUpdate(int conversationId) async {
    await service.markAllAsRead(conversationId);
    final index =
        conversationList.indexWhere((e) => e.conversationId == conversationId);
    if (index != -1) {
      var conversation = service.getConversation(conversationId);
      if (conversation != null) {
        conversationList[index] = conversation;
        conversationList.refresh();
      }
    }
  }

  void onShow() {

  }
}

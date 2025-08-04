import 'dart:collection';
import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:years_old_16/event_bus/event_bus.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/http/api/api.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/views/mine/message/widget/vip_dialog.dart';
import 'package:years_old_16/zim/im_ext.dart';
import 'package:years_old_16/zim/im_service.dart';
import 'package:years_old_16/zim/im_storage_service.dart';

import '../../../../services/storage_service.dart';
import '../../../../zim/im_enum.dart';
import '../../../../zim/im_message_model.dart';

class MessageDetailPageController extends GetxController {
  late StreamSubscription<ClearMessageEvent> _subscription;

  late int conversationId;
  late IMMessageType conversationType;

  var showOpenVip = false.obs;
  var showFocus = false;
  var showMore = false;

  IMMessageType get messageType =>
      _isBot() ? IMMessageTypeEnum.CHAT : IMMessageTypeEnum.USER;

  final messageList = <IMMessageModel>[];
  final service = Get.find<ImStorageService>();
  final imService = Get.find<ImService>();
  final user = Get.find<UserService>();
  var title = "".obs;
  var avatar = "".obs;
  var focusValue = false.obs;
  var isFromUser = false;

  String get openVipText => _isBot() ? '开通会员解锁更多次数' : '开通会员解锁无限畅聊';

  String get inputText =>
      "每日免费${_isBot() ? (user.user.dailyAiChatNum ?? 0) : (user.user.dailyPrivateChatNum ?? 0)}条消息";

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final TextEditingController inputController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  void scrollToBottom() {
    scrollToBottomInter();
    Future.delayed(const Duration(milliseconds: 300), () {
      scrollToBottomInter();
    });
  }

  /// 获取用户信息
  getFollowStatus() async {
    final result = await Api.getFollowStatus(
      toUserId: conversationId,
    );
    focusValue.value = result;
  }

  void scrollToBottomInter() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  /// 发送消息
  void sendMessage() {
    if (inputController.text.isEmpty) {
      return;
    }
    imService.sendMessage(
        to: conversationId,
        content: inputController.text,
        type: messageType,
        canSend: () {
          inputController.text = "";
        });

    scrollToBottom();
  }

  ///关注
  void focusAction() {
    Api.followOrUnfollow(
      toUserId: conversationId,
      isAttention: focusValue.value,
    ).then((value) {
      if (value) {
        focusValue.value = !focusValue.value;
      }
    });
  }

  ///更多按钮
  void moreAction() {
    Get.toMessageSetting(conversationId: conversationId);
  }

  void toVip() {
    Get.toVip();
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    conversationId = args?[IMMessageParamEnum.CONVERSATION_ID] ?? 0;
    conversationType =
        args?[IMMessageParamEnum.CONVERSATION_TYPE] ?? IMMessageTypeEnum.USER;

    var list = service.getMessageListByConversationId(conversationId);

    // 初始化会话详情
    messageList.assignAll(list);
    //标记已读，并且刷新会话列表
    IMExt.refreshSingleConversation(conversationId);

    //设置UI信息
    setInfo();
    // 获取用户信息
    if (!_isBot()) {
      getFollowStatus();
    }
    _subscription = EventBusInst.listen<ClearMessageEvent>((event) {
      if (messageList.isNotEmpty) {
        listKey.currentState?.removeAllItems((context, animation) {
          return FadeTransition(opacity: animation, child: Container());
        });
      }
      messageList.clear();
    });
  }

  deleteMessage(String messageId, Function() deleteHandler) {
    int index = messageList.indexWhere((e) => e.messageId == messageId);
    listKey.currentState?.removeItem(index, (context, animation) {
      return FadeTransition(opacity: animation, child: Container());
    });
    messageList.removeWhere((e) => e.messageId == messageId);
    if (messageList.isNotEmpty) {
      /// 同步最后一条
      Get.find<ImStorageService>().updateConversation(messageList.last);
    }
    deleteHandler();
  }

  @override
  void onReady() {
    super.onReady();

    //这里maxScrollExtent无法跳到底部
    tryScrollToBottom();
    Future.delayed(const Duration(milliseconds: 50), tryScrollToBottom);
    Future.delayed(const Duration(milliseconds: 150), tryScrollToBottom);

    setBotFirstMessage();
  }

  //设置机器人自动打招呼
  void setBotFirstMessage() async {
    if (messageList.isEmpty) {
      if (_isBot()) {
        var firstMessage = imService.buildBotMessageEntity();
        await service.saveMessage(firstMessage);
        onReceiveMessage(firstMessage);
      }
    }
  }

  void tryScrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    _subscription.cancel();
    super.onClose();
  }

  ///设置对方属性
  setInfo() {
    var titleAndAvatar = IMExt.getConversationTitleAndAvatar(conversationId);
    title.value = titleAndAvatar[IMMessageParamEnum.TITLE] ?? "";
    avatar.value = titleAndAvatar[IMMessageParamEnum.AVATAR] ?? "";

    if (title.value.isEmpty) {
      ///对新用户发起私聊
      getUserInfo(conversationId);
    }

    showMore = !_isBot();
    showFocus = !_isBot();
    showOpenVip.value = !user.isVIP;
  }

  bool _isBot() {
    return conversationId == IMAIAttrEnum.ID;
  }

  Future getUserInfo(int userId) async {
    final result = await Api.getUserInfo(
      userId: userId,
    );

    title.value = result?.nickName ?? "";
    avatar.value = result?.logo ?? "";
  }

  /// 接收来自 IMService 的新消息（仅当前会话时调用）
  void onReceiveMessage(IMMessageModel model) {
    // 判断是否为当前会话的消息
    if (model.from == conversationId || model.to == conversationId) {
      insertMessage(model);
      IMExt.refreshSingleConversation(conversationId);
    }
  }

  void insertMessage(IMMessageModel message) {
    messageList.add(message);
    listKey.currentState?.insertItem(messageList.length - 1);

    Future.delayed(const Duration(milliseconds: 100), () {
      scrollToBottom();
    });
  }

  //页面显示时 判断下Vip状态
  void onShow() async {
    await user.updateAPIUserInfo();
    showOpenVip.value = !user.isVIP;
  }

  void toUserDetail(){
    if(!_isBot()){
      Get.toBloggerDetail(userId: conversationId);
    }
  }
}

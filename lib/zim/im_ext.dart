import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/event_bus/event_bus.dart';
import 'package:years_old_16/event_bus/events/events.dart';
import 'package:years_old_16/model/message/message_model.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/services/storage_service.dart';

import 'package:years_old_16/services/user_service.dart';
import 'package:years_old_16/zim/im_conversation_model.dart';
import 'package:years_old_16/zim/im_message_model.dart';
import 'package:intl/intl.dart';
import 'package:years_old_16/zim/im_storage_service.dart';

import '../views/mine/message/message_center/message_center_page_controller.dart';
import '../views/mine/message/message_detail/message_detail_controller.dart';
import '../views/mine/message/widget/vip_dialog.dart';
import 'im_enum.dart';

/// 逻辑和UI拓展封装
class IMExt {
  IMExt._();

  ///消息发送失败时，需要从会话列表里面删除
  static void deleteMessage(String messageId) {
    Get.find<ImStorageService>().deleteMessage(messageId);
    if (Get.isRegistered<MessageDetailPageController>()) {
      final detailController = Get.find<MessageDetailPageController>();
      detailController.deleteMessage(messageId, () {
        refreshConversationList();
      });
    }
  }

  ///展示消息不足或者点击充值时的弹框
  static void showVipDialog() {
    showDialog(
        context: Get.context!,
        builder: (context) {
          return VipDialog(clickHandler: (index) {
            if (index == 0) {
              /// 参与任务
              Get.toNamed(Routes.mineLottery);
            } else {
              /// 开通VIP
              Get.toVip();
            }
          });
        });
  }

  ///刷新所有会话
  static void refreshConversationList() {
    if (Get.isRegistered<MessageCenterPageController>()) {
      final listController = Get.find<MessageCenterPageController>();
      listController.loadConversationList();
    }
  }

  ///创建机器人
  static IMConversationModel createAiBotConversation() {
    return IMConversationModel(
        conversationId: IMAIAttrEnum.ID,
        lastMessage: "",
        lastTimestamp: null,
        unreadCount: 0,
        title: IMAIAttrEnum.NAME,
        avatar: IMAIAttrEnum.AVATAR);
  }

  /// 将某个会话标记为已读，并刷新该条会话记录
  static Future<void> refreshSingleConversation(int conversationId) async {
    Get.find<ImStorageService>().markAllAsRead(conversationId);
    if (Get.isRegistered<MessageCenterPageController>()) {
      final listController = Get.find<MessageCenterPageController>();
      listController.markConversationAsReadAndUpdate(conversationId);
    }
  }

  /// 刷新当前会话详情
  static void refreshCurrentConversation(IMMessageModel model) {
    // 如果是当前聊天对象，刷新详情和列表
    final controller = Get.isRegistered<MessageDetailPageController>()
        ? Get.find<MessageDetailPageController>()
        : null;
    controller?.onReceiveMessage(model);
  }

  /// 获取会话标题和头像（根据 userId 判断）
  static Map<String, String> getConversationTitleAndAvatar(int conversationId) {
    var storageService = Get.find<ImStorageService>();

    var conversation = storageService.getConversation(conversationId);

    return {
      IMMessageParamEnum.TITLE: conversation?.title ?? "",
      IMMessageParamEnum.AVATAR: conversation?.avatar ?? "",
    };
  }
}

extension MessageExt on IMMessageModel {
  /// 获取会话详情对方头像
  String get avatar {
    var user = Get.find<UserService>().user;

    if (to == user.userId) {
      return user.logo ?? "";
    } else {
      return fromInfo?.logo ?? "";
    }
  }

  /// 是否是自己发送的
  bool get isMe {
    return from == Get.find<UserService>().user.userId;
  }

  /// 展示时间
  String get showTime {
    if (timestamp == null) return '';
    final now = DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(timestamp!);
    final diff = now.difference(dt);

    // 获取今天凌晨 & 昨天凌晨时间
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (dt.isAfter(today)) {
      // 今天
      return DateFormat('HH:mm').format(dt);
    } else if (dt.isAfter(yesterday)) {
      // 昨天
      return '昨天 ${DateFormat('HH:mm').format(dt)}';
    } else if (now.year == dt.year && diff.inDays <= 365) {
      // 同一年，显示 MM-dd
      return DateFormat('MM-dd').format(dt);
    } else {
      // 超过一年
      return DateFormat('yyyy-MM-dd').format(dt);
    }
  }

  //获取会话ID
  int get conversationId {
    var user = Get.find<UserService>().user;
    //获取对方的userId
    if (from == user.userId) {
      return to ?? 0;
    } else {
      return from ?? 0;
    }
  }
}

extension ConversationExt on IMConversationModel {
  /// 展示时间
  String get showTime {
    if (lastTimestamp == null || lastTimestamp == 0) return '';
    final now = DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(lastTimestamp!);
    final diff = now.difference(dt);

    // 获取今天凌晨 & 昨天凌晨时间
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (dt.isAfter(today)) {
      // 今天
      return DateFormat('HH:mm').format(dt);
    } else if (dt.isAfter(yesterday)) {
      // 昨天
      return '昨天 ${DateFormat('HH:mm').format(dt)}';
    } else if (now.year == dt.year && diff.inDays <= 365) {
      // 同一年，显示 MM-dd
      return DateFormat('MM-dd').format(dt);
    } else {
      // 超过一年
      return DateFormat('yyyy-MM-dd').format(dt);
    }
  }

  ///复制
  IMConversationModel copyWith({
    int? conversationId,
    String? lastMessage,
    int? lastTimestamp,
    int? unreadCount,
    String? title,
    String? avatar,
  }) {
    return IMConversationModel(
      conversationId: conversationId ?? this.conversationId,
      lastMessage: lastMessage ?? this.lastMessage,
      lastTimestamp: lastTimestamp ?? this.lastTimestamp,
      unreadCount: unreadCount ?? this.unreadCount,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
    );
  }
}

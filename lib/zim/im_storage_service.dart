import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:years_old_16/services/notice_service.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/zim/im_conversation_model.dart';
import 'package:years_old_16/zim/im_ext.dart';
import 'package:years_old_16/zim/im_service.dart';

import '../generate/app_image_path.dart';
import '../http/api/api.dart';
import '../services/user_service.dart';
import '../utils/consts.dart';
import 'im_enum.dart';
import 'im_message_model.dart';

/// 此类负责消息在本地的存储
class ImStorageService extends GetxService {
  late final Box<IMMessageModel> _messageBox;
  late final Box<IMConversationModel> _conversationBox; //预留，后期如果有会话方面的特殊需求，处理这个

  final RxInt unreadTotalCount = 0.obs;

  // ---------------------- 初始化 ----------------------

  /// 初始化 ImStorageService 工具类, 并返回类实例
  Future<ImStorageService> init() async {
    await _openHiveBoxes();
    refreshUnreadTotalCount();
    return this;
  }

  /// 打开Box
  Future<void> _openHiveBoxes() async {
    _messageBox = await Hive.openBox<IMMessageModel>(
      Consts.imMessageBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    _conversationBox = await Hive.openBox<IMConversationModel>(
      Consts.imConversationBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );
  }

  // ---------------------- 消息操作 ----------------------

  /// 获取所有消息
  Iterable<IMMessageModel> get allImMessages => _messageBox.values;

  /// 获取某条消息
  IMMessageModel? getMessageByUniqueId(String messageId) =>
      _messageBox.get(messageId);

  /// 获取与某用户的消息列表（按时间升序）
  List<IMMessageModel> getMessageListByConversationId(int userId) =>
      _messageBox.values
          .toList()
          .where((e) => e.from == userId || e.to == userId)
          .toList()
        ..sort((a, b) => (a.timestamp ?? 0).compareTo(b.timestamp ?? 0));

  /// 获取某个会话中最新的一条消息（按时间倒序）
  IMMessageModel? getLatestMessageByConversationId(int conversationId) {
    final messages = _messageBox.values
        .where((e) => e.from == conversationId || e.to == conversationId)
        .toList();

    if (messages.isEmpty) return null;

    messages.sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0));
    return messages.first;
  }

  /// 保存单条消息并同步更新会话
  Future<void> saveMessage(IMMessageModel message) async {
    await _messageBox.put(message.messageId!, message);
    //更新 会话
    await updateConversation(message);
    refreshUnreadTotalCount();
  }

  /// 收到消息后，创建新会话
  Future<void> _createConversation(IMMessageModel message) async {
    final conversationId = message.conversationId;
    final String title;
    final String avatar;
    if (message.isMe) {
      //由我发起的发送消息
      var info = await Api.getUserInfo(
        userId: conversationId,
      );
      title = info?.nickName ?? '用户${message.from}';
      avatar = info?.logo ?? AppImagePath.app_default_avatar;
    } else {
      // 收到的消息，使用发送方信息
      title = message.fromInfo?.nickName ?? '用户${message.from}';
      avatar = message.fromInfo?.logo ?? AppImagePath.app_default_avatar;
    }
    // 创建会话
    final conversation = IMConversationModel(
      conversationId: conversationId,
      lastMessage: message.content,
      lastTimestamp: message.timestamp,
      unreadCount: message.isMe ? 0 : 1,
      title: title,
      avatar: avatar,
    );

    await _conversationBox.put(conversationId, conversation);
  }

  /// 删除单条消息 预留
  Future<void> deleteMessage(String messageId) => _messageBox.delete(messageId);

  /// 删除和某个用户的所有消息
  Future<void> deleteAllMessage(int conversationId) async {
    final messages = getMessageListByConversationId(conversationId);
    for (var msg in messages) {
      if (msg.messageId != null) {
        await _messageBox.delete(msg.messageId);
      }
    }
  }

  // ---------------------- 会话操作 ----------------------

  /// 删除与某用户的所有消息（清空该会话）
  deleteConversation(int conversationId,
      {bool deleteConversation = false}) async {
    deleteAllMessage(conversationId);

    //是否同时删除会话
    if (deleteConversation) {
      _conversationBox.delete(conversationId);
    } else {
      /// 不删除的话，要清空最后一条消息
      final conversation = _conversationBox.get(conversationId);
      if (conversation != null) {
        final updated = conversation.copyWith(
          unreadCount: 0,
          lastMessage: "",
          lastTimestamp: 0,
        );
        await _conversationBox.put(conversationId, updated);
      }
    }
    refreshUnreadTotalCount();
  }

  /// 标记某会话中所有收到的未读消息为已读
  Future<void> markAllAsRead(int conversationId) async {
    final myUserId = Get.find<UserService>().user.userId ?? 0;
    final messages = getMessageListByConversationId(conversationId);
    for (var msg in messages) {
      if (!msg.isRead && msg.to == myUserId) {
        msg.isRead = true;
        if (msg.messageId != null) {
          await _messageBox.put(msg.messageId!, msg);
        }
      }
    }
    final conversation = _conversationBox.get(conversationId);
    if (conversation != null) {
      final updated = conversation.copyWith(unreadCount: 0);
      await _conversationBox.put(conversationId, updated);
    }
    refreshUnreadTotalCount();
  }

  /// 获取所有会话（包含 AI 会话）
  List<IMConversationModel> getAllConversations() {
    if (_conversationBox.isEmpty) {
      return _rebuildConversationsFromMessages();
    }
    return _getSortedConversations();
  }

  /// 获取已有会话列表
  List<IMConversationModel> _getSortedConversations() {
    final conversations = _conversationBox.values.toList();
    final aiConversation =
        conversations.where((c) => c.conversationId == 0).toList();

    if (aiConversation.isEmpty) {
      var aiBotConversation = IMExt.createAiBotConversation();
      _conversationBox.put(0, aiBotConversation);
      aiConversation.add(aiBotConversation);
    }

    final normalConversations = conversations
        .where((c) => c.conversationId != 0)
        .toList()
      ..sort((a, b) => (b.lastTimestamp ?? 0).compareTo(a.lastTimestamp ?? 0));

    //ai置顶
    return [...aiConversation, ...normalConversations];
  }

  /// 从消息重建所有会话
  List<IMConversationModel> _rebuildConversationsFromMessages() {
    final myUserId = Get.find<UserService>().user.userId ?? 0;
    final messages = _messageBox.values.toList()
      ..sort((a, b) => (b.timestamp ?? 0).compareTo(a.timestamp ?? 0)); // 倒序

    //最新消息
    final Map<int, IMMessageModel> latestMap = {};
    //未读数量
    final Map<int, int> unreadCountMap = {};
    //名字
    final Map<int, String> nameMap = {};
    //头像
    final Map<int, String> avatarMap = {};

    for (var msg in messages) {
      final targetId = msg.from == myUserId ? msg.to : msg.from;
      if (targetId == null) continue;

      // 保存最新消息
      latestMap.putIfAbsent(targetId, () => msg);

      // 统计未读数（对方发给我，未读）
      final isIncoming = msg.to == myUserId;
      if (isIncoming && !msg.isRead) {
        unreadCountMap[targetId] = (unreadCountMap[targetId] ?? 0) + 1;
      }
      // 获取对方昵称和头像
      final fromUser = msg.fromInfo;
      if (fromUser != null && fromUser.userId != myUserId) {
        nameMap[fromUser.userId!] = fromUser.nickName ?? '用户${fromUser.userId}';
        avatarMap[fromUser.userId!] =
            fromUser.logo ?? AppImagePath.app_default_avatar;
      }
    }

    final result = latestMap.entries.map((e) {
      final msg = e.value;
      final id = e.key;
      final title = nameMap[id] ?? '用户$id';
      final avatar = avatarMap[id] ?? '';

      final conversation = IMConversationModel(
        conversationId: id,
        lastMessage: msg.content,
        lastTimestamp: msg.timestamp,
        unreadCount: unreadCountMap[id] ?? 0,
        title: title,
        avatar: avatar,
      );

      _conversationBox.put(id, conversation);
      return conversation;
    }).toList();

    if (result.isEmpty) {
      var aiBotConversation = IMExt.createAiBotConversation();
      _conversationBox.put(0, aiBotConversation);
      result.add(aiBotConversation);
    }

    return result;
  }

  /// 获取单条会话
  IMConversationModel? getConversation(int conversationId) {
    return _conversationBox.get(conversationId);
  }

  // ---------------------- 已读未读 ----------------------

  // /// 标记单条消息为已读
  // Future<void> markMessageAsRead(String messageId) async {
  //   final message = _messageBox.get(messageId);
  //   final myUserId = Get.find<UserService>().user.userId ?? 0;
  //
  //   if (message != null && !message.isRead && message.to == myUserId) {
  //     message.isRead = true;
  //     await _messageBox.put(messageId, message);
  //
  //     //更新对应会话
  //     await updateConversation(message);
  //   }
  // }

  /// 获取某一会话中未读消息数量
  int getUnreadCount(int conversationId) {
    final conversation = _conversationBox.get(conversationId);
    return conversation?.unreadCount ?? 0;
  }

  /// 更新会话
  Future<void> updateConversation(IMMessageModel message) async {
    final int conversationId = message.conversationId;
    final conversation = _conversationBox.get(conversationId);
    if (conversation != null) {
      final updated = conversation.copyWith(
        unreadCount: _getUnreadCountFromMessage(conversationId),
        lastMessage: message.content,
        lastTimestamp: message.timestamp,
      );
      await _conversationBox.put(conversationId, updated);
    } else {
      _createConversation(message);
    }
  }

  // /// 标记一个会话的所有消息为已读（包括发给我和我发的）
  // Future<void> markConversationAsRead(int conversationId) async {
  //   final myUserId = Get.find<UserService>().user.userId ?? 0;
  //   final messages = getMessageListByConversationId(conversationId);
  //   for (var msg in messages) {
  //     if (!msg.isRead && msg.to == myUserId) {
  //       msg.isRead = true;
  //       if (msg.messageId != null) {
  //         await _messageBox.put(msg.messageId!, msg);
  //       }
  //     }
  //   }
  // }

  // ---------------------- 工具方法 ----------------------

  /// 重新计算会话的未读消息数量
  int _getUnreadCountFromMessage(int conversationId) {
    final messages = getMessageListByConversationId(conversationId);
    return messages
        .where((msg) =>
            !msg.isRead && msg.to == Get.find<UserService>().user.userId)
        .length;
  }

  /// 获取所有会话未读消息总数
  int getAllUnreadCount() {
    return _conversationBox.values
        .fold(0, (sum, conv) => sum + (conv.unreadCount ?? 0));
  }

  /// 更新所有未读数
  void refreshUnreadTotalCount() {
    unreadTotalCount.value = getAllUnreadCount();
    Get.find<NoticeService>().calculateTotalNum();
  }

  /// 清空所有未读消息（所有会话）并同步更新会话模型
  Future<void> clearAllUnread() async {
    await _markAllMessagesAsRead();
    await _resetAllConversationsUnreadCount();
    refreshUnreadTotalCount();
  }

  /// 清空所有的消息未读状态
  Future<void> _markAllMessagesAsRead() async {
    final myUserId = Get.find<UserService>().user.userId ?? 0;
    for (final message in _messageBox.values) {
      if (!message.isRead && message.to == myUserId) {
        message.isRead = true;
        if (message.messageId != null) {
          await _messageBox.put(message.messageId!, message);
        }
      }
    }
  }

  /// 清空所有的会话未读状态
  Future<void> _resetAllConversationsUnreadCount() async {
    for (final conversation in _conversationBox.values) {
      final updated = conversation.copyWith(unreadCount: 0);
      await _conversationBox.put(conversation.conversationId, updated);
    }
  }
}

import 'package:hive_ce_flutter/hive_flutter.dart';

class IMConversationModel extends HiveObject {
  //会话ID，一般指的是对方的userId
  int? conversationId;

  //会话标题
  String? title;

  //会话头像
  String? avatar;

  //会话类型
  String? type;

  //会话最后一条消息
  String? lastMessage;

  //会话未读数量
  int? unreadCount;

  //会话最后一条消息的时间
  int? lastTimestamp;

  IMConversationModel({
    this.conversationId,
    this.lastMessage,
    this.lastTimestamp,
    this.unreadCount = 0,
    this.title,
    this.avatar,
  });

  @override
  String toString() {
    return 'IMConversationModel{conversationId: $conversationId, title: $title, avatar: $avatar, type: $type, lastMessage: $lastMessage, unreadCount: $unreadCount, lastTimestamp: $lastTimestamp}';
  }
}

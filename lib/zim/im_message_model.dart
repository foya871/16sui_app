import 'package:hive_ce/hive.dart';
import 'package:json2dart_safe/json2dart.dart';

import 'im_enum.dart';

class IMMessageModel extends HiveObject {
  ///消息ID字符串，不重复，由发送方生成
  String? messageId;

  ///发送者信息
  IMUserModel? fromInfo;

  ///接受者ID
  int? to;

  ///发送者ID
  int? from;

  ///ACK  | PONG | ERROR｜CONNECT   常用的三种类型： CHAT | USER | NOTIFICATION
  IMMessageType? type;

  ///消息内容
  String? content;

  ///奖励字段
  String? extData;

  ///时间戳
  int? timestamp;

  ///消息状态
  IMMessageStatus? status;

  ///错误内容
  String? error;

  ///通知类型
  String? notificationType;

  /// 是否已读（默认 false）
  bool isRead;

  /// 错误code
  int? errorCode;

  IMMessageModel({
    this.messageId,
    this.to,
    this.from,
    this.fromInfo,
    this.type,
    this.content,
    this.extData,
    this.timestamp,
    this.status,
    this.notificationType,
    this.error,
    this.isRead = false,
    this.errorCode,
  });

  ///构建消息
  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('messageId', messageId)
      ..put('to', to)
      ..put('from', to)
      ..put('type', type)
      ..put('content', content)
      ..put('timestamp', timestamp)
      ..put('status', status);
    //以下内容发送时无需构建
    // ..put('fromInfo', fromInfo?.toJson() ?? {})
    // ..put('extData', extData)
    // ..put('errorCode', errorCode)
    // ..put('notificationType', notificationType)
    // ..put('error', error)
    //以下内容发送时不能构建（后端不接受，接受会报错）
    // ..put('isRead', isRead);
  }

  IMMessageModel.fromJson(Map<String, dynamic> json)
      : messageId = json.asString('messageId'),
        fromInfo = json.asBean('fromInfo',
            (v) => IMUserModel.fromJson(Map<String, dynamic>.from(v))),
        to = json.asInt('to'),
        from = json.asInt('from'),
        type = json.asString('type'),
        content = json.asString('content'),
        extData = json.asString('extData'),
        timestamp = json.asInt('timestamp'),
        errorCode = json.asInt('errorCode'),
        status = json.asString('status'),
        notificationType = json.asString('notificationType'),
        error = json.asString('error'),
        isRead = json.asBool('isRead');

  static dynamic toBean(Map<String, dynamic> json) =>
      IMMessageModel.fromJson(json);

  @override
  String toString() {
    return 'IMMessageModel{messageId: $messageId, fromInfo: $fromInfo, to: $to, from: $from, type: $type, content: $content,  extData $extData timestamp: $timestamp, status: $status, error: $error, notificationType: $notificationType, isRead: $isRead, errorCode: $errorCode}';
  }
}

///发送方from
class IMUserModel extends HiveObject {
  ///发送者Id
  int? userId;

  ///消息内容
  String? nickName;

  ///头像
  String? logo;

  IMUserModel({
    this.userId,
    this.nickName,
    this.logo,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo);
  }

  IMUserModel.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
  }

  static IMUserModel toBean(Map<String, dynamic> json) =>
      IMUserModel.fromJson(json);

  @override
  String toString() {
    return 'IMUserModel{logo: $logo, userId: $userId, nickName: $nickName}';
  }
}

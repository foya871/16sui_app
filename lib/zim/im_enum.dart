import 'package:years_old_16/generate/app_image_path.dart';

///ACK | CHAT | USER | NOTIFICATION | PONG | ERROR
typedef IMMessageType = String;

abstract class IMMessageTypeEnum {
  ///链接消息
  // ignore: constant_identifier_names
  static const IMMessageType CONNECT = 'CONNECT';

  ///回执
  // ignore: constant_identifier_names
  static const IMMessageType ACK = 'ACK';

  ///AI智能对话（to固定为0）
  // ignore: constant_identifier_names
  static const IMMessageType CHAT = 'CHAT';

  ///用户与用户之间消息（to为用户ID）
  // ignore: constant_identifier_names
  static const IMMessageType USER = 'USER';

  ///通知消息
  // ignore: constant_identifier_names
  static const IMMessageType NOTIFICATION = 'NOTIFICATION';

  ///心跳包（客户端每10秒发送一次，内容为"PING"字符串）
  // ignore: constant_identifier_names
  static const IMMessageType PING = 'PING';

  // ignore: constant_identifier_names
  static const IMMessageType PONG = 'PONG';

  // ignore: constant_identifier_names
  static const IMMessageType ERROR = 'ERROR';
}

typedef IMMessageStatus = String;

//消息状态
abstract class IMMessageStatusEnum {
  // ignore: constant_identifier_names
  static const IMMessageStatus SUCCESS = 'success';

  // ignore: constant_identifier_names
  static const IMMessageStatus ERROR = 'error';
}

typedef IMMessageParam = String;

abstract class IMMessageParamEnum {
  // 会话ID
  // ignore: constant_identifier_names
  static const IMMessageParam CONVERSATION_ID = 'CONVERSATION_ID';

  // 会话类型 取 IMMessageTypeEnum 默认是 IMMessageTypeEnum.CHAT
  // ignore: constant_identifier_names
  static const IMMessageParam CONVERSATION_TYPE = 'CONVERSATION_TYPE';

  // ignore: constant_identifier_names
  static const IMMessageParam TITLE = 'TITLE';

  // ignore: constant_identifier_names
  static const IMMessageParam AVATAR = 'AVATAR';
}

//映射了ConnectionState状态
enum ImStatus {
  connecting(0),
  connected(1),
  reconnecting(2),
  reconnected(3),
  disconnecting(4),
  ;

  final int status;

  const ImStatus(this.status);

  static ImStatus mapping(int? status) {
    return ImStatus.values.firstWhere((e) => e.status == status,
        orElse: () => ImStatus.disconnecting);
  }
}

enum ImNoticeType {
  // ignore: constant_identifier_names
  LIKE,
  // ignore: constant_identifier_names
  REPLY,
  // ignore: constant_identifier_names
  COMMENT,
  // ignore: constant_identifier_names
  REWARD;

  /// 将字符串转换为 ImNoticeType
 static ImNoticeType parseImNoticeType(String? value) {
    return ImNoticeType.values.firstWhere(
        (e) => e.name.toUpperCase() == value?.toUpperCase(),
        orElse: () => ImNoticeType.LIKE);
  }
}

enum IMErrorType {
  //用于次数不足，直接弹出更新
  timesNotEnough(2305);

  //预留其他字段，包括提示等
  final int errorCode;

  const IMErrorType(this.errorCode);

  //预留后续可能有的其他报错
  static IMErrorType fromCode(int? code) {
    return IMErrorType.values.firstWhere((e) => e.errorCode == code,
        orElse: () => IMErrorType.timesNotEnough);
  }
}

abstract class IMAIAttrEnum {
  // 固定名字
  // ignore: constant_identifier_names
  static const String NAME = 'AI智能伴侣 美美';

  // 固定头像
  // ignore: constant_identifier_names
  static const String AVATAR = AppImagePath.mine_im_icon_ai_avatar;

  // 固定ID
  // ignore: constant_identifier_names
  static const int ID = 0;

  // ignore: constant_identifier_names
  static const String FIRST_MESSAGE = 'Hi，AI小美可以跟你聊任何色色的话哦！';
}

abstract class ImConst {
  // 插入时间间隔，5分钟
  // ignore: constant_identifier_names
  static const int INTERVAL_TIME = 5 * 60 * 1000;
}

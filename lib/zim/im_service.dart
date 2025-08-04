import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';
import 'package:web_socket_client/web_socket_client.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/components/text_view.dart';
import 'package:years_old_16/env/environment_service.dart';
import 'package:years_old_16/services/notice_service.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:years_old_16/zim/im_ext.dart';
import 'package:years_old_16/zim/im_message_model.dart';
import 'package:years_old_16/zim/im_storage_service.dart';

import '../http/api/api.dart';
import '../routes/routes.dart';
import '../services/user_service.dart';
import '../utils/logger.dart';
import '../views/mine/message/message_center/message_center_page_controller.dart';
import '../views/mine/message/message_detail/message_detail_controller.dart';
import 'im_enum.dart';

/// 此类是 WebSocket 即时通讯服务，负责连接、消息监听、发送、断开与重连等功能。
class ImService extends GetxService with ChangeNotifier {
  static const TAG = "ImService";

  WebSocket? _socket;

  /// 订阅以监控 WebSocket 连接状态变化。
  StreamSubscription? _connectionStateSubscription;

  /// 定时器，用于发送周期性心跳消息。
  Timer? _heartbeatTimer;

  /// 最大重连尝试次数。
  // final int _reconnectAttempts = 10;

  /// 当前重连尝试次数。
  int _currentAttempts = 0;

  /// 重试步长
  final int _retryStepSecond = 5;

  static const int _maxStepSecond = 50;

  ///链接IM
  static bool _isConnecting = false;

  ///彻底解决userId为0的情况，不依赖外部初始化和网络
  ///增加自主获取用户信息和重试机制
  Future<(String, int)> _getUserData() async {
    final userId = Get.find<UserService>().user.userId ?? -1;
    final token = Get.find<StorageService>().token ?? '';

    if (token.isNotEmpty) {
      if (userIdInValid()) {
        /// 没有UserId，获取UserId
        await Get.find<UserService>().updateAPIUserInfo();
        return _getUserData();
      } else {
        return (token, userId);
      }
    } else {
      /// token 都没有，那就5秒后再次重新链接
      Future.delayed(const Duration(seconds: 5), () => connectIM());
      return ("", -1);
    }
  }

  /// 无效的UserId
  bool userIdInValid() {
    final userId = Get.find<UserService>().user.userId ?? -1;
    return userId == -1 || userId == 0;
  }

  init() {
    Get.find<UserService>().addListener(() {
      connectIM();
    });
  }

  List<String> get _proImLines => [
        Environment.getRandomFanDomain("*.b9i0x0p1c.work", isIm: true),
        Environment.getRandomFanDomain('*.c1j1s1r9q.work', isIm: true),
        // Environment.getRandomFanDomain('*.wamd.fun', isIm: true),
        Environment.getRandomFanDomain("*.c3k4u1y8g.work", isIm: true),
        Environment.getRandomFanDomain("*.c5q0l5o1v.work", isIm: true),
        'wss://sui16msg.wamd.fun',
      ];

  String get _imAPI => chooseLine();

  String chooseLine() {
    var random = Random();
    var line = _proImLines[random.nextInt(_proImLines.length)];
    logger.d('$TAG chooseImLine = $line');
    return line;
  }


  connectIM() async {
    if (_isConnecting) {
      logger.d('$TAG 已在连接中，忽略本次调用');
      return;
    }
    _isConnecting = true;

    disconnect();
    var data = await _getUserData();
    if (data.$1.isEmpty || userIdInValid()) {
      logger.d(
          "$TAG token empty or userId error [userId = ${data.$2}] , can not connect to IM");
      _isConnecting = false;
      return;
    }

    final url = '$_imAPI/msg?userId=${data.$2}&token=${data.$1}';
    //重连策略
    var backoff = LinearBackoff(
      initial: const Duration(seconds: 0),
      increment: const Duration(seconds: 2),
      maximum: const Duration(seconds: 10),
    );

    _socket = WebSocket(Uri.parse(url), backoff: backoff);

    logger.d('$TAG url = $url');
    _addConnectionListener();
    _addMessageListener();
    _isConnecting = false;
  }

  ///上报错误日志
  Future<void> _reportConnectErrorLog(String error) async {
    try {
      var errorInfo = await _buildErrorLog(error);
      // 上报错误日志
      await Api.reportErrorLog(
        error: jsonEncode(errorInfo),
      );

      // 本地记录日志
      logger.e('$TAG IM连接错误: ${jsonEncode(errorInfo)}');
    } catch (e) {
      logger.e('$TAG 错误上报失败: $e');
    }
  }

  Future<String> _buildErrorLog(String error) async {
    final userService = Get.find<UserService>();
    final user = userService.user;
    //当前状态
    final packageInfo = await PackageInfo.fromPlatform();

    // 获取网络状态
    final connectivityResult = await Connectivity().checkConnectivity();
    final isConnected = connectivityResult.isNotEmpty;
    final connectionTypes =
        connectivityResult.map((type) => type.name).join(',');

    // 构建错误信息对象
    final errorInfo = {
      'error': error,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      //用户信息
      'user_info': {
        'user_id': user.userId,
        'nickname': user.nickName,
      },
      //连接状态
      'connection_info': {
        'current_attempts': _currentAttempts,
        'current_domain': _imAPI,
        'connection_state': _socket?.connection.state.toString(),
      },
      //平台信息
      'device_info': {
        'platform': Platform.operatingSystem,
        'app_version': packageInfo.version,
        'build_number': packageInfo.buildNumber,
      },
      //网络状态
      'network_info': {
        'is_connected': isConnected,
        'connection_type': connectionTypes,
      }
    };
    return jsonEncode(errorInfo);
  }

  /// 监听连接状态变化。
  _addConnectionListener() {
    _connectionStateSubscription = _socket?.connection.listen(
      (state) {
        // 记录连接状态变化。
        var imStatus = ImStatus.mapping(state.hashCode);
        logger.d('$TAG connection state: $imStatus');
        if (imStatus == ImStatus.disconnecting) {
          var disconnected = state as Disconnected;
          var connectError =
              'connection status = disconnected error = :${disconnected.error} '
              'code = ${disconnected.code}  '
              'reason = ${disconnected.reason}'
              'stackTrace ${disconnected.stackTrace}';
          logger.e('$TAG $connectError');
          if(disconnected.code == 1000)return;
          _reportConnectErrorLog(connectError);
          _reconnect();
        }

        if (imStatus == ImStatus.connected) {
          _currentAttempts = 0;
          Get.find<NoticeService>().firstSyncData();
        }
      },
      onError: (error) {
        // 记录错误并尝试重连。
        logger.e('$TAG connection error: $error');
        _reportConnectErrorLog(error.toString());
        _reconnect();
      },
      onDone: () {
        // 当连接关闭时，尝试重连。
        logger.d('$TAG connection closed.');
        _reconnect();
      },
    );
  }

  /// 消息监听
  _addMessageListener() {
    _socket?.messages.listen((message) {
      /// 接收到的消息统一为字符串
      if (message != null && message is String) {
        final json = jsonDecode(message);
        logger.d('$TAG 接收到消息 : >>>>>>$json');
        final model = IMMessageModel.fromJson(json);
        IMMessageType? messageType = model.type;
        switch (messageType) {
          case IMMessageTypeEnum.CONNECT:
            _startConnect(model);
            break;

          case IMMessageTypeEnum.ACK:
            logger.d("$TAG 消息发送成功，收到 ACK");
            break;

          case IMMessageTypeEnum.PONG:
            logger.d("$TAG 消息接受成功，收到 PONG");
            break;

          case IMMessageTypeEnum.ERROR:
            logger.e("$TAG 消息发送失败，收到 ERROR: ${model.error}");
            if (IMErrorType.fromCode(model.errorCode) ==
                IMErrorType.timesNotEnough) {
              IMExt.deleteMessage(model.messageId ?? "");
              IMExt.showVipDialog();
            } else {
              showToast("消息发送失败 ${model.error}");
            }
            break;

          case IMMessageTypeEnum.CHAT:
          case IMMessageTypeEnum.USER:
            _dispatchBusinessMessage(model);
            break;

          case IMMessageTypeEnum.NOTIFICATION:
            _handleNoticeMsg(model, model.notificationType);

            break;

          default:
            logger.w("$TAG 收到未知消息类型: $messageType");
        }
      }
    });
  }

  ///业务消息分发
  void _dispatchBusinessMessage(IMMessageModel model) async {
    final storage = Get.find<ImStorageService>();
    await storage.saveMessage(model);

    final conversationId = model.isMe ? model.to ?? 0 : model.from ?? 0;
    // 判断是否处于聊天页面
    var isOnChatDetailPage = Get.currentRoute == Routes.mineMessageDetail;
    //是否是目标发来的消息
    var isFromTarget =
        Get.arguments?[IMMessageParamEnum.CONVERSATION_ID] == conversationId;
    if (isOnChatDetailPage) {
      if (isFromTarget) {
        // 如果是当前聊天对象，刷新详情和列表
        IMExt.refreshCurrentConversation(model);
      } else {
        //isFromTarget = false 在和A聊天（但是收到B发来的消息，刷新会话列表）
        IMExt.refreshConversationList();
      }
    } else if (Get.currentRoute == Routes.mineMessageCenter) {
      // 如果是会话列表页面，仅刷新会话列表
      IMExt.refreshConversationList();
    } else {
      toastification.dismissAll(delayForAnimation: true);
      toastification.show(
        title: TextView(text: "收到一条新消息：${model.content ?? ''}"),
        showIcon: false,
        autoCloseDuration: const Duration(seconds: 5),
        animationDuration: const Duration(milliseconds: 300),
        animationBuilder: (context, animation, alignment, child) {
          return ScaleTransition(
            scale: animation,
            child: child,
          );
        },
        style: ToastificationStyle.flat,
        callbacks: ToastificationCallbacks(
          onTap: (toast) {
            toastification.dismiss(toast); // 点击关闭当前 toast
            ///如果不在当前聊天路由 跳进聊天页面
            Get.toMessageDetail(conversationId: conversationId);
          },
        ),
      );
    }
  }

  ///开始链接
  void _startConnect(IMMessageModel model) {
    /// 连接成功之后
    final connectOK = model.status == IMMessageStatusEnum.SUCCESS;
    if (connectOK) logger.d('connect success>>>>>>>>');

    /// 10秒发送心跳包。
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _socket?.send("PING");
    });
  }

  /// 主动断开 WebSocket 连接 切换登陆的时候可能会用到
  void disconnect() {
    // 取消心跳定时器，停止发送 PING 消息。
    _heartbeatTimer?.cancel();
    // 取消连接状态订阅。
    _connectionStateSubscription?.cancel();
    // 关闭 WebSocket 连接。
    _socket?.close();
    _socket = null;
    logger.d('$TAG WebSocket disconnected manually.');
  }

  /// 重连逻辑（无限次数）
  void _reconnect() {
    _currentAttempts++;
    logger.d(
        '$TAG Attempting to reconnect... ($_currentAttempts/) next _calculateStep = $_calculateStep');
    Future.delayed(Duration(seconds: _calculateStep), () => connectIM());
  }

  ///计算下一次重连时间
  int get _calculateStep {
    var delayTime = _currentAttempts * _retryStepSecond;
    return min(delayTime, _maxStepSecond);
  }

  /// 消息发送
  void sendMessage(
      {required int to,
      required String content,
      IMMessageType type = IMMessageTypeEnum.USER,
      Function? canSend}) {
    final model = buildSendMessageEntity(to: to, content: content, type: type);
    final json = jsonEncode(model.toJson());
    logger.d('$TAG send message: >>>>> $json');
    var connectionState = _socket?.connection.state;
    var imStatus = ImStatus.mapping(connectionState?.hashCode ?? 0);
    logger.d("$TAG  连接状态：$imStatus");
    if (imStatus == ImStatus.connected) {
      canSend?.call();
      _socket?.send(json);
      // 本地立即存储并刷新
      _dispatchBusinessMessage(model);
    } else {
      showToast("网络不稳定，请稍后再试");
      _reconnect();
    }
  }

  /// 构建消息模型
  IMMessageModel buildSendMessageEntity(
      {required int to,
      required String content,
      IMMessageType type = IMMessageTypeEnum.USER}) {
    final me = Get.find<UserService>().user;
    final t = DateTime.now().millisecondsSinceEpoch;
    final messageId = md5.convert(utf8.encode('$t')).toString();
    final senderUser =
        IMUserModel(logo: me.logo, userId: me.userId, nickName: me.nickName);
    final model = IMMessageModel(
      content: content,
      from: me.userId,
      fromInfo: senderUser,
      to: to,
      messageId: messageId,
      timestamp: t,
      type: type,
    );

    return model;
  }

  /// 构建机器人消息模型
  IMMessageModel buildBotMessageEntity() {
    final me = Get.find<UserService>().user;
    final t = DateTime.now().millisecondsSinceEpoch;
    final messageId = md5.convert(utf8.encode('$t')).toString();
    final senderUser = IMUserModel(
        logo: IMAIAttrEnum.AVATAR,
        userId: IMAIAttrEnum.ID,
        nickName: IMAIAttrEnum.NAME);
    final model = IMMessageModel(
      content: IMAIAttrEnum.FIRST_MESSAGE,
      from: 0,
      fromInfo: senderUser,
      to: me.userId,
      messageId: messageId,
      timestamp: t,
      type: IMMessageTypeEnum.CHAT,
    );

    return model;
  }

  ///处理通知消息
  void _handleNoticeMsg(IMMessageModel mode, String? type) {
    Get.find<NoticeService>().dispatchNoticeMsg(mode, type);
  }
}

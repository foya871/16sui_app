import 'package:flutter/material.dart' show debugPrint, showDialog;
import 'package:get/get.dart';
import 'package:years_old_16/utils/delayed_task_manager.dart';
import 'package:years_old_16/utils/logger.dart';
import 'package:years_old_16/zim/im_message_model.dart' show IMMessageModel;
import 'package:years_old_16/zim/im_storage_service.dart';

import '../http/api/api.dart';
import '../model/notice/notice_num_model.dart';
import '../views/home/widget/home_cricle_lottery_dialog.dart'
    show HomeCircleLotteryDialog;
import '../zim/im_enum.dart';

///维护所有消息类型的未读已读数量和状态的Service
///需要维护的类型包括：我的互动、我获赞的、私聊 3种类型
///其中我的互动、我获赞的、私聊由webSocket和http共同维护
///私聊未读已读，由webSocket维护
///我的互动（评论、回复）、我赞过的 由webSocket下发后，本地内存累加+1
///
///业务场景：
///每次进入App，接口获取我的互动、我获赞的消息数量，记录本地未读数并计算
///每次请求详情，则刷新接口同步未读数量
///
///红点显示：我的（底部）、首页头、社区头
///我的->消息中心（全部）、我的互动（评论、回复）、获赞（点赞数），分别显示具体数字
///
///增加Reward类型，单独分发处理
///
class NoticeService extends GetxService {
  //评论+回复
  final commentNoticeNum = 0.obs;

  //获赞
  final praisedNoticeNum = 0.obs;

  //公告数
  final sysNoticeNum = 0.obs;

  //显示所有未读数
  final unreadTotal = 0.obs;

  /// 是否显示红点
  final isShowNotice = false.obs;

  /// 首次进入之后需要对齐后端通知消息数量，要等待所有的wss消息都收到后，结束后再请求
  /// 为实现这个功能，增加一个延迟消息，5s后去请求第一次同步消息数量
  /// 如果有wss消息进入，则取消任务，重新开始延迟
  /// 直到5s内没有消息后就去请求
  /// 或者用户点击了某个详情列表同步过了，就记录为结束
  var _firstRequest = false;

  static const String delayKey = "SyncNotice";

  static const delayTime = Duration(seconds: 5);

  ///更新公告数量
  ///只有进入App和获取详情后才会调用
  updateNoticeNum(bool isUpdate) {
    if (!isUpdate) return;

    ///一旦有别的地方同步了，比如用户点击了某个详情，那就不再需要同步，取消之前的计时器
    _firstRequest = true;
    DelayedTaskManager.instance.cancel(delayKey);
    Api.getNoticeNum().then((response) {
      if (response != null) {
        commentNoticeNum.value = response.commentNoticeNum ?? 0;
        praisedNoticeNum.value = response.praisedNoticeNum ?? 0;
        sysNoticeNum.value = response.sysNoticeNum ?? 0;
        calculateTotalNum();
      }
    });
  }

  /// 首次同步任务
  _firstUpdateNotice() {
    if (!_firstRequest) {
      _firstRequest = true;
      updateNoticeNum(true);
    }
  }

  ///分发通知消息
  dispatchNoticeMsg(IMMessageModel model, String? type) {
    var noticeType = ImNoticeType.parseImNoticeType(type);
    switch (noticeType) {
      case ImNoticeType.LIKE:
      case ImNoticeType.REPLY:
      case ImNoticeType.COMMENT:
        _handleNoticeNum(noticeType);
        break;
      case ImNoticeType.REWARD:
        _handleReward(model);
        break;
    }
  }

  /// 处理奖励消息
  _handleReward(IMMessageModel model) {
    logger.d("============>content  ${model.extData}");
    showDialog<void>(
      context: Get.context!,
      builder: (_) {
        return HomeCircleLotteryDialog(content: model.extData ?? "");
      },
    );
  }

  ///更新本地通知消息
  _handleNoticeNum(ImNoticeType noticeType) {
    if (noticeType case ImNoticeType.LIKE) {
      praisedNoticeNum.value = (praisedNoticeNum.value) + 1;
    } else if (noticeType case ImNoticeType.REPLY || ImNoticeType.COMMENT) {
      commentNoticeNum.value = (commentNoticeNum.value) + 1;
    }
    calculateTotalNum();

    //还没同步过消息
    if (!_firstRequest) {
      //如果有消息进来,取消上一次，重新计时
      firstSyncData();
    }
  }

  ///计算消息总和
  ///公告消息+点赞消息+评论消息+我的未读
  calculateTotalNum() {
    unreadTotal.value = praisedNoticeNum.value +
        commentNoticeNum.value +
        Get.find<ImStorageService>().unreadTotalCount.value;

    isShowNotice.value = unreadTotal.value > 0;
  }

  /// 首次同步
  void firstSyncData() {
    //取消延迟
    DelayedTaskManager.instance.cancel(delayKey);
    //重新开始 delayTime后同步
    DelayedTaskManager.instance
        .start(key: delayKey, delay: delayTime, action: _firstUpdateNotice);
  }
}

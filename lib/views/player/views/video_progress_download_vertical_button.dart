import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/diolog/dialog.dart';
import 'package:years_old_16/utils/dialog_units.dart';
import 'package:years_old_16/utils/extension.dart';

import '../../../components/diolog/video_in_waiting_dialog.dart';
import '../../../components/easy_toast.dart';
import '../../../components/popup/dialog/video_downloaded_dialog.dart';
import '../../../event_bus/event_bus.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/service/api_service.dart';
import '../../../model/play/video_detail_model.dart';
import '../../../services/user_service.dart';
import '../../../utils/enum.dart';
import '../../../utils/logger.dart';
import '../../../utils/m3u8_download/events/m3u8_download_downloading_event.dart';
import '../../../utils/m3u8_download/events/m3u8_download_event.dart';
import '../../../utils/m3u8_download/events/m3u8_download_registered_event.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';
import '../controllers/video_play_controller.dart';

class VideoProgressDownloadVerticalButton extends StatefulWidget {
  final VideoDetail detail;
  final VideoPlayController vc;
  final VoidCallback? tap;
  const VideoProgressDownloadVerticalButton({
    super.key,
    required this.detail,
    required this.vc,
    this.tap,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends State<VideoProgressDownloadVerticalButton> {
  late final StreamSubscription downloadSubs;
  M3u8DownloadDownloadingEvent? progressingEvent;

  @override
  void initState() {
    downloadSubs = EventBusInst.listen<M3u8DownloadEvent>(
      _handleDownloadEvent,
      test: (e) => widget.detail.videoId == e.videoId,
    );
    _fetchDownloadTime();
    super.initState();
  }

  void _handleDownloadEvent(M3u8DownloadEvent e) {
    setState(() {
      if (e is M3u8DownloadRegisteredEvent) {
      } else if (e is M3u8DownloadDownloadingEvent) {
        progressingEvent = e;
      }
    });
  }

  bool get isVIP => (Get.find<UserService>().user.vipType ?? 0) > 0;
  VideoDetail get _video => widget.vc.video.value;

  void _onTap() {
    if (kIsWeb) {
      showToast("仅安卓版本支持,请下载安卓客户端!");
      return;
    }
    widget.tap?.call();
    if (_video.canWatch == false) {
      final vc = widget.vc;
      final type = _video.reasonType;
      final isPay = type == VideoReasonTypeValueEnum.NeedPay;
      if (isPay) {
        vc.showPayPermission();
        return;
      }
      DialogUtils.showVipDialog(VipDialogType.openVIP2Download);
      return;
    }
    final download = Get.find<UserService>().user.downloadNum ?? 0;
    if (download == 0) {
      DialogUtils.showVipDialog(VipDialogType.getDownloadNum);
      return;
    }
    showAlertDialog(
      Get.context!,
      title: '剩余下载视频次数：$download次',
      message: '本次下载将扣除1次下载特权，请确认是否下载？',
      rightText: "下载",
      onRightButton: () {
        ///原生下载
        if (widget.detail.videoUrl!.isEmpty) return;
        final videoId = widget.detail.videoId!;
        final record = M3u8DownloadManager.getRecord(videoId);

        if (record != null) {
          if (record.isSuccess) {
            VideoDownloadedDialog(onConfirm: () => _registerDownload()).show();
            return;
          } else if (record.isWaiting) {
            VideoInWaitingDialog().show();
            return;
          } else {
            // 之前失败直接下载
          }
        }
        _registerDownload();
        _reportDownloadRecord();
      },
    );
  }

  void _fetchDownloadTime() => Get.find<UserService>().updateAPIUserInfo();

  ///上报 服务器要-1
  void _reportDownloadRecord() async {
    final resp = await httpInstance.get(url: "sys/get/downloadNum");
    if (resp is Map && resp.keys.contains("downloadNum")) {
      final _ = resp["downloadNum"];
      if (_ == null || _ == 0) {
        logger.d('没下载次数了!');
      }
    }
  }

  void _registerDownload() async {
    final register = await M3u8DownloadManager.registerByDetail(widget.detail);
    if (register == true) {
      showToast('添加任务成功');
    } else {
      showToast('添加任务失败');
    }
  }

  String text = '';

  Widget _buildDownload() {
    const textStyle = TextStyle(fontSize: 15, color: Colors.white);
    final record = M3u8DownloadManager.getRecord(widget.detail.videoId ?? 0);

    double progress = .0;
    String? text;
    if (record == null) {
      text = '下载';
    } else if (record.isWaiting) {
      text = '等待中';
      if (progressingEvent != null) {
        final current = progressingEvent?.downloadedTime ?? 0;
        final totalTime = progressingEvent?.totalTime ?? 0;
        if (totalTime != 0) {
          progress = current / totalTime;
          text = '${(progress * 100).toStringAsFixed(2)}%';
        }
      }
    } else if (record.isSuccess) {
      text = '已下载';
    } else {
      text = '下载失败';
    }
    return Text(
      text,
      style: textStyle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(AppImagePath.player_download_white, width: 22, height: 22),
        const SizedBox(height: 5),
        _buildDownload(),
      ],
    ).onTap(_onTap);
  }
}

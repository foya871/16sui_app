import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:years_old_16/components/safe_state.dart';
import 'package:years_old_16/routes/routes.dart';
import 'package:years_old_16/utils/extension.dart';
import 'package:years_old_16/utils/m3u8_download/m3u8_download_record.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../event_bus/event_bus.dart';
import '../../../utils/color.dart';
import '../../../utils/m3u8_download/events/m3u8_download_downloading_event.dart';
import '../../../utils/m3u8_download/events/m3u8_download_event.dart';
import '../../../utils/m3u8_download/events/m3u8_download_registered_event.dart';
import '../../../utils/m3u8_download/local_server.dart';
import '../../../utils/m3u8_download/m3u8_downloader_manager.dart';
import '../../../utils/utils.dart';

class DownloadRecordCell extends StatefulWidget {
  final M3u8DownloadRecord item;
  const DownloadRecordCell({super.key, required this.item});

  @override
  State<StatefulWidget> createState() => DownloadRecordCellState();
}

class DownloadRecordCellState extends SafeState<DownloadRecordCell> {
  late final StreamSubscription downloadSubs;
  M3u8DownloadDownloadingEvent? progressingEvent;
  @override
  void initState() {
    downloadSubs = EventBusInst.listen<M3u8DownloadEvent>(
      _handleDownloadEvent,
      test: (e) => widget.item.videoId == e.videoId,
    );
    super.initState();
  }

  double progress = 0.0;
  void _handleDownloadEvent(M3u8DownloadEvent e) {
    setState(() {
      if (e is M3u8DownloadRegisteredEvent) {
      } else if (e is M3u8DownloadDownloadingEvent) {
        progressingEvent = e;
        progress = (e.progressPercent ?? 0) / 100.0;
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _buildItemView(widget.item);
  }

  _buildItemView(M3u8DownloadRecord item) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        children: [
          Stack(
            children: [
              ImageView(
                width: 168.w,
                src: item.cover,
                height: 95.w,
                borderRadius: BorderRadius.circular(8.w),
              ),
              Positioned(
                left: 5.w,
                right: 5.w,
                bottom: 0,
                child: Row(
                  children: [
                    const Spacer(),
                    TextView(
                        text: Utils.secondsToTime(item.playTime ?? 0),
                        fontSize: 11.w,
                        color: COLOR.white,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
          10.horizontalSpace,
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.title ?? "",
                fontSize: 13.w,
                color: COLOR.black,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              15.verticalSpace,
              Row(
                children: [
                  TextView(
                    text: getDownLoadStatusToText(),
                    color: getDownLoadStatusToColor(),
                    fontSize: 12.w,
                  ),
                  const Spacer(),
                ],
              ),
              _buildProgressView(),
            ],
          )),
        ],
      ),
    ).onTap(() {
      if (item.isSuccess) {
        //播放本地视频
        final path = LocalServer.remoteM3u82Local(videoId: item.videoId);
        Get.toVideoBoxByURL(url: path);
      } else {
        //去详情
        Get.toPlayVideo(videoId: item.videoId);
      }
    });
  }

  M3u8DownloadRecord get item =>
      M3u8DownloadManager.getRecord(widget.item.videoId)!;

  _buildProgressView() {
    return LinearProgressIndicator(
      backgroundColor: COLOR.color_8e8e93,
      color: COLOR.color_08b4fd,
      minHeight: 3.w,
      borderRadius: BorderRadius.circular(1.w),
      value: progress,
    );
  }

  getDownLoadStatusToText() {
    if (item.isWaiting) {
      final percentage = (progress * 100).toStringAsFixed(2);
      return "下载中：$percentage%";
    }
    if (item.isFininshed) {
      return "下载完成";
    }
    if (item.isSuccess) {
      return "下载中";
    }
    if (item.isError) {
      return "下载失败";
    }
    return '';
  }

  getDownLoadStatusToColor() {
    if (item.isWaiting) {
      return COLOR.color_8e8e93;
    }
    if (item.isFininshed) {
      return COLOR.themeSelectedColor;
    }
    if (item.isSuccess) {
      return COLOR.themeSelectedColor;
    }
    if (item.isError) {
      return COLOR.color_FF4340;
    }
    return COLOR.transparent;
  }
}

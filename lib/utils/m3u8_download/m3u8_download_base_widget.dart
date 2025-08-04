import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:years_old_16/utils/m3u8_download/events/m3u8_download_registered_event.dart';

import '../../components/safe_state.dart';
import '../../event_bus/event_bus.dart';
import '../../utils/m3u8_download/m3u8_downloader_manager.dart';
import 'events/m3u8_download_downloading_event.dart';
import 'events/m3u8_download_event.dart';

class VideoDownloadBaseWidget extends StatefulWidget {
  final int videoId;
  final WidgetBuilder idleBuilder; // 在没有下载记录时
  final WidgetBuilder waitingBuilder; // 等待中
  final Widget Function(
          BuildContext context, M3u8DownloadDownloadingEvent event)
      downloadingBuilder; //  下载中(进度)
  final WidgetBuilder successBuilder; // 下载成功
  final WidgetBuilder errorBuilder; //  下载失败
  final WidgetBuilder? cancelBuilder; //  下载取消
  const VideoDownloadBaseWidget(
    this.videoId, {
    super.key,
    required this.idleBuilder,
    required this.waitingBuilder,
    required this.downloadingBuilder,
    required this.successBuilder,
    required this.errorBuilder,
    this.cancelBuilder,
  });

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<VideoDownloadBaseWidget> {
  late final StreamSubscription downloadSubs;
  M3u8DownloadDownloadingEvent? progressingEvent;

  @override
  void initState() {
    downloadSubs = EventBusInst.listen<M3u8DownloadEvent>(
      _handleDownloadEvent,
      test: (e) => widget.videoId == e.videoId,
    );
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

  @override
  Widget build(BuildContext context) {
    final record = M3u8DownloadManager.getRecord(widget.videoId);
    if (record == null) {
      return widget.idleBuilder(context);
    }
    if (record.isWaiting) {
      // wainting状态下，可能是下载中，也可能是等待中
      if (progressingEvent != null) {
        return widget.downloadingBuilder(context, progressingEvent!);
      } else {
        return widget.waitingBuilder(context);
      }
    } else if (record.isSuccess) {
      return widget.successBuilder(context);
    } else if (record.isError) {
      return widget.errorBuilder(context);
    } else if (record.isCancel) {
      return (widget.cancelBuilder ?? widget.errorBuilder)(context);
    }
    return const SizedBox.shrink();
  }
}

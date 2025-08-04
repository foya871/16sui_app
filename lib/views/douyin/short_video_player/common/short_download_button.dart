import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/popup/dialog/video_downloaded_dialog.dart';
import '../../../../components/safe_state.dart';
import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/community/community_model.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/color.dart';
import '../../../../utils/dialog_units.dart';
import '../../../../utils/extension.dart';
import '../../../../utils/m3u8_download/m3u8_download_base_widget.dart';
import '../../../../utils/m3u8_download/m3u8_download_record.dart';
import '../../../../utils/m3u8_download/m3u8_downloader_manager.dart';

class ShortDownloadButton extends StatefulWidget {
  const ShortDownloadButton({super.key});

  @override
  State<ShortDownloadButton> createState() => _State();
}

class _State extends SafeState<ShortDownloadButton> {
  int? _dynamicId;
  CommunityModel? _detail;
  late StreamSubscription pageChangeSubs;
  late StreamSubscription detailLoadedSubs;

  @override
  void initState() {
    pageChangeSubs = EventBusInst.listen<ShortPlayerPageChangeEvent>((e) {
      setState(() {
        _dynamicId = e.dynamicId;
        _detail = e.detail;
      });
    });
    detailLoadedSubs = EventBusInst.listen<ShortPlayerDetailLoadedEvent>((e) {
      if (_dynamicId == null) return;
      if (_dynamicId != e.detail.dynamicId) return;
      setState(() {
        _detail = e.detail;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    pageChangeSubs.cancel();
    detailLoadedSubs.cancel();
    super.dispose();
  }

  void _registerDownload() async {
    final count = Get.find<UserService>().user.downloadNum ?? 0;
    if (count <= 0) {
      DialogUtils.showVipDialog(VipDialogType.getDownloadNum);
      return;
    }
    final record = M3u8DownloadRecord.communityDetail(_detail!);
    final ok = await M3u8DownloadManager.register(record);
    if (ok) {
      EasyToast.show('添加任务成功');
    } else {
      EasyToast.show('添加任务失败');
    }
  }

  Widget _buildIcon() => Image.asset(
        AppImagePath.short_download,
        width: 22.w,
        height: 22.w,
      );

  Widget _buildIdle() => _buildIcon().onTap(_registerDownload);

  Widget _buildWaiting() => Text(
        '0%',
        style: TextStyle(color: COLOR.white, fontSize: 12.w),
      );

  Widget _buildDownlading(String? progress) => Text(
        progress ?? '下载中',
        style: TextStyle(color: COLOR.white, fontSize: 12.w),
      );
  Widget _buildSuccess() =>
      Text('已完成', style: TextStyle(color: COLOR.white, fontSize: 12.w));

  Widget _buildFail() => _buildIcon()
      .onTap(VideoDownloadedDialog(onConfirm: _registerDownload).show);

  Widget _buildLoadingData() =>
      _buildIcon().onTap(() => EasyToast.show('加载数据中...'));

  @override
  Widget build(BuildContext context) => (_dynamicId == null ||
          _detail == null ||
          _dynamicId != _detail?.dynamicId)
      ? _buildLoadingData()
      : VideoDownloadBaseWidget(
          _detail!.dynamicId!,
          idleBuilder: (context) => _buildIdle(),
          waitingBuilder: (context) => _buildWaiting(),
          downloadingBuilder: (context, event) =>
              _buildDownlading(event.progressPercentStr),
          successBuilder: (context) => _buildSuccess(),
          errorBuilder: (context) => _buildFail(),
        );
}

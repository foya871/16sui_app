/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-27 15:39:14
 * @FilePath: /16sui_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:years_old_16/components/ad/ad_utils.dart';
import 'package:years_old_16/components/announcement/notice_box.dart';
import 'package:years_old_16/components/announcement/open_screen_ads.dart';
import 'package:years_old_16/components/announcement/version_update_box.dart';
import 'package:years_old_16/components/image_view.dart';
import 'package:years_old_16/generate/app_image_path.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/activity/activity_model.dart';
import 'package:years_old_16/model/advertisements/app_update.dart';
import 'package:years_old_16/model/announcement/announcement.dart';

import 'package:years_old_16/utils/ad_jump.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:years_old_16/utils/enum.dart';
import 'package:years_old_16/utils/extension.dart';
import '../../http/api/api.dart';
import '../../utils/logger.dart';
import '../ad/ad_enum.dart';
import '../ad/ad_info_model.dart';
import 'vertical_group_ads.dart';

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    final url = result?.url ?? '';
    return url;
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  /// 这一处的ValueNotifier在首页，生命周期和App一样长，暂时不处理
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> _toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == _toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityAd(ActivityModel activity) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: activity.coverPicture ?? '',
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                  defaultPlace: AppImagePath.app_default_placeholder_v,
                ).onTap(() => jumpExternalURL(activity.actUrl ?? "",
                    adId: activity.actId.toString()));
              }),
          10.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white)
              .onTap(_dismissOrNextAction),
        ],
      ),
    );
  }

  // ignore: no_leading_underscores_for_local_identifiers
  Widget _buildActivityUI(AdInfoModel model) {
    return Container(
      width: 300.w,
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ValueListenableBuilder(
              valueListenable: acitveIdx,
              builder: (context, value, index) {
                return ImageView(
                  src: model.adImage ?? '',
                  defaultPlace: AppImagePath.app_default_placeholder_v,
                  width: 300.w,
                  fit: BoxFit.fitWidth,
                ).onTap(() => jumpExternalURL(model.adJump, adId: model.adId));
              }),
          10.verticalSpaceFromWidth,
          Icon(
            size: 40.w,
            Icons.cancel,
            color: Colors.white,
          ).onTap(_dismissOrNextAction)
        ],
      ),
    );
  }

  AppUpdateModel? versionModel;

  String? androidApkURL;
  if (!kIsWeb && justBullet == false) {
    androidApkURL = await fetchLandMarkURL();
  }

  ///系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await Api.checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == true) {
      _toastList.add(VersionUpdateBox(
        model: versionModel,
        androidApkURL: androidApkURL,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///公告
  if (justBullet == false) {
    try {
      final model = await httpInstance.get<AnnouncementModel>(
          url: 'sys/ann', complete: AnnouncementModel.fromJson);
      // final model = AnnouncementModel.test();
      if (model != null) {
        _toastList.add(
          NoticeBox(
            model: model,
            dismiss: _dismissOrNextAction,
          ),
        );
      }
    } catch (e) {
      //ignore
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models = AdUtils().getAdLoadInOrder(AdApiType.INDEX_POP_ICON);
    if (models.isNotEmpty == true) {
      _toastList.add(
        OpenScreenAds(
          models: models,
          dismiss: _dismissOrNextAction,
        ),
      );
    }
  }

  /// 弹窗广告
  //活动 +弹窗广告
  final models = AdUtils().getAdLoadInOrder(AdApiType.START_POP_UP);
  final items = models.slices(3);
  if (items.isNotEmpty) {
    for (List<AdInfoModel> arr in items) {
      _toastList.add(VerticalGroupAds(
        models: arr,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
              filter: filter,
              child: ValueListenableBuilder(
                  valueListenable: acitveIdx,
                  builder: (context, value, child) {
                    return _toastList[value];
                  }));
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((GetPlatform.isAndroid &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true)) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (_toastList.isEmpty) {
    if (justBullet == true) {
      dismissAction?.call();
    }
  } else {
    await showAllAds();
  }
}

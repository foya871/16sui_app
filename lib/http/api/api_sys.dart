/*
 * @Author: wangdazhuang
 * @Date: 2024-09-23 14:09:31
 * @LastEditTime: 2025-07-16 15:05:36
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/http/api/api_sys.dart
 */
part of 'api.dart';

enum AppEvent {
  // ignore: constant_identifier_names
  app_launch,
  // ignore: constant_identifier_names
  skip_button_click,
  // ignore: constant_identifier_names
  home_complete,
  // ignore: constant_identifier_names
  background_run,
  // ignore: constant_identifier_names
  kill_app,
  // ignore: constant_identifier_names
  background_2_active,
  // ignore: constant_identifier_names
  click_video,
  // ignore: constant_identifier_names
  buy_gold,
  // ignore: constant_identifier_names
  buy_vip,
  // ignore: constant_identifier_names
  pay_jump,
  // ignore: constant_identifier_names
  ad_jump,

  /**页面停留 */
  bottom_16,
  bottom_sq,
  bottom_zb,
  bottom_lld,
  bottom_yy,
  bottom_wd,
}

// ignore: library_private_types_in_public_api
extension ApiSys on _Api {
  /// 系统消息
  Future<List<SystemNoticeModel>?> fetchSystemNotice(
      {required int page, required int pageSize}) async {
    try {
      final resp = await httpInstance.get<SystemNoticeModel>(
        url: 'information/sys/notice',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: SystemNoticeModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<String> getNewCustomerService(String domain, String deviceId) async {
    try {
      final response = await httpInstance.get(
        url: '${domain}news/customer/sign/tourists',
        queryMap: {
          'deviceId': deviceId,
        },
        complete: ServiceModel.fromJson,
      );
      if (response != null) {
        ServiceModel serviceModel = response;
        return serviceModel.signUrl ?? "";
      }
      return "";
    } catch (e) {
      return "";
    }
  }

  ///系统公共(需要获取里面的精品应用--appCenterUrl)
  Future<String> getRecommendH5Url() async {
    try {
      final response = await httpInstance.get(
        url: 'url/recommend/getH5Url',
      );
      String url = response['url'];
      return url;
    } catch (e) {
      return "";
    }
  }

  Future<ProvincesCityModel?> getProvincesCityData() async {
    try {
      final response = await httpInstance.get(
        url: 'region/regionList',
        complete: ProvincesCityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  Future<String> deviceInfo() async {
    if (GetPlatform.isAndroid) {
      final resp = await DeviceInfoPlugin().androidInfo;
      return '${resp.device}/${resp.version.sdkInt}/${resp.brand}';
    } else if (GetPlatform.isIOS) {
      final resp = await DeviceInfoPlugin().iosInfo;
      return '${resp.name}/${resp.systemName}/${resp.systemVersion}';
    }
    final resp = await DeviceInfoPlugin().webBrowserInfo;
    return '${resp.browserName}/${resp.platform}/${resp.vendor}';
  }

  ///上报错误日志
  Future reportErrorLog({
    required String error,
  }) async {
    final device = await deviceInfo();
    try {
      await httpInstance.post(
        url: 'sys/loggingAppErr',
        body: {
          'device': device,
          'error': error,
        },
      );
    } catch (e) {}
  }

  ///上报错误日志
  Future reportAppEvent({
    required AppEvent event,
    String? killTime,
  }) async {
    final localStore = Get.find<StorageService>();
    final did = localStore.deviceId ?? '';
    final sessionId = localStore.appLifeSessionId ?? '';
    var userId;
    dynamic userInfo = localStore.userInfo;
    if (userInfo != null) {
      final model = UserInfo.fromJson(Map<String, dynamic>.from(userInfo));
      if (model.userId != 0) {
        userId = model.userId;
      }
    }
    try {
      final resp = await httpInstance.post(
        url: 'monitor/appEvent',
        body: {
          'deviceId': did,
          'userId': userId,
          "eventType": event.name,
          'sessionId': sessionId,
          'lineUrl': Environment.kbaseAPI,
          'killTime': killTime,
        },
      );
      logger.d('reportAppEvent sucess >>> $resp');
    } catch (e) {
      logger.d('error>>>>>$e');
    }
  }

  ///检查更新
  Future<AppUpdateModel?> checkVersion() async {
    try {
      final updates = await httpInstance.get<AppUpdateModel>(
          url: 'sys/version/update', complete: AppUpdateModel.fromJson);
      if (updates is AppUpdateModel && updates.hasNewVersion == true) {
        return updates;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  ///获取AI链接
  Future<String?> fetchAILink({CancelToken? cancelToken}) async {
    try {
      final resp = await httpInstance.get(
        url: "aiboxNew/getJumpLink",
        token: cancelToken,
      );
      if (resp case {'data': String url}) {
        await localStore.updateAiLink(url);
        return url;
      }
      return null;
    } catch (_) {
      return null;
    }
  }
}

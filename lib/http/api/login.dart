/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-23 14:22:34
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-11 21:33:15
 * @FilePath: /16sui_app/lib/http/api/login.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:years_old_16/components/ad/ad_info_model.dart';
import 'package:years_old_16/http/service/api_service.dart';
import 'package:years_old_16/model/user/user_info_model.dart';
import 'package:years_old_16/services/storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;

import 'package:years_old_16/utils/logger.dart';

import '../../model/line/lineModel.dart';
import '../../utils/conditional_future.dart';

//登录
Future<bool> login(String deviceId) async {
  String? params;
  if (kIsWeb) {
    var ppp = Uri.base.queryParameters;
    params = jsonEncode(ppp).toString();
  } else {
    final text = await Clipboard.getData(Clipboard.kTextPlain);
    final content = text?.text;
    if (content != null && content.isNotEmpty) {
      logger.d('text from paste board >>> $content');
    }
    params = content;
  }
  final localStore = Get.find<StorageService>();
  try {
    UserInfo? resp = await httpInstance.post<UserInfo>(
        url: "user/traveler",
        body: {
          "deviceId": deviceId,
          'code': params,
          'chCode': const String.fromEnvironment('CHANNEL'),
          'pza': 'pz',
        },
        complete: UserInfo.fromJson);
    if (resp == null || resp.token?.isEmpty == true) {
      return false;
    }
    ;
    //增加await，解决偶尔获取出现userId = 0 的情况
    await localStore.saveUserInfo(resp);
    return true;
  } catch (_) {
    return false;
  }
}

//拉取广告
Future<bool> fecthAllAds() async {
  try {
    List<AdInfoModel>? ads = await httpInstance.get(
      url: 'all/ad/place/list',
      complete: AdInfoModel.fromJson,
    );
    if (ads == null) return false;
    final localStore = Get.find<StorageService>();
    await localStore.saveAds(ads);
    return true;
  } catch (e) {
    return false;
  }
}

// 图片视频cdn上报
void useFetchLineReport(params) =>
    httpInstance.post(url: 'sys/reportCdnSelect', body: params);

Future<int?> _chooseMediaLine(List<String> domains) async {
  final option = BaseOptions(connectTimeout: const Duration(seconds: 10));
  final futures = domains.map((e) async {
    try {
      return await Dio(option).get(e);
    } catch (e) {
      return Future.value(null);
    }
  }).toList();
  final fatest = await ConditionalFuture<Response?>(
    futures,
    (res) =>
        res != null &&
        res.statusCode != null &&
        res.statusCode! >= 200 &&
        res.statusCode! < 300,
  ).anyIndexed();

  if (fatest == null) return null;
  return fatest.item1;
}

//图片视频选线
Future<String?> chooseMediaDomain() async {
  final localStore = Get.find<StorageService>();
  try {
    LineModel? response = await httpInstance.get<LineModel>(
        url: 'sys/getImgAndVideoCdnList', complete: LineModel.fromJson);
    if (response == null) return null;
    final imgCdn = response.imgCdnList ?? [];
    final videoCdn = response.videoCdnList ?? [];
    final List<String> domains = imgCdn.map((v) => v.url.toString()).toList();
    logger.d('img domain >>>>>> $domains');
    final result = await Future.wait([
      _chooseMediaLine(imgCdn.map((e) => e.domain ?? '').toList()),
      _chooseMediaLine(videoCdn.map((e) => e.domain ?? '').toList()),
    ]);
    final imgFastest = result[0] != null ? imgCdn[result[0]!] : null;
    final videFastest = result[1] != null ? videoCdn[result[1]!] : null;

    final imgDomain = imgFastest?.url ?? '';
    if (imgDomain.isNotEmpty) await localStore.updateImgDomain(imgDomain);
    final params = {
      'imgCdnId': imgFastest?.id ?? '',
      'videoCdnId': videFastest?.id ?? ''
    };
    if (params['imgCdnId'] != '' || params['videoCdnId'] != '') {
      useFetchLineReport(params);
    }
    return imgFastest?.url ?? '';
  } catch (e) {
    logger.d('chooseMediaDomain exception $e');
    return null;
  }
}

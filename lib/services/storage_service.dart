/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-16 16:33:01
 * @LastEditors: wdz
 * @LastEditTime: 2025-07-16 14:57:36
 * @FilePath: /16sui_app/lib/services/storage_service.dart
 */
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:years_old_16/model/user/user_info_model.dart';
import 'package:years_old_16/utils/consts.dart';

import '../components/ad/ad_info_model.dart';
import '../utils/enum.dart';
import '../utils/m3u8_download/m3u8_download_record.dart';

enum StorageKey {
  aiLink('aiLink'),
  //上次成功的域名
  lastSuccessDomain('last_success_domain'),
  deviceId('deviceId'),
  token('token'),
  isVertical('isVertical'), //全局横竖屏状态
  imageDomain('imageDomain'),
  //搜索记录
  history('history'),

  //我的页面 是否第一次
  isMineFirst('isMineFirst'),

  //注册密码
  registPassword('registPassword'),
  deviceInfo('deviceInfo'),

  //资源搜索记录
  resourceSearchHistory('resourceSearchHistory'),

  ///在线客服
  oneLineAddress('oneLineAddress'),

  ///时间戳 + 设备id
  appLifeSessionId('appLifeSessionId'),

  //广告
  advertisement('advertisement'),

  ///进程被杀死或crash崩溃时候的时间戳
  appKilledTime('appKilledTime'),

  //用户信息
  userInfo('userInfo'),
  m3u8RecordNextId('m3u8RecordNextId'),
  comicsDetailFirstOpen('comics_detail_first_open'),
  comicsDetailCurChapter('comics_detail_cur_chapter'),

  //
  shortSettingPlaySpeed('shortSettingPlaySpeed'),
  shortSettingAutoNext('shortSettingAutoNext'),
  shortSettingInquiry('shortSettingInquiry'),

  ///小说漫画上滑
  novelTopSlipIsSecond('novelTopSlipIsSecond'),
  comicsTopSlipIsSecond('comicsTopSlipIsSecond'),

  ///楼凤城市选择
  callGirlSelectedCity('callGirlSelectedCity'),
  ;

  const StorageKey(this.name);

  final String name;

  @override
  String toString() => name;
}

class StorageService extends GetxService {
  late final Box _box;
  late final Box<M3u8DownloadRecord> _m3u8Box;

  Future<bool> deleteBox(String boxName) async {
    try {
      await Hive.deleteBoxFromDisk(boxName);
      return true; // 删除成功
    } catch (e) {
      return false; // 删除失败
    }
  }

  Future<bool> clearLocal() async {
    try {
      await Hive.deleteFromDisk();
      return true; // 删除成功
    } catch (e) {
      return false; // 删除失败
    }
  }

  /// 初始化 StorageService 工具类, 并返回类实例
  Future<StorageService> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(
      Consts.generalBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    ///m3u8下载记录存储
    _m3u8Box = await Hive.openBox<M3u8DownloadRecord>(
      Consts.m3u8DownloaderBoxName,
      encryptionCipher: HiveAesCipher(Consts.generalBoxKey),
    );

    return this;
  }

  ValueListenable<Box> listenable(List<StorageKey>? keys) =>
      _box.listenable(keys: keys?.map((e) => e.name).toList());

  StreamSubscription<BoxEvent> listen(
          StorageKey key, ValueCallback<BoxEvent> onData) =>
      _box.watch(key: key.name).listen(onData);

  T? _read<T>(StorageKey key) => _box.get(key.name);

  Future<void> _write<T>(StorageKey key, T value) => _box.put(key.name, value);

  Future<void> _writeIfNotEqual<T>(StorageKey key, T value,
      {bool Function(T? current)? equal}) async {
    final current = _read(key);
    if (current != null) {
      if (equal != null) {
        if (equal(current)) return;
      } else {
        if (value == current) return;
      }
    }
    return _write(key, value);
  }

  Future<void> _delete(StorageKey key) => _box.delete(key.name);

  // appKilledTime
  String? get appKilledTime => _read(StorageKey.appKilledTime);

  Future<void> updateAppKilledTime(String v) =>
      _write(StorageKey.appKilledTime, v);

  Future<void> clearAppKilledTime() => _delete(StorageKey.appKilledTime);

  // deviceInfo
  String? get deviceInfo => _read(StorageKey.deviceInfo);

  Future<void> updateDeviceInfo(String v) => _write(StorageKey.deviceInfo, v);

  // deviceId
  String? get deviceId => _read(StorageKey.deviceId);

  Future<void> setDeviceId(String v) => _write(StorageKey.deviceId, v);

  Future<void> setIsComicsFistOpen(bool v) =>
      _write(StorageKey.comicsDetailFirstOpen, v);

  bool? get isComicsFistOpen => _read(StorageKey.comicsDetailFirstOpen);

  Future<void> setCurComicChapter(Map<String, int> chapter) =>
      _write(StorageKey.comicsDetailCurChapter, chapter);

  Map<String, int>? get historyComicChapter =>
      _read(StorageKey.comicsDetailCurChapter);

  // appLifeSessionId
  String? get appLifeSessionId => _read(StorageKey.appLifeSessionId);

  Future<void> updateappLifeSessionId(String v) =>
      _write(StorageKey.appLifeSessionId, v);

// 在线客服
  String? get onlineAPI => _read(StorageKey.oneLineAddress);

  Future<void> setOneLineApI(String v) => _write(StorageKey.oneLineAddress, v);

  // token
  String? get token => _read(StorageKey.token);

  Future<void> setToken(String v) => _write(StorageKey.token, v);

  bool? get isVertical => _read(StorageKey.isVertical);

  Future<void> setVertical(bool v) => _write(StorageKey.isVertical, v);

  Future<void> deleteToken() => _delete(StorageKey.token);

// 图片域名
  String? get imgDomain => _read(StorageKey.imageDomain);

  Future<void> updateImgDomain(String v) => _write(StorageKey.imageDomain, v);

  Future<void> deleteImageDomain() => _delete(StorageKey.imageDomain);

  ///ads
  List<AdInfoModel>? get ads {
    final jsons = _read(StorageKey.advertisement);
    if (jsons == null) return null;
    if (jsons is List<Map>) {
      final items = jsons
          .map((e) => AdInfoModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      return items;
    }
    return null;
  }

  saveAds(List<AdInfoModel> items) async {
    await _write(
        StorageKey.advertisement, items.map((e) => e.toJson()).toList());
  }

  dynamic get userInfo => _read(StorageKey.userInfo);

  Future<void> saveUserInfo(UserInfo v) async {
    final token = v.token ?? '';
    //保存图片域名
    if (imgDomain == null || imgDomain?.isEmpty == true) {
      updateImgDomain(v.imgDomain ?? '');
    }
    //保存token
    if (token.isNotEmpty) {
      setToken(token);
    }

    await _write(StorageKey.userInfo, v.toJson());
  }

  //history
  List<String> get history => _read(StorageKey.history) ?? [];

  Future<void> setHistory(String v) async {
    var historyList = history;
    if (!historyList.contains(v)) {
      historyList.insert(0, v);
    }
    await _write(StorageKey.history, historyList);
  }

  Future<void> deleteHistory() => _delete(StorageKey.history);

  Future<void> deleteHistoryKey(String key) async {
    var historyList = history;
    if (historyList.contains(key)) {
      historyList.remove(key);
    }
    await _write(StorageKey.history, historyList);
  }

  //域名列表domains
  String get getLastSuccessDomain => _read(StorageKey.lastSuccessDomain) ?? "";

  Future<void> setLastSuccessDomain(String v) =>
      _write(StorageKey.lastSuccessDomain, v);

  /// 资源搜索记录
  List<String> get resourceSearchHistory =>
      _read(StorageKey.resourceSearchHistory) ?? [];

  /// 资源搜索记录
  Future<void> setResourceSearchHistory(String v) async {
    if (!resourceSearchHistory.contains(v)) {
      resourceSearchHistory.insert(0, v);
    }
    await _write(StorageKey.resourceSearchHistory, resourceSearchHistory);
  }

  /// 资源搜索记录
  Future<void> deleteResourceSearchHistory() =>
      _delete(StorageKey.resourceSearchHistory);

  ///我的页面是否第一次的字段
  bool get isMineFirst => _read(StorageKey.isMineFirst) ?? false;

  Future<void> saveMineFirst(bool v) async {
    await _write(StorageKey.isMineFirst, v);
  }

  ///小说上滑
  bool get novelTopSlipIsSecond =>
      _read(StorageKey.novelTopSlipIsSecond) ?? false;

  Future<void> saveNovelTopSlipIsSecond(bool v) async {
    await _write(StorageKey.novelTopSlipIsSecond, v);
  }

  ///漫画上滑
  bool get comicsTopSlipIsSecond =>
      _read(StorageKey.comicsTopSlipIsSecond) ?? false;

  Future<void> saveComicsTopSlipIsSecond(bool v) async {
    await _write(StorageKey.comicsTopSlipIsSecond, v);
  }

  ///注册密码
  String get registerPassword => _read(StorageKey.registPassword) ?? '';

  Future<void> saveRegisterPassword(String v) async {
    await _write(StorageKey.registPassword, v);
  }

  Future<void> setShortSettings({
    double? playSpeed,
    bool? autoNext,
    bool? isInquiry,
  }) async {
    if (playSpeed != null) {
      await _writeIfNotEqual(StorageKey.shortSettingPlaySpeed, playSpeed);
    }
    if (autoNext != null) {
      await _writeIfNotEqual(StorageKey.shortSettingAutoNext, autoNext);
    }
    if (isInquiry != null) {
      await _writeIfNotEqual(StorageKey.shortSettingInquiry, isInquiry);
    }
  }

  double get shortSettingPlaySpeed =>
      _read(StorageKey.shortSettingPlaySpeed) ?? 1.0;

  bool get shortSettingAutoNext =>
      _read(StorageKey.shortSettingAutoNext) ?? false;

  bool get shortSettingInquiry => _read(StorageKey.shortSettingInquiry) ?? true;

  ///楼凤城市选择
  String? get callGirlSelectedCity => _read(StorageKey.callGirlSelectedCity);

  Future<void> setCallGirlSelectedCity(String city) async {
    await _write(StorageKey.callGirlSelectedCity, city);
  }

  Future<void> clearCallGirlSelectedCity() =>
      _delete(StorageKey.callGirlSelectedCity);

// ai域名
  String? get aiLink => _read(StorageKey.aiLink);
  Future<void> updateAiLink(String v) => _write(StorageKey.aiLink, v);

// =============m3u8Box Start==========

  // 加载所有的下载
  Iterable<M3u8DownloadRecord> get allM3u8DownloadRecords => _m3u8Box.values;

  M3u8DownloadRecord? getM3u8DownloadRecord(int videoId) =>
      _m3u8Box.get(videoId);

  Future<void> saveM3u8DownloadRecord(M3u8DownloadRecord record) =>
      _m3u8Box.put(record.videoId, record);

  Future<void> deleteM3u8DownloadRecord(int videoId) =>
      _m3u8Box.delete(videoId);
}

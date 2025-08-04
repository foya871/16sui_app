import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:json2dart_safe/json2dart.dart';

import '../common_tag_model.dart';

class NovelModel {
  int? chapterNewNum;
  int? chapterNum;
  String? coverImg;
  bool? end;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? fictionId;
  int? fictionType;
  int? fictionSpace;
  String? fictionTitle;
  String? info;
  List<CommonTagModel>? tagList;
  String? updatedAt;
  RxBool isSelected = false.obs;

  NovelModel({
    this.chapterNewNum,
    this.chapterNum,
    this.coverImg,
    this.end,
    this.fakeLikes,
    this.fakeWatchTimes,
    this.fictionId,
    this.fictionType,
    this.fictionSpace,
    this.fictionTitle,
    this.info,
    this.tagList,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('chapterNewNum', this.chapterNewNum)
      ..put('chapterNum', this.chapterNum)
      ..put('coverImg', this.coverImg)
      ..put('end', this.end)
      ..put('fakeLikes', this.fakeLikes)
      ..put('fakeWatchTimes', this.fakeWatchTimes)
      ..put('fictionId', this.fictionId)
      ..put('fictionType', this.fictionType)
      ..put('fictionSpace', this.fictionSpace)
      ..put('fictionTitle', this.fictionTitle)
      ..put('info', this.info)
      ..put('tagList', this.tagList?.map((v) => v.toJson()).toList())
      ..put('updatedAt', this.updatedAt);
  }

  NovelModel.fromJson(Map<String, dynamic> json) {
    this.chapterNewNum = json.asInt('chapterNewNum');
    this.chapterNum = json.asInt('chapterNum');
    this.coverImg = json.asString('coverImg');
    this.end = json.asBool('end');
    this.fakeLikes = json.asInt('fakeLikes');
    this.fakeWatchTimes = json.asInt('fakeWatchTimes');
    this.fictionId = json.asInt('fictionId');
    this.fictionType = json.asInt('fictionType');
    this.fictionSpace = json.asInt('fictionSpace');
    this.fictionTitle = json.asString('fictionTitle');
    this.info = json.asString('info');
    this.tagList = (json['tagList'] as List<dynamic>?)?.map((item) {
      return CommonTagModel.fromJson(item);
    }).toList();
    this.updatedAt = json.asString('updatedAt');
  }

  static NovelModel toBean(Map<String, dynamic> json) =>
      NovelModel.fromJson(json);
}

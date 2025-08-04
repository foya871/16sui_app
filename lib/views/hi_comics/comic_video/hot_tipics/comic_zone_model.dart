import 'package:json2dart_safe/json2dart.dart';

class ComicZoneModel {
  String? id;
  int? zoneId;
  String? zoneTitle;
  String? coverImg;
  int? sortNum;
  int? videoNum;
  bool? status;
  int? mark;
  int? watchNum;
  String? createdAt;
  String? updatedAt;

  ComicZoneModel({
    this.id,
    this.zoneId,
    this.zoneTitle,
    this.coverImg,
    this.sortNum,
    this.videoNum,
    this.status,
    this.mark,
    this.watchNum,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('zoneId', this.zoneId)
      ..put('zoneTitle', this.zoneTitle)
      ..put('coverImg', this.coverImg)
      ..put('sortNum', this.sortNum)
      ..put('videoNum', this.videoNum)
      ..put('status', this.status)
      ..put('mark', this.mark)
      ..put('watchNum', this.watchNum)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  ComicZoneModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.zoneId = json.asInt('zoneId');
    this.zoneTitle = json.asString('zoneTitle');
    this.coverImg = json.asString('coverImg');
    this.sortNum = json.asInt('sortNum');
    this.videoNum = json.asInt('videoNum');
    this.status = json.asBool('status');
    this.mark = json.asInt('mark');
    this.watchNum = json.asInt('watchNum');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static ComicZoneModel toBean(Map<String, dynamic> json) =>
      ComicZoneModel.fromJson(json);
}

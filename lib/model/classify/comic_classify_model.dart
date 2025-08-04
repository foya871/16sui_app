import 'package:json2dart_safe/json2dart.dart';

/// 动漫分类实体
class ComicClassifyModel {
  bool? appShow;
  int? classifyId;
  String? classifyTitle;
  String? createdAt;
  String? id;
  int? mark;
  int? sortNum;
  int? templateType;
  int? type;
  String? updatedAt;
  int? videoNum;

  ComicClassifyModel({
    this.appShow,
    this.classifyId,
    this.classifyTitle,
    this.createdAt,
    this.id,
    this.mark,
    this.sortNum,
    this.templateType,
    this.type,
    this.updatedAt,
    this.videoNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('appShow', this.appShow)
      ..put('classifyId', this.classifyId)
      ..put('classifyTitle', this.classifyTitle)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('mark', this.mark)
      ..put('sortNum', this.sortNum)
      ..put('templateType', this.templateType)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('videoNum', this.videoNum);
  }

  ComicClassifyModel.fromJson(Map<String, dynamic> json) {
    this.appShow = json.asBool('appShow');
    this.classifyId = json.asInt('classifyId');
    this.classifyTitle = json.asString('classifyTitle');
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.mark = json.asInt('mark');
    this.sortNum = json.asInt('sortNum');
    this.templateType = json.asInt('templateType');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
    this.videoNum = json.asInt('videoNum');
  }

  static ComicClassifyModel toBean(Map<String, dynamic> json) =>
      ComicClassifyModel.fromJson(json);
}

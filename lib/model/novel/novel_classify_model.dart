import 'package:json2dart_safe/json2dart.dart';

class NovelClassifyModel {
  int? classId;
  String? title;

  NovelClassifyModel({
    this.classId,
    this.title,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId', this.classId)
      ..put('title', this.title);
  }

  NovelClassifyModel.fromJson(Map<String, dynamic> json) {
    this.classId = json.asInt('classId');
    this.title = json.asString('title');
  }

  static NovelClassifyModel toBean(Map<String, dynamic> json) =>
      NovelClassifyModel.fromJson(json);
}

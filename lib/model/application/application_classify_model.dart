import 'package:json2dart_safe/json2dart.dart';

class ApplicationClassifyModel{
  int? classifyId;
  String? classifyTitle;

  ApplicationClassifyModel({this.classifyId,this.classifyTitle,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId',classifyId)
      ..put('classifyTitle',classifyTitle);
  }

ApplicationClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyId=json.asInt('classifyId');
    classifyTitle=json.asString('classifyTitle');
  }

  @override
  String toString() {
    return 'ApplicationClassifyModel{classifyId: $classifyId, classifyTitle: $classifyTitle}';
  }

  static ApplicationClassifyModel toBean(Map<String, dynamic> json) => ApplicationClassifyModel.fromJson(json);
}
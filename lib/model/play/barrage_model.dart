import 'package:json2dart_safe/json2dart.dart';

class BarrageModel {
  String? logo;
  String? content;

  BarrageModel({
    this.logo,
    this.content,
  });

  BarrageModel.add(String this.logo, String this.content);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('content', content);
  }

  BarrageModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    content = json.asString('content');
  }

  static BarrageModel toBean(dynamic json) => BarrageModel.fromJson(json);
}

import 'package:json2dart_safe/json2dart.dart';

class UserBriefModel {
  String? logo;
  String? nickName;
  int? userId;

  UserBriefModel({this.logo, this.nickName, this.userId,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('userId', userId);
  }

  UserBriefModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
  }

  static UserBriefModel toBean(dynamic json) => UserBriefModel.fromJson(json);
}

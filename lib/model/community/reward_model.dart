import 'package:json2dart_safe/json2dart.dart';

class RewardModel {
  int? dynamicId;
  int? userId;
  int? toUserId;
  int? age;
  double? gold;
  int? vipType;
  String? logo;
  String? nickName;
  String? toNickName;
  String? note;
  String? createdAt;
  int? gender; //用户性别 1-女,2-男,3-保密

  RewardModel({
    this.dynamicId,
    this.userId,
    this.toUserId,
    this.age,
    this.gold,
    this.vipType,
    this.logo,
    this.nickName,
    this.toNickName,
    this.note,
    this.createdAt,
    this.gender,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicId', dynamicId)
      ..put('userId', userId)
      ..put('toUserId', toUserId)
      ..put('age', age)
      ..put('gold', gold)
      ..put('vipType', vipType)
      ..put('logo', logo)
      ..put('gender', gender)
      ..put('toNickName', toNickName)
      ..put('note', note)
      ..put('createdAt', createdAt)
      ..put('nickName', nickName);
  }

  RewardModel.fromJson(Map<String, dynamic> json) {
    dynamicId = json.asInt('dynamicId');
    userId = json.asInt('userId');
    toUserId = json.asInt('toUserId');
    age = json.asInt('age');
    gold = json.asDouble('gold');
    vipType = json.asInt('vipType');
    gender = json.asInt('gender');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    note = json.asString('note');
    createdAt = json.asString('createdAt');
    toNickName = json.asString('toNickName');
  }

  static RewardModel toBean(dynamic json) => RewardModel.fromJson(json);
}

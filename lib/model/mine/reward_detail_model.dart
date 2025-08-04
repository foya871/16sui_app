import 'package:json2dart_safe/json2dart.dart';

import 'check_in_gift_model.dart';

class RewardDetailModel {
  int? circles;
  String? createdAt;
  List<CheckInGiftModel>? giftList;
  String? id;
  String? rewardName;
  String? rewardTime;
  int? taskCode;
  int? type;
  String? updatedAt;
  int? userId;

  RewardDetailModel({
    this.circles,
    this.createdAt,
    this.giftList,
    this.id,
    this.rewardName,
    this.rewardTime,
    this.taskCode,
    this.type,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('circles', this.circles)
      ..put('createdAt', this.createdAt)
      ..put('giftList', this.giftList?.map((v) => v.toJson()).toList())
      ..put('id', this.id)
      ..put('rewardName', this.rewardName)
      ..put('rewardTime', this.rewardTime)
      ..put('taskCode', this.taskCode)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  RewardDetailModel.fromJson(Map<String, dynamic> json) {
    this.circles = json.asInt('circles');
    this.createdAt = json.asString('createdAt');
    giftList = json.asList<CheckInGiftModel>('giftList',
        (v) => CheckInGiftModel.fromJson(Map<String, dynamic>.from(v)));
    this.id = json.asString('id');
    this.rewardName = json.asString('rewardName');
    this.rewardTime = json.asString('rewardTime');
    this.taskCode = json.asInt('taskCode');
    this.type = json.asInt('type');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static RewardDetailModel toBean(Map<String, dynamic> json) =>
      RewardDetailModel.fromJson(json);
}

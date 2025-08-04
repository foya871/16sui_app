import 'package:json2dart_safe/json2dart.dart';

import 'check_in_gift_model.dart';

class CheckInDailyBenefitsModel {
  List<CheckInGiftModel>? checkinGiftList;
  String? createdAt;
  String? dailyBenefitName;
  int? dailyBenefitNum;
  int? dailyBenefitType;
  String? id;
  int? status;
  String? updatedAt;
  String? loge;
  int? whetherStatus;

  CheckInDailyBenefitsModel({
    this.checkinGiftList,
    this.createdAt,
    this.dailyBenefitName,
    this.dailyBenefitNum,
    this.dailyBenefitType,
    this.id,
    this.status,
    this.loge,
    this.updatedAt,
    this.whetherStatus,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('checkinGiftList',
          this.checkinGiftList?.map((v) => v.toJson()).toList())
      ..put('createdAt', this.createdAt)
      ..put('dailyBenefitName', this.dailyBenefitName)
      ..put('dailyBenefitNum', this.dailyBenefitNum)
      ..put('dailyBenefitType', this.dailyBenefitType)
      ..put('id', this.id)
      ..put('status', this.status)
      ..put('loge', this.loge)
      ..put('updatedAt', this.updatedAt)
      ..put('whetherStatus', this.whetherStatus);
  }

  CheckInDailyBenefitsModel.fromJson(Map<String, dynamic> json) {
    checkinGiftList = json.asList<CheckInGiftModel>('checkinGiftList',
        (v) => CheckInGiftModel.fromJson(Map<String, dynamic>.from(v)));
    this.createdAt = json.asString('createdAt');
    this.dailyBenefitName = json.asString('dailyBenefitName');
    this.dailyBenefitNum = json.asInt('dailyBenefitNum');
    this.dailyBenefitType = json.asInt('dailyBenefitType');
    this.id = json.asString('id');
    this.status = json.asInt('status');
    this.loge = json.asString('loge');
    this.updatedAt = json.asString('updatedAt');
    this.whetherStatus = json.asInt('whetherStatus');
  }

  static CheckInDailyBenefitsModel toBean(Map<String, dynamic> json) =>
      CheckInDailyBenefitsModel.fromJson(json);
}


import 'package:json2dart_safe/json2dart.dart';

class RedeemVipModel{
  int? days;
  String? desc;
  int? exchangeId;
  int? integral;

  RedeemVipModel({this.days,this.desc,this.exchangeId,this.integral,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('days',this.days)
      ..put('desc',this.desc)
      ..put('exchangeId',this.exchangeId)
      ..put('integral',this.integral);
  }

  RedeemVipModel.fromJson(Map<String, dynamic> json) {
    this.days=json.asInt('days');
    this.desc=json.asString('desc');
    this.exchangeId=json.asInt('exchangeId');
    this.integral=json.asInt('integral');
  }

  static RedeemVipModel toBean(Map<String, dynamic> json) => RedeemVipModel.fromJson(json);
}
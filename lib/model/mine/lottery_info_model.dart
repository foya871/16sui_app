import 'package:json2dart_safe/json2dart.dart';

class LotteryInfoModel {
  int? gold;
  int? lotteryNum;
  int? lotteryPrice;
  int? totalAmount;

  LotteryInfoModel({
    this.gold,
    this.lotteryNum,
    this.lotteryPrice,
    this.totalAmount,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('gold', this.gold)
      ..put('lotteryNum', this.lotteryNum)
      ..put('lotteryPrice', this.lotteryPrice)
      ..put('totalAmount', this.totalAmount);
  }

  LotteryInfoModel.fromJson(Map<String, dynamic> json) {
    this.gold = json.asInt('gold');
    this.lotteryNum = json.asInt('lotteryNum');
    this.lotteryPrice = json.asInt('lotteryPrice');
    this.totalAmount = json.asInt('totalAmount');
  }

  static LotteryInfoModel toBean(Map<String, dynamic> json) =>
      LotteryInfoModel.fromJson(json);
}

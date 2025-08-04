import 'package:json2dart_safe/json2dart.dart';

class LotteryModel{
  String? id;
  String? prizeName;

  LotteryModel({this.id,this.prizeName,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id',this.id)
      ..put('prizeName',this.prizeName);
  }

  LotteryModel.fromJson(Map<String, dynamic> json) {
    this.id=json.asString('id');
    this.prizeName=json.asString('prizeName');
  }

  static LotteryModel toBean(Map<String, dynamic> json) => LotteryModel.fromJson(json);
}
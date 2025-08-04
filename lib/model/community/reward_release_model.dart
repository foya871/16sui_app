import 'package:json2dart_safe/json2dart.dart';

class RewardReleaseModel {
  int? dynamicId;
  int? userId;
  double? gold;
  String? note;

  RewardReleaseModel({
    this.dynamicId,
    this.userId,
    this.gold,
    this.note,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('dynamicId', dynamicId)
      ..put('userId', userId)
      ..put('gold', gold)
      ..put('note', note);
  }

  RewardReleaseModel.fromJson(Map<String, dynamic> json) {
    dynamicId = json.asInt('dynamicId');
    userId = json.asInt('userId');
    gold = json.asDouble('gold');
    note = json.asString('note');
  }

  static RewardReleaseModel toBean(dynamic json) =>
      RewardReleaseModel.fromJson(json);
}

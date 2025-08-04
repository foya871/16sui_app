import 'package:json2dart_safe/json2dart.dart';

class CheckInGiftModel {
  String? giftId;
  String? giftImg;
  String? giftName;
  int? giftNum;
  int? type;

  CheckInGiftModel({
    this.giftId,
    this.giftImg,
    this.giftName,
    this.giftNum,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('giftId', this.giftId)
      ..put('giftImg', this.giftImg)
      ..put('giftName', this.giftName)
      ..put('giftNum', this.giftNum)
      ..put('type', this.type);
  }

  CheckInGiftModel.fromJson(Map<String, dynamic> json) {
    this.giftId = json.asString('giftId');
    this.giftImg = json.asString('giftImg');
    this.giftName = json.asString('giftName');
    this.giftNum = json.asInt('giftNum');
    this.type = json.asInt('type');
  }
}

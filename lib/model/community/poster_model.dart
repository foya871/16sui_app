import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/model/community/community_model.dart';

class PosterModel {
  int? userId;
  int? vipType;
  bool? online;
  bool? isAttention;
  String? nickName;
  String? logo;
  int? dynNum;
  int? bu;
  CommunityModel? lastDynamic;

  PosterModel({
      this.userId,
      this.vipType,
      this.online,
      this.isAttention,
      this.nickName,
      this.logo,
      this.dynNum,
      this.bu,
      this.lastDynamic,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userId', userId)
      ..put('vipType', vipType)
      ..put('online', online)
      ..put('isAttention', isAttention)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('dynNum', dynNum)
      ..put('bu', bu)
      ..put('lastDynamic', lastDynamic);
  }

  PosterModel.fromJson(Map<String, dynamic> json) {
    userId = json.asInt('userId');
    vipType = json.asInt('vipType');
    online = json.asBool('online');
    isAttention = json.asBool('isAttention');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    dynNum = json.asInt('dynNum');
    bu = json.asInt('bu');
    lastDynamic = json.asBean('lastDynamic',
            (v) => CommunityModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static PosterModel toBean(dynamic json) => PosterModel.fromJson(json);
}

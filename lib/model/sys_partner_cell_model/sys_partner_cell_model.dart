import 'package:json2dart_safe/json2dart.dart';
import 'station.dart';

class SysPartnerCellModel {
  String? id;
  String? createdAt;
  String? updatedAt;
  String? name;
  String? icon;
  String? link;
  String? innerLink;
  String? apkLink;
  List<Station>? stations;
  int? labelType;
  int? type;

  SysPartnerCellModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
    name = json.asString('name');
    icon = json.asString('icon');
    link = json.asString('link');
    apkLink = json.asString('apkLink');
    stations = json.asList<Station>('stations',
            (v) => Station.fromJson(Map<String, dynamic>.from(v))) ??
        [];
    labelType = json.asInt('labelType');
    type = json.asInt('type');
  }

  static SysPartnerCellModel toBean(Map<String, dynamic> json) =>
      SysPartnerCellModel.fromJson(json);
}

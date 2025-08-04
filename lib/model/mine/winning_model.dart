import 'package:json2dart_safe/json2dart.dart';

class WinningModel{
  String? nickName;
  String? prizeName;
  String? createdAt;

  WinningModel({this.nickName,this.prizeName,
    this.createdAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('nickName',this.nickName)
      ..put('prizeName',this.prizeName)
      ..put('createdAt',this.createdAt)
    ;
  }

  WinningModel.fromJson(Map<String, dynamic> json) {
    this.nickName=json.asString('nickName');
    this.createdAt=json.asString('createdAt');
    this.prizeName=json.asString('prizeName');
  }

  static WinningModel toBean(Map<String, dynamic> json) => WinningModel.fromJson(json);
}
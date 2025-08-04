import 'package:json2dart_safe/json2dart.dart';

class SysSiteDomainManagerModel {
  String? id;
  String? domain;
  String? line;
  bool? status;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('domain', domain)
      ..put('line', line)
      ..put('status', status)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  SysSiteDomainManagerModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    domain = json.asString('domain');
    line = json.asString('line');
    status = json.asBool('status');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static SysSiteDomainManagerModel toBean(Map<String, dynamic> json) =>
      SysSiteDomainManagerModel.fromJson(json);
}

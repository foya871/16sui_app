import 'package:json2dart_safe/json2dart.dart';

class HomeListAd {
  String? icon;
  String? id;
  String? link;
  String? name;

  HomeListAd({
    this.icon,
    this.id,
    this.link,
    this.name,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('icon', this.icon)
      ..put('id', this.id)
      ..put('link', this.link)
      ..put('name', this.name);
  }

  HomeListAd.fromJson(Map<String, dynamic> json) {
    this.icon = json.asString('icon');
    this.id = json.asString('id');

    this.link = json.asString('link');
    this.name = json.asString('name');
  }

  static HomeListAd toBean(Map<String, dynamic> json) =>
      HomeListAd.fromJson(json);
}

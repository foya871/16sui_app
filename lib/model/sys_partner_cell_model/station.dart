import 'package:json2dart_safe/json2dart.dart';

class Station {
  int? stationId;
  String? stationName;
  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('stationId', stationId)
      ..put('stationName', stationName);
  }

  Station.fromJson(Map<String, dynamic> json) {
    stationId = json.asInt('stationId');
    stationName = json.asString('stationName');
  }

  static Station toBean(Map<String, dynamic> json) => Station.fromJson(json);
}

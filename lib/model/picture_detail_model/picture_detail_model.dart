import 'package:json2dart_safe/json2dart.dart';

class PictureDetailModel {
  bool? canWatch;
  String? coverImg;
  int? fakeWatchTimes;
  List<String>? imgList;
  int? imgNum;
  int? picType;
  int? portrayPicId;
  int? price;
  int? reasonType;
  bool? recommend;
  String? title;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('canWatch', canWatch)
      ..put('coverImg', coverImg)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('imgList', imgList)
      ..put('imgNum', imgNum)
      ..put('picType', picType)
      ..put('portrayPicId', portrayPicId)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('recommend', recommend)
      ..put('title', title);
  }

  PictureDetailModel.fromJson(Map<String, dynamic> json) {
    canWatch = json.asBool('canWatch');
    coverImg = json.asString('coverImg');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    imgList = json.asList<String>('imgList');
    imgNum = json.asInt('imgNum');
    picType = json.asInt('picType');
    portrayPicId = json.asInt('portrayPicId');
    price = json.asInt('price');
    reasonType = json.asInt('reasonType');
    recommend = json.asBool('recommend');
    title = json.asString('title');
  }

  static PictureDetailModel toBean(Map<String, dynamic> json) =>
      PictureDetailModel.fromJson(json);
}

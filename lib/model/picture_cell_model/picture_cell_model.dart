import 'package:json2dart_safe/json2dart.dart';

class PictureCellModel {
  String? coverImg;
  int? imgNum;
  int? picType;
  int? portrayPicId;
  int? price;
  String? title;

  PictureCellModel({
    coverImg,
    imgNum,
    picType,
    portrayPicId,
    price,
    title,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('coverImg', coverImg)
      ..put('picType', picType)
      ..put('portrayPicId', portrayPicId)
      ..put('price', price)
      ..put('title', title);
  }

  PictureCellModel.fromJson(Map<String, dynamic> json) {
    coverImg = json.asString('coverImg');
    picType = json.asInt('picType');
    portrayPicId = json.asInt('portrayPicId');
    price = json.asInt('price');
    title = json.asString('title');
  }

  static PictureCellModel toBean(Map<String, dynamic> json) =>
      PictureCellModel.fromJson(json);
}

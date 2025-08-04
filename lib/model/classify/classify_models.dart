import 'package:json2dart_safe/json2dart.dart';

import '../../utils/enum.dart';

/// tab分类
class ClassifyModel {
  int classifyId;
  String classifyTitle;
  String createdAt;

  ///0-免费、1-vip、2-付费 3-短视频 4-禁区
  ShiPinClassifyType type;
  String updatedAt;

  bool get isShort => type == ShiPinClassifyTypeEnum.short;
  bool get isForbidden => type == ShiPinClassifyTypeEnum.forbidden;

  ClassifyModel.fromJson(Map<String, dynamic> json)
      : classifyId = json.asInt('classifyId'),
        classifyTitle = json.asString('classifyTitle'),
        createdAt = json.asString('createdAt'),
        type = json.asInt('type', ShiPinClassifyTypeEnum.free),
        updatedAt = json.asString('updatedAt');
}

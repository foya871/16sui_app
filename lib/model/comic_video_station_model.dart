/*
 * @description: 
 * @FilePath: /16sui_app/lib/model/video_station_model.dart
 * @author: david
 * @文件版本: V1.0.0
 * @Date: 2025-06-23 22:52:14
 * 版权信息ideo: 2025 by david, All Rights Reserved.
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/model/play/video_info_model.dart';

import '../utils/enum.dart';
import 'video_base_model.dart';

// 频道
class ComicVideoStationModel {
  final String coverImg;
  final String info;
  final int stationId;
  final String stationName;

  int? videoDisplayQuantity;

  final StationType type;
  final List<VideoInfoModel> videoList;

  ComicVideoStationModel.empty() : this.fromJson({});

  bool get isEmpty => stationId == 0;
  int get pageSize => StationTypeEnum.pageSize(type);

  StationDetailStyle get detailStyle => StationTypeEnum.getDetailStyle(type);
  bool get isRank => StationTypeEnum.isRank(type);
  bool get showMoreAndChangeRow => StationTypeEnum.showMoreAndChange(type);

  ComicVideoStationModel.fromJson(Map<String, dynamic> json)
      : coverImg = json.asString('coverImg'),
        info = json.asString('info'),
        stationId = json.asInt('stationId'),
        videoDisplayQuantity = json.asInt('videoDisplayQuantity'),
        stationName = json.asString('stationName'),
        type = json.asInt('type', StationTypeEnum.none),
        videoList =
            json.asList<VideoInfoModel>('videoList', VideoInfoModel.toBean) ??
                [];

  static dynamic toBean(dynamic json) => ComicVideoStationModel.fromJson(json);
}

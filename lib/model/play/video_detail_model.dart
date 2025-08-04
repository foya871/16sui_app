/*
 * @Author: wangdazhuang
 * @Date: 2025-02-19 19:31:35
 * @LastEditTime: 2025-06-25 15:57:21
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /16sui_app/lib/model/play/video_detail_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/env/environment_service.dart';

import '../../utils/enum.dart';
import '../../utils/extension.dart';
import '../axis_cover.dart';
import '../video_base_model.dart';
import 'cdn_model.dart';

class VideoDetail extends AxisCover {
  bool? attention;
  bool? canWatch;
  String? checkSum;
  int? commentNum;
  String? coverImg;
  String? createdAt;
  int? favorites;
  int? likes;
  bool? like;
  bool? favorite;
  int? watchNum;

  String? logo;
  String? nickName;
  String? playPath;
  int? playTime;
  double? price;
  //不能关于原因 1-无次数 2-需要付费 3-需要vip 4-无粉丝团门票
  VideoReasonTypeEnum? reasonType;
  double? score;
  int? size;
  String? subtitle;
  List<String>? tags;
  String? title;
  int? userId;
  List<String>? verticalImg;
  int? videoId;
  int? videoType;
  String? videoUrl;
  double? width;
  double? height;
  int? mark;
  String? authKey;
  CdnRsp? cdnRes;
  List<VideoBaseModel>? serialVideos;
  int? relatedSerialNum;
  bool? isEnd;

  String get playerPath => Environment.buildAuthPlayUrlString(
      videoUrl: videoUrl, authKey: authKey, id: cdnRes?.id);

  @override
  String get vCover => verticalImg?.firstOrNull ?? '';
  @override
  String get hCover => coverImg ?? '';
  String get priceText => price?.toStringAsShort() ?? '';

  VideoDetail.fromJson(Map<String, dynamic> json) {
    isEnd = json.asBool('isEnd');
    relatedSerialNum = json.asInt("relatedSerialNum");
    serialVideos = json.asList<VideoBaseModel>(
            "serialVideos",
            (v) => VideoBaseModel.fromJson(
                  Map<String, dynamic>.from(v),
                )) ??
        [];
    canWatch = json.asBool('canWatch');
    checkSum = json.asString('checkSum');
    commentNum = json.asInt('commentNum');
    coverImg = json.asString('coverImg');
    createdAt = json.asString('createdAt');
    favorites = json.asInt('favorites');
    likes = json.asInt('likes');
    height = json.asDouble('height');
    like = json.asBool('like');
    favorite = json.asBool("favorite");
    attention = json.asBool('attention');
    watchNum = json.asInt("watchNum");
    // 'https://live-par-2-abr.livepush.io/vod/bigbuckbunnyclip.mp4';
    playPath = json.asString('playPath');
    playTime = json.asInt('playTime');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    score = json.asDouble('score');
    size = json.asInt('size');
    subtitle = json.asString('subtitle');
    tags = json.asList<String>('tags') ?? [];
    title = json.asString('title');
    verticalImg = json.asList<String>('verticalImg', null);
    videoId = json.asInt('videoId');
    videoType = json.asInt('videoType');
    mark = json.asInt('mark');
    videoUrl = json.asString('videoUrl');
    width = json.asDouble('width');
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    userId = json.asInt('userId');
    cdnRes = json.asBean(
        "cdnRes", (v) => CdnRsp.fromJson(Map<String, dynamic>.from(v)));
    authKey = json.asString("authKey");
  }

  static dynamic toBean(Map json) =>
      VideoDetail.fromJson(Map<String, dynamic>.from(json));
}

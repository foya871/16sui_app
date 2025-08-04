import 'package:json2dart_safe/json2dart.dart';
import 'package:years_old_16/model/community/creator_model.dart';

import '../../components/ad/ad_info_model.dart';

class CommentDynamicModel {
  int? beUserId;
  String? beUserName;
  int? commentId;
  String? content;
  String? createdAt;
  int? fakeLikes;
  int? likes;
  int? gossipId;
  int? videoId;
  int? dynamicId;
  String? id;
  List<String>? img;
  bool? isLike;
  bool? jump;
  int? jumpType;
  String? jumpUrl;
  String? logo;
  String? nickName;
  bool? officialComment;
  bool? adComment;
  int? parentId;
  int? replyNum;
  int? type;
  int? contentMark;
  int? userId;
  int? vipType;
  String? adId;
  CreatorModel? creator;

  CommentDynamicModel({
    this.beUserId,
    this.beUserName,
    this.commentId,
    this.content,
    this.createdAt,
    this.fakeLikes,
    this.likes,
    this.gossipId,
    this.videoId,
    this.dynamicId,
    this.id,
    this.img,
    this.isLike,
    this.jump,
    this.jumpType,
    this.jumpUrl,
    this.logo,
    this.nickName,
    this.officialComment,
    this.adComment,
    this.parentId,
    this.replyNum,
    this.type,
    this.contentMark,
    this.userId,
    this.vipType,
    this.adId,
    this.creator,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('beUserId', this.beUserId)
      ..put('beUserName', this.beUserName)
      ..put('commentId', this.commentId)
      ..put('content', this.content)
      ..put('createdAt', this.createdAt)
      ..put('fakeLikes', this.fakeLikes)
      ..put('likes', this.likes)
      ..put('gossipId', this.gossipId)
      ..put('id', this.id)
      ..put('img', this.img)
      ..put('isLike', this.isLike)
      ..put('jump', this.jump)
      ..put('jumpType', this.jumpType)
      ..put('jumpUrl', this.jumpUrl)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('officialComment', this.officialComment)
      ..put('adComment', this.adComment)
      ..put('parentId', this.parentId)
      ..put('replyNum', this.replyNum)
      ..put('type', this.type)
      ..put('contentMark', this.contentMark)
      ..put('userId', this.userId)
      ..put('vipType', this.vipType)
      ..put('videoId', this.videoId)
      ..put('dynamicId', this.dynamicId)
      ..put('adId', this.adId)
      ..put('creator', this.creator);
  }

  CommentDynamicModel.fromJson(Map<String, dynamic> json) {
    this.beUserId = json.asInt('beUserId');
    this.beUserName = json.asString('beUserName');
    this.commentId = json.asInt('commentId');
    this.content = json.asString('content');
    this.createdAt = json.asString('createdAt');
    this.fakeLikes = json.asInt('fakeLikes');
    this.likes = json.asInt('likes');
    this.gossipId = json.asInt('gossipId');
    this.id = json.asString('id');
    this.img = json.asList<String>('img', null);
    this.isLike = json.asBool('isLike');
    this.jump = json.asBool('jump');
    this.jumpType = json.asInt('jumpType');
    this.jumpUrl = json.asString('jumpUrl');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.officialComment = json.asBool('officialComment');
    this.adComment = json.asBool('adComment');
    this.parentId = json.asInt('parentId');
    this.replyNum = json.asInt('replyNum');
    this.type = json.asInt('type');
    this.contentMark = json.asInt('contentMark');
    this.userId = json.asInt('userId');
    this.dynamicId = json.asInt('dynamicId');
    this.videoId = json.asInt('videoId');
    this.adId = json.asString('adId');
    creator = json.asBean(
        'creator', (v) => CreatorModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static CommentDynamicModel toBean(Map<String, dynamic> json) =>
      CommentDynamicModel.fromJson(json);

  ///
  static CommentDynamicModel fromAd(AdInfoModel ad) {
    var comment = CommentDynamicModel.fromJson({});
    var creator = CreatorModel.fromJson({});
    comment.adComment = true;
    creator.logo = ad.adImage;
    creator.nickName = ad.adName;
    comment.content = ad.adDescription;
    // comment.createdAt = ad.createdAt;
    comment.jumpUrl = ad.adJump;
    comment.adId = ad.adId;
    comment.creator = creator;
    return comment;
  }
}
